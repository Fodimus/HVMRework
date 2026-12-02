using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Items;
using UnityEngine;
using BattleArena.Tables;
using BattleArena.BossRaids;
using BattleArena.Dungeon;
using BattleArena.Online;
using BattleArena.Combat;
using BattleArena.Pets;
namespace BattleArena.Progression
{

    public sealed class StageOutcome
    {
        public int Gold, TeamExperience, ExperiencePerHero, ReturnedEnergy, Stars;
        public bool Introductory;
        public CampaignHiredHero HiredAlly;
        public readonly List<ItemQuantity> Items = new List<ItemQuantity>();
    }

    public sealed class CampaignProgress
    {
        internal const int ForbiddenBookItem = 100022;
        // The fresh guest sees "2д. 23ч." immediately after receiving the book.
        // 72 hours is the offline approximation of the unpublished action length.
        internal const long ForbiddenBookSeconds = 72 * 60 * 60;
        public const int DungeonResetPrice = 100;
        internal const long DungeonResetBoundary = 19 * 60 * 60;
        public const int GuildTeamLevel=10;
        internal static FighterCatalog assignmentFighters;
        internal const int IntroductoryGold = 900;
        internal readonly JourneyStore store;
        internal readonly CampaignCatalog campaign;
        internal readonly int[] heroThresholds;
        // energy_add_cd from the published settings (seconds).
        internal const long EnergyInterval = 720;

        internal readonly BattleArena.Ports.IClock clock;
#if DEVELOPMENT_BUILD || UNITY_EDITOR
        // Fixed city event time for development checks.
        internal static DateTimeOffset? CityEventTestTime;
#endif
        // items.category = 7 and items.exp in the published item table. Titan potions have category 17.
        internal static readonly (int ItemId, int Experience)[] HeroPotionValues =
        {
            (169, 24), (218, 120), (290, 600), (440, 3000)
        };
        public SkillProgressionRules SkillRules { get; internal set; }
        public PlayerJourney Profile { get; internal set; }
        public int HeroExperienceRequired(int level) =>
            level>=1 && level<=heroThresholds.Length ? heroThresholds[level-1] : 0;

        // The current time for every rule of this profile. Tests and replays pass a fixed clock.
        public DateTimeOffset Now => clock.Now;
        public long UnixNow => clock.Now.ToUnixTimeSeconds();

        public CampaignProgress(CampaignCatalog campaign, string directory, BattleArena.Ports.IDocumentStorageFactory storageFactory,
            BattleArena.Ports.IDocumentFormat<PlayerJourney> format, BattleArena.Ports.IClock clock)
        {
            this.clock = clock ?? throw new ArgumentNullException(nameof(clock));
            this.campaign = campaign;
            SkillRules = SkillProgressionRules.Load();
            if (!campaign.TryGetTeamLevel(1, out var first))
                throw new InvalidDataException("В каталоге отсутствует первый уровень команды.");
            heroThresholds = GameData.Read<HeroExperienceTable>("BattleArena/HeroExperience").thresholds;
            store = new JourneyStore(directory, () => PlayerJourney.Create(campaign, first.MaxEnergy, UnixNow), storageFactory, format);
            Profile = store.Load();
            CampaignProgressCampaignChapterNotices.InitializeChapterAnnouncements();
            RefreshEnergy();
        }

        public bool RefreshEnergy()
        {
            long now = UnixNow;
            bool energyDue = campaign.TryGetTeamLevel(Profile.teamLevel, out var team)
                && Profile.energy < team.MaxEnergy && now - Profile.energyUpdatedAt >= EnergyInterval;
            bool pointDue = Profile.skillPoints < SkillRules.MaxSkillPoints
                && (Profile.nextSkillPointAt <= 0 || now >= Profile.nextSkillPointAt);
            if (!energyDue && !pointDue) return false;
            Profile = store.Change(p => { Regenerate(p); RegenerateSkillPoints(p); });
            return true;
        }

        internal void RegenerateSkillPoints(PlayerJourney p)
        {
            SkillRules.AdvanceSkillPoints(ref p.skillPoints, ref p.nextSkillPointAt,
                UnixNow);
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
                if (!SkillRules.TrySpendSkillPoint(ref p.skillPoints, ref p.nextSkillPointAt, UnixNow))
                    throw new InvalidOperationException("Недостаточно очков навыков.");
                p.coins -= quote.GoldCost;
                p.IntroQuestProgressComponent.RecordIntroSpend(14,quote.GoldCost);
                if (hero.trainedSkills == null) hero.trainedSkills = new List<LearnedSkill>();
                var learned = hero.trainedSkills.Find(x => x.skillId == skillId);
                if (learned == null)
                {
                    learned = new LearnedSkill { skillId = skillId };
                    hero.trainedSkills.Add(learned);
                }
                learned.level = quote.NextLevel;
                p.HeroQuestProgress.RecordQuestSkillPurchase();
                p.DailyQuestProgressComponent.RecordDailyQuestEvent(DailyQuestProgress.CurrentQuestDay, Quests.DailyQuestCatalog.SkillPurchases);
            });
        }

        internal void Regenerate(PlayerJourney player)
        {
            long now = UnixNow;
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

        internal static int EntryCost(PlayerJourney player, CampaignStage stage)
        {
            // The guest tutorial explicitly displays 0 for Windy Peak before its first clear.
            return stage.Id == 1 && !player.introductoryBattleWon && !player.completedStages.Contains(1)
                ? 0 : stage.EnergyCost;
        }

        internal static bool Available(PlayerJourney profile, CampaignStage stage)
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
            Profile = store.Change(p => HeroEquipmentBatchComponent.EquipOne(p, heroId, slot));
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
                if (p.CampaignMercenaryProgressComponent.PendingCampaignHire!=null) throw new InvalidOperationException("Подтверждается наём героя.");
                if (!Available(p, stage) || (p.team.Length == 0 && !p.CampaignMercenaryProgressComponent.FieldsMercenary))
                    throw new InvalidOperationException("Проверьте доступность этапа и состав отряда.");
                Regenerate(p);
                int cost = EntryCost(p, stage);
                if (p.energy < cost) throw new InvalidOperationException("Недостаточно энергии.");
                p.energy -= cost;
                p.IntroQuestProgressComponent.RecordIntroSpend(7,cost);
                p.attempt = new StageAttempt
                {
                    token = Guid.NewGuid().ToString("N"), stageId = stage.Id, energyPaid = cost,
                    equipmentSource = equipmentSource,
                    team = (int[])p.team.Clone()
                };
                if (p.CampaignMercenaryProgressComponent.FieldsMercenary)
                {
                    p.attempt.campaignHire=p.CampaignMercenaryProgressComponent.ActiveCampaignHire;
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
                    p.IntroQuestProgressComponent.RecordIntroWin();
                    p.DailyQuestProgressComponent.RecordDailyStageVictory(stage, DailyQuestProgress.CurrentQuestDay);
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
                    p.CampaignStageStars.RecordStageStars(stage.Id, outcome.Stars);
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
                        p.CampaignStageStars.RecordStageStars(stage.Id, outcome.Stars);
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

        internal void GrantCampaignLoot(PlayerJourney player, CampaignStage stage, StageOutcome outcome, System.Random rolls)
        {
            foreach (var wave in stage.Waves)
                foreach (var enemy in wave.Enemies)
                    outcome.Gold = checked(outcome.Gold + enemy.Money);
            player.coins = checked(player.coins + outcome.Gold);
            if (!player.completedStages.Contains(stage.Id))
            {
                player.completedStages.Add(stage.Id);
                foreach (var reward in stage.FirstRewards) Award(reward, rolls, player, outcome);
                if (stage.Id == 2) CampaignMapStoryComponent.StartForbiddenBook(player, outcome);
            }
            foreach (var reward in stage.Rewards) Award(reward, rolls, player, outcome);
        }

        internal void GrantTeamExperience(PlayerJourney player, int amount)
        {
            player.teamExperience = checked(player.teamExperience + amount);
            while (campaign.TryGetTeamLevel(player.teamLevel, out var current)
                   && current.ExperienceRequired > 0 && player.teamExperience >= current.ExperienceRequired
                   && campaign.TryGetTeamLevel(player.teamLevel + 1, out _))
            {
                player.teamExperience -= current.ExperienceRequired;
                player.teamLevel++;
                TeamLevelRewards.EnqueueTeamLevelReward(player, player.teamLevel);
            }
        }

        internal static void Award(CampaignReward reward, System.Random rolls, PlayerJourney player, StageOutcome outcome)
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
        [System.NonSerialized] ArenaTrainingProgress arenaTrainingProgressComponent;
        internal ArenaTrainingProgress ArenaTrainingProgress => arenaTrainingProgressComponent ??= new ArenaTrainingProgress(this);
        [System.NonSerialized] BossRaidChestOpening bossRaidChestOpeningComponent;
        internal BossRaidChestOpening BossRaidChestOpening => bossRaidChestOpeningComponent ??= new BossRaidChestOpening(this);
        [System.NonSerialized] BossRaidProgress bossRaidProgressComponent;
        internal BossRaidProgress BossRaidProgress => bossRaidProgressComponent ??= new BossRaidProgress(this);
        [System.NonSerialized] CampaignAudioComponent campaignAudioComponentComponent;
        internal CampaignAudioComponent CampaignAudioComponent => campaignAudioComponentComponent ??= new CampaignAudioComponent(this);
        [System.NonSerialized] CampaignMapStoryComponent campaignMapStoryComponentComponent;
        internal CampaignMapStoryComponent CampaignMapStoryComponent => campaignMapStoryComponentComponent ??= new CampaignMapStoryComponent(this);
        [System.NonSerialized] CampaignQuestBattleDialogueComponent campaignQuestBattleDialogueComponentComponent;
        internal CampaignQuestBattleDialogueComponent CampaignQuestBattleDialogueComponent => campaignQuestBattleDialogueComponentComponent ??= new CampaignQuestBattleDialogueComponent(this);
        [System.NonSerialized] CampaignProgressCampaignChapterNotices campaignProgressCampaignChapterNoticesComponent;
        internal CampaignProgressCampaignChapterNotices CampaignProgressCampaignChapterNotices => campaignProgressCampaignChapterNoticesComponent ??= new CampaignProgressCampaignChapterNotices(this);
        [System.NonSerialized] NavigationMapsComponent navigationMapsComponentComponent;
        internal NavigationMapsComponent NavigationMapsComponent => navigationMapsComponentComponent ??= new NavigationMapsComponent(this);
        [System.NonSerialized] CampaignTrophyRoadProgress campaignTrophyRoadProgressComponent;
        internal CampaignTrophyRoadProgress CampaignTrophyRoadProgress => campaignTrophyRoadProgressComponent ??= new CampaignTrophyRoadProgress(this);
        [System.NonSerialized] CampaignHireMailboxComponent campaignHireMailboxComponentComponent;
        internal CampaignHireMailboxComponent CampaignHireMailboxComponent => campaignHireMailboxComponentComponent ??= new CampaignHireMailboxComponent(this);
        [System.NonSerialized] CityEventProgress cityEventProgressComponent;
        internal CityEventProgress CityEventProgress => cityEventProgressComponent ??= new CityEventProgress(this);
        [System.NonSerialized] SpaceportNetworkProgress spaceportNetworkProgressComponent;
        internal SpaceportNetworkProgress SpaceportNetworkProgress => spaceportNetworkProgressComponent ??= new SpaceportNetworkProgress(this);
        [System.NonSerialized] SpaceportPractice spaceportPracticeComponent;
        internal SpaceportPractice SpaceportPractice => spaceportPracticeComponent ??= new SpaceportPractice(this);
        [System.NonSerialized] HeroAppearanceProgress heroAppearanceProgressComponent;
        internal HeroAppearanceProgress HeroAppearanceProgress => heroAppearanceProgressComponent ??= new HeroAppearanceProgress(this);
        [System.NonSerialized] HeroCompanionProgress heroCompanionProgressComponent;
        internal HeroCompanionProgress HeroCompanionProgress => heroCompanionProgressComponent ??= new HeroCompanionProgress(this);
        [System.NonSerialized] RosterEquipment rosterEquipmentComponent;
        internal RosterEquipment RosterEquipment => rosterEquipmentComponent ??= new RosterEquipment(this);
        [System.NonSerialized] DungeonMarketProgress dungeonMarketProgressComponent;
        internal DungeonMarketProgress DungeonMarketProgress => dungeonMarketProgressComponent ??= new DungeonMarketProgress(this);
        [System.NonSerialized] DungeonProgress dungeonProgressComponent;
        internal DungeonProgress DungeonProgress => dungeonProgressComponent ??= new DungeonProgress(this);
        [System.NonSerialized] GuardianIslandProgress guardianIslandProgressComponent;
        internal GuardianIslandProgress GuardianIslandProgress => guardianIslandProgressComponent ??= new GuardianIslandProgress(this);
        [System.NonSerialized] BagSales bagSalesComponent;
        internal BagSales BagSales => bagSalesComponent ??= new BagSales(this);
        [System.NonSerialized] EquipmentCraftingProgress equipmentCraftingProgressComponent;
        internal EquipmentCraftingProgress EquipmentCraftingProgress => equipmentCraftingProgressComponent ??= new EquipmentCraftingProgress(this);
        [System.NonSerialized] EquipmentEnchanting equipmentEnchantingComponent;
        internal EquipmentEnchanting EquipmentEnchanting => equipmentEnchantingComponent ??= new EquipmentEnchanting(this);
        [System.NonSerialized] HeroRunes heroRunesComponent;
        internal HeroRunes HeroRunes => heroRunesComponent ??= new HeroRunes(this);
        [System.NonSerialized] QuantumExchange quantumExchangeComponent;
        internal QuantumExchange QuantumExchange => quantumExchangeComponent ??= new QuantumExchange(this);
        [System.NonSerialized] ArenaChestProgress arenaChestProgressComponent;
        internal ArenaChestProgress ArenaChestProgress => arenaChestProgressComponent ??= new ArenaChestProgress(this);
        [System.NonSerialized] LoginCalendarProgress loginCalendarProgressComponent;
        internal LoginCalendarProgress LoginCalendarProgress => loginCalendarProgressComponent ??= new LoginCalendarProgress(this);
        [System.NonSerialized] ArenaEconomyProgress arenaEconomyProgressComponent;
        internal ArenaEconomyProgress ArenaEconomyProgress => arenaEconomyProgressComponent ??= new ArenaEconomyProgress(this);
        [System.NonSerialized] CityMarketProgress cityMarketProgressComponent;
        internal CityMarketProgress CityMarketProgress => cityMarketProgressComponent ??= new CityMarketProgress(this);
        [System.NonSerialized] GuildExpeditionStockComponent guildExpeditionStockComponentComponent;
        internal GuildExpeditionStockComponent GuildExpeditionStockComponent => guildExpeditionStockComponentComponent ??= new GuildExpeditionStockComponent(this);
        [System.NonSerialized] CampaignMercenaryProgress campaignMercenaryProgressComponent;
        internal CampaignMercenaryProgress CampaignMercenaryProgress => campaignMercenaryProgressComponent ??= new CampaignMercenaryProgress(this);
        [System.NonSerialized] GuildRecruitmentWallet guildRecruitmentWalletComponent;
        internal GuildRecruitmentWallet GuildRecruitmentWallet => guildRecruitmentWalletComponent ??= new GuildRecruitmentWallet(this);
        [System.NonSerialized] AssignmentsProgress assignmentsProgressComponent;
        internal AssignmentsProgress AssignmentsProgress => assignmentsProgressComponent ??= new AssignmentsProgress(this);
        [System.NonSerialized] PetDevelopmentComponent petDevelopmentComponentComponent;
        internal PetDevelopmentComponent PetDevelopmentComponent => petDevelopmentComponentComponent ??= new PetDevelopmentComponent(this);
        [System.NonSerialized] PetProgressComponent petProgressComponentComponent;
        internal PetProgressComponent PetProgressComponent => petProgressComponentComponent ??= new PetProgressComponent(this);
        [System.NonSerialized] IslandJourney islandJourneyComponent;
        internal IslandJourney IslandJourney => islandJourneyComponent ??= new IslandJourney(this);
        [System.NonSerialized] StageAutoBattle stageAutoBattleComponent;
        internal StageAutoBattle StageAutoBattle => stageAutoBattleComponent ??= new StageAutoBattle(this);
        [System.NonSerialized] CampaignDefeatAdvice campaignDefeatAdviceComponent;
        internal CampaignDefeatAdvice CampaignDefeatAdvice => campaignDefeatAdviceComponent ??= new CampaignDefeatAdvice(this);
        [System.NonSerialized] EnergyPurchase energyPurchaseComponent;
        internal EnergyPurchase EnergyPurchase => energyPurchaseComponent ??= new EnergyPurchase(this);
        [System.NonSerialized] HeroRecruitment heroRecruitmentComponent;
        internal HeroRecruitment HeroRecruitment => heroRecruitmentComponent ??= new HeroRecruitment(this);
        [System.NonSerialized] HeroRelicProgress heroRelicProgressComponent;
        internal HeroRelicProgress HeroRelicProgress => heroRelicProgressComponent ??= new HeroRelicProgress(this);
        [System.NonSerialized] HydraProgress hydraProgressComponent;
        internal HydraProgress HydraProgress => hydraProgressComponent ??= new HydraProgress(this);
        [System.NonSerialized] HeroPotions heroPotionsComponent;
        internal HeroPotions HeroPotions => heroPotionsComponent ??= new HeroPotions(this);
        [System.NonSerialized] TeamLevelRewards teamLevelRewardsComponent;
        internal TeamLevelRewards TeamLevelRewards => teamLevelRewardsComponent ??= new TeamLevelRewards(this);
        [System.NonSerialized] TimePortalProgress timePortalProgressComponent;
        internal TimePortalProgress TimePortalProgress => timePortalProgressComponent ??= new TimePortalProgress(this);
        [System.NonSerialized] TournamentProgress tournamentProgressComponent;
        internal TournamentProgress TournamentProgress => tournamentProgressComponent ??= new TournamentProgress(this);
        [System.NonSerialized] CampaignQuestProgress campaignQuestProgressComponent;
        internal CampaignQuestProgress CampaignQuestProgress => campaignQuestProgressComponent ??= new CampaignQuestProgress(this);
        [System.NonSerialized] DailyChestProgress dailyChestProgressComponent;
        internal DailyChestProgress DailyChestProgress => dailyChestProgressComponent ??= new DailyChestProgress(this);
        [System.NonSerialized] DailyQuestProgress dailyQuestProgressComponent;
        internal DailyQuestProgress DailyQuestProgress => dailyQuestProgressComponent ??= new DailyQuestProgress(this);
        [System.NonSerialized] IntroQuestProgress introQuestProgressComponent;
        internal IntroQuestProgress IntroQuestProgress => introQuestProgressComponent ??= new IntroQuestProgress(this);
        [System.NonSerialized] HeroEquipmentBatchComponent heroEquipmentBatchComponentComponent;
        internal HeroEquipmentBatchComponent HeroEquipmentBatchComponent => heroEquipmentBatchComponentComponent ??= new HeroEquipmentBatchComponent(this);
        [System.NonSerialized] HeroRankPromotionComponent heroRankPromotionComponentComponent;
        internal HeroRankPromotionComponent HeroRankPromotionComponent => heroRankPromotionComponentComponent ??= new HeroRankPromotionComponent(this);
        [System.NonSerialized] TrialPortalProgress trialPortalProgressComponent;
        internal TrialPortalProgress TrialPortalProgress => trialPortalProgressComponent ??= new TrialPortalProgress(this);
        [System.NonSerialized] WorkshopProgress workshopProgressComponent;
        internal WorkshopProgress WorkshopProgress => workshopProgressComponent ??= new WorkshopProgress(this);
    }
}
