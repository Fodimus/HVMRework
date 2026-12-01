using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Items;
using UnityEngine;

namespace BattleArena.Progression
{
    [Serializable]
    public sealed class HeroExperienceTable
    {
        public int[] thresholds;
    }

    public sealed class StageOutcome
    {
        public int Gold, TeamExperience, ExperiencePerHero, ReturnedEnergy, Stars;
        public bool Introductory;
        public CampaignHiredHero HiredAlly;
        public readonly List<ItemQuantity> Items = new List<ItemQuantity>();
    }

    public sealed partial class CampaignProgress
    {
        internal const int IntroductoryGold = 900;
        readonly JourneyStore store;
        readonly CampaignCatalog campaign;
        readonly int[] heroThresholds;
        public SkillProgressionRules SkillRules { get; private set; }
        // energy_add_cd from the published settings (seconds).
        const long EnergyInterval = 720;
        public PlayerJourney Profile { get; private set; }
        public int HeroExperienceRequired(int level) =>
            level>=1 && level<=heroThresholds.Length ? heroThresholds[level-1] : 0;

        // Transitional for verification scenarios; the game passes the storage factory from DI.
        public CampaignProgress(CampaignCatalog campaign, string directory)
            : this(campaign, directory, new BattleArena.Infrastructure.GreenTDocumentStorageFactory())
        {
        }

        public CampaignProgress(CampaignCatalog campaign, string directory, BattleArena.Ports.IDocumentStorageFactory storageFactory)
        {
            this.campaign = campaign;
            SkillRules = SkillProgressionRules.Load();
            if (!campaign.TryGetTeamLevel(1, out var first))
                throw new InvalidDataException("В каталоге отсутствует первый уровень команды.");
            heroThresholds = JsonUtility.FromJson<HeroExperienceTable>(
                Resources.Load<TextAsset>("BattleArena/HeroExperience").text).thresholds;
            store = new JourneyStore(directory, () => PlayerJourney.Create(campaign, first.MaxEnergy), storageFactory);
            Profile = store.Load();
            InitializeChapterAnnouncements();
            RefreshEnergy();
        }

        public bool RefreshEnergy()
        {
            long now = DateTimeOffset.UtcNow.ToUnixTimeSeconds();
            bool energyDue = campaign.TryGetTeamLevel(Profile.teamLevel, out var team)
                && Profile.energy < team.MaxEnergy && now - Profile.energyUpdatedAt >= EnergyInterval;
            bool pointDue = Profile.skillPoints < SkillRules.MaxSkillPoints
                && (Profile.nextSkillPointAt <= 0 || now >= Profile.nextSkillPointAt);
            if (!energyDue && !pointDue) return false;
            Profile = store.Change(p => { Regenerate(p); RegenerateSkillPoints(p); });
            return true;
        }

        void RegenerateSkillPoints(PlayerJourney p)
        {
            SkillRules.AdvanceSkillPoints(ref p.skillPoints, ref p.nextSkillPointAt,
                DateTimeOffset.UtcNow.ToUnixTimeSeconds());
        }

        public void Train(int heroId, int slot,int expectedLevel=-1)
        {
            var catalog = FighterCatalog.Load();
            Profile = store.Change(p =>
            {
                var hero = p.Hero(heroId);
                if (Pending(p) || hero == null || !catalog.TryGetFighter(heroId, out var fighter)
                    || slot < 0 || slot >= fighter.AssignedSkills.Count)
                    throw new InvalidOperationException("Навык сейчас недоступен.");
                int skillId = fighter.AssignedSkills[slot].SkillId;
                if (skillId == fighter.BasicSkillId || !SkillRules.TryGetUpgrade(heroId, slot, hero.level, hero.rank,
                        hero.SkillLevelOverride(skillId), out var quote) || !quote.CanIncrease)
                    throw new InvalidOperationException("Достигнут предел уровня навыка.");
                if (expectedLevel>=0 && expectedLevel!=quote.CurrentLevel)
                    throw new InvalidOperationException("Уровень навыка изменился. Откройте карточку ещё раз.");
                RegenerateSkillPoints(p);
                if (p.skillPoints < quote.SkillPointCost || p.coins < quote.GoldCost)
                    throw new InvalidOperationException("Недостаточно золота или очков навыков.");
                if (!SkillRules.TrySpendSkillPoint(ref p.skillPoints, ref p.nextSkillPointAt, DateTimeOffset.UtcNow.ToUnixTimeSeconds()))
                    throw new InvalidOperationException("Недостаточно очков навыков.");
                p.coins -= quote.GoldCost;
                p.RecordIntroSpend(14,quote.GoldCost);
                if (hero.trainedSkills == null) hero.trainedSkills = new List<LearnedSkill>();
                var learned = hero.trainedSkills.Find(x => x.skillId == skillId);
                if (learned == null)
                {
                    learned = new LearnedSkill { skillId = skillId };
                    hero.trainedSkills.Add(learned);
                }
                learned.level = quote.NextLevel;
                p.RecordQuestSkillPurchase();
                p.RecordDailyQuestEvent(Quests.DailyQuestCatalog.SkillPurchases);
            });
        }

        void Regenerate(PlayerJourney player)
        {
            long now = DateTimeOffset.UtcNow.ToUnixTimeSeconds();
            if (!campaign.TryGetTeamLevel(player.teamLevel, out var team)) return;
            if (player.energy >= team.MaxEnergy || player.energyUpdatedAt <= 0)
            {
                player.energyUpdatedAt = now;
                return;
            }
            long gains = Math.Max(0, now - player.energyUpdatedAt) / EnergyInterval;
            int gain = (int)Math.Min(team.MaxEnergy - player.energy, gains);
            player.energy += gain;
            player.energyUpdatedAt += gain * EnergyInterval;
            if (player.energy == team.MaxEnergy) player.energyUpdatedAt = now;
        }

        public bool IsUnlocked(CampaignStage stage) => Available(Profile, stage);
        public int EntryCost(CampaignStage stage) => EntryCost(Profile, stage);

        static int EntryCost(PlayerJourney player, CampaignStage stage)
        {
            // The guest tutorial explicitly displays 0 for Windy Peak before its first clear.
            return stage.Id == 1 && !player.introductoryBattleWon && !player.completedStages.Contains(1)
                ? 0 : stage.EnergyCost;
        }

        static bool Available(PlayerJourney profile, CampaignStage stage)
        {
            if (stage.RequiredStageId>0 && !profile.completedStages.Contains(stage.RequiredStageId)) return false;
            var chapter=CampaignChapterNotices.Load().For(stage.ChapterId);
            return chapter==null || profile.teamLevel>=chapter.TeamLevel || profile.chapterAnnouncementsThrough>=chapter.Id;
        }

        public void Select(IReadOnlyList<int> team)
        {
            Profile = store.Change(p =>
            {
                if (Pending(p)) throw new InvalidOperationException("Сначала завершите начатую попытку.");
                p.SetTeam(team);
            });
        }

        public void Equip(int heroId, int slot)
        {
            Profile = store.Change(p => EquipOne(p, heroId, slot));
        }

        public static bool Pending(PlayerJourney p) =>
            p.attempt != null && !string.IsNullOrEmpty(p.attempt.token);

        public StageAttempt Enter(CampaignStage stage, EquipmentSourceReturn equipmentSource = null)
        {
            if (stage == null || stage.Id <= 0) throw new InvalidOperationException("Выберите эпизод кампании.");
            Profile = store.Change(p =>
            {
                if (Pending(p))
                {
                    if (p.attempt.Kind != StageAttemptKind.Campaign || p.attempt.stageId != stage.Id) throw new InvalidOperationException("Уже начат другой бой.");
                    return;
                }
                if (p.PendingCampaignHire!=null) throw new InvalidOperationException("Подтверждается наём героя.");
                if (!Available(p, stage) || (p.team.Length == 0 && !p.FieldsMercenary))
                    throw new InvalidOperationException("Проверьте доступность этапа и состав отряда.");
                Regenerate(p);
                int cost = EntryCost(p, stage);
                if (p.energy < cost) throw new InvalidOperationException("Недостаточно энергии.");
                p.energy -= cost;
                p.RecordIntroSpend(7,cost);
                p.attempt = new StageAttempt
                {
                    token = Guid.NewGuid().ToString("N"), stageId = stage.Id, energyPaid = cost,
                    equipmentSource = equipmentSource,
                    team = (int[])p.team.Clone()
                };
                if (p.FieldsMercenary)
                {
                    p.attempt.campaignHire=p.ActiveCampaignHire;
                    p.attempt.team=p.team.Concat(new[]{p.campaignMercenary.hero.unitId}).ToArray();
                    p.campaignMercenary=null;
                }
            });
            return Profile.attempt;
        }

        public StageOutcome Finish(CampaignStage stage, string token, bool victory, int? survivingPartyMembers = null)
        {
            if (stage == null || stage.Id <= 0) throw new InvalidOperationException("Этот бой не относится к кампании.");
            var outcome = new StageOutcome();
            Profile = store.Change(p =>
            {
                if (!Pending(p) || p.attempt.Kind != StageAttemptKind.Campaign || p.attempt.token != token || p.attempt.stageId != stage.Id)
                    throw new InvalidOperationException("Эта попытка уже закрыта.");

                if (victory)
                {
                    p.RecordIntroWin();
                    p.RecordDailyStageVictory(stage);
                }
                outcome.Introductory = stage.Id == 1 && !p.introductoryBattleWon && !p.completedStages.Contains(1);
                if (outcome.Introductory && victory)
                {
                    if (p.introductoryGoldDue)
                    {
                        outcome.Gold = IntroductoryGold;
                        p.coins = checked(p.coins + outcome.Gold);
                        p.introductoryGoldDue = false;
                    }
                    var starterRoll = new System.Random(0);
                    foreach (var reward in stage.FirstRewards) Award(reward, starterRoll, p, outcome);
                    p.introductoryBattleWon = true;
                    p.completedStages.Add(stage.Id);
                    outcome.Stars = 3;
                    p.RecordStageStars(stage.Id, outcome.Stars);
                    p.attempt = null;
                    return;
                }
                if(victory && p.attempt.HasHiredHero) outcome.HiredAlly=p.attempt.campaignHire;
                outcome.TeamExperience = outcome.Introductory ? 0 : victory ? stage.ExperienceReward : stage.FailureExperienceReward;
                GrantTeamExperience(p, outcome.TeamExperience);
                if (victory)
                {
                    if (survivingPartyMembers.HasValue)
                    {
                        int survivors = survivingPartyMembers.Value;
                        if (survivors < 0 || survivors > p.attempt.team.Length)
                            throw new InvalidOperationException("Неверное число выживших героев.");
                        outcome.Stars = Math.Max(1, 3 - (p.attempt.team.Length - survivors));
                        p.RecordStageStars(stage.Id, outcome.Stars);
                    }
                    campaign.TryGetTeamLevel(p.teamLevel, out var level);
                    outcome.ExperiencePerHero = stage.HeroExperienceReward / p.attempt.team.Length;
                    foreach (var id in p.attempt.team.Where(id=>!p.attempt.HasHiredHero || id!=p.attempt.campaignHire.hero.unitId))
                        p.Hero(id).GainExperience(outcome.ExperiencePerHero, heroThresholds, level.MaxHeroLevel);

                    GrantCampaignLoot(p, stage, outcome, new System.Random(new Guid(token).GetHashCode()));
                }
                else
                {
                    outcome.ReturnedEnergy = Math.Min(p.attempt.energyPaid, stage.EnergyReturn);
                    p.energy = checked(p.energy + outcome.ReturnedEnergy);
                }
                p.attempt = null;
            });
            return outcome;
        }

        void GrantCampaignLoot(PlayerJourney player, CampaignStage stage, StageOutcome outcome, System.Random rolls)
        {
            foreach (var wave in stage.Waves)
                foreach (var enemy in wave.Enemies)
                    outcome.Gold = checked(outcome.Gold + enemy.Money);
            player.coins = checked(player.coins + outcome.Gold);
            if (!player.completedStages.Contains(stage.Id))
            {
                player.completedStages.Add(stage.Id);
                foreach (var reward in stage.FirstRewards) Award(reward, rolls, player, outcome);
                if (stage.Id == 2) StartForbiddenBook(player, outcome);
            }
            foreach (var reward in stage.Rewards) Award(reward, rolls, player, outcome);
        }

        void GrantTeamExperience(PlayerJourney player, int amount)
        {
            player.teamExperience = checked(player.teamExperience + amount);
            while (campaign.TryGetTeamLevel(player.teamLevel, out var current)
                   && current.ExperienceRequired > 0 && player.teamExperience >= current.ExperienceRequired
                   && campaign.TryGetTeamLevel(player.teamLevel + 1, out _))
            {
                player.teamExperience -= current.ExperienceRequired;
                player.teamLevel++;
                EnqueueTeamLevelReward(player, player.teamLevel);
            }
        }

        static void Award(CampaignReward reward, System.Random rolls, PlayerJourney player, StageOutcome outcome)
        {
            if (reward.Type != 1 || reward.Amount <= 0 || rolls.NextDouble() * 100 >= reward.ProbabilityPercent)
                return;
            player.AddItem(reward.ItemId, reward.Amount);
            var entry = outcome.Items.FirstOrDefault(x => x.id == reward.ItemId);
            if (entry == null)
            {
                entry = new ItemQuantity { id = reward.ItemId };
                outcome.Items.Add(entry);
            }
            entry.count += reward.Amount;
        }
    }
}
