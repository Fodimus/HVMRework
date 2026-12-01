using System;
using BattleArena.Ports;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using BattleArena.Campaign;
using UnityEngine;

namespace BattleArena.Progression
{
    [Serializable]
    public sealed partial class HeroProgress
    {
        public int unitId;
        public int level = 2;
        public long experience;
        public int stars = 1;
        public int rank = 1;
        public int[] equipment = Array.Empty<int>();
        public List<LearnedSkill> trainedSkills = new List<LearnedSkill>();

        // An absent override leaves the level in the assigned slot's original definition.
        public int SkillLevelOverride(int skillId) =>
            trainedSkills?.Find(s => s.skillId == skillId)?.level ?? -1;

        public void GainExperience(int amount, int[] thresholds, int levelCap)
        {
            experience = checked(experience + amount);
            while (level < levelCap && level < thresholds.Length && thresholds[level - 1] > 0
                   && experience >= thresholds[level - 1])
            {
                experience -= thresholds[level - 1];
                level++;
            }
        }
    }

    [Serializable]
    public sealed class LearnedSkill
    {
        public int skillId, level;
    }

    [Serializable]
    public sealed class ItemQuantity
    {
        public int id;
        public long count;
    }

    public enum StageAttemptKind { Campaign, TimePortal, BossRaid, GuardianIsland, TrialPortal, Dungeon, SpaceportPractice, SpaceportNetwork }

    [Serializable]
    public sealed class EquipmentSourceReturn
    {
        public int itemId, heroId, page;
        public int[] recipes;
    }

    [Serializable]
    public sealed class StageAttempt
    {
        public string token;
        public int stageId;
        public EquipmentSourceReturn equipmentSource;
        public CampaignHiredHero campaignHire;
        public bool HasHiredHero => !string.IsNullOrEmpty(campaignHire?.requestId) && campaignHire.hero?.unitId>0;
        // First portal build saved only this flag; retain interrupted attempts on update.
        [SerializeField] bool timePortal = false;
        public StageAttemptKind kind;
        public StageAttemptKind Kind => timePortal ? StageAttemptKind.TimePortal : kind;
        public bool IsBossRaid => Kind == StageAttemptKind.BossRaid;
        public long portalDay, trialDay;
        public int islandRulesVersion;
        public int energyPaid;
        public int questDialogueLinesRead;
        public int portFlight, portSector, portOpponent;
        public int[] team;
    }

    [Serializable]
    public sealed partial class PlayerJourney
    {
        public const int CurrentVersion = 3;
        public int version = CurrentVersion;
        public long coins;
        public long gems;
        public long teamExperience;
        public int teamLevel = 1;
        public int energy;
        public long energyUpdatedAt;
        public int skillPoints;
        public long nextSkillPointAt;
        public List<HeroProgress> heroes = new List<HeroProgress>();
        public int[] team = Array.Empty<int>();
        public List<int> completedStages = new List<int>();
        public bool introductoryBattleWon;
        // Saves written before this flag received the tutorial gold in advance.
        // Default false deliberately leaves their wallet and any in-flight battle intact.
        public bool introductoryGoldDue;
        public List<int> threeStarStages = new List<int>();
        public List<ItemQuantity> items = new List<ItemQuantity>();
        public StageAttempt attempt;

        public static PlayerJourney Create(CampaignCatalog source, int startingEnergy)
        {
            return new PlayerJourney
            {
                landingMap = LandingMap.World, mapChapter = 1, mapDifficulty = 1,
                energy = startingEnergy,
                energyUpdatedAt = DateTimeOffset.UtcNow.ToUnixTimeSeconds(),
                workshopCreatedAt = DateTimeOffset.UtcNow.ToUnixTimeSeconds(),
                skillPoints = SkillProgressionRules.Load().MaxSkillPoints,
                coins = checked(source.StartingGold - CampaignProgress.IntroductoryGold),
                introductoryGoldDue = true,
                gems = source.StartingGems,
                heroes = source.StartingHeroes.Select(h => new HeroProgress
                {
                    unitId = h.UnitId, level = h.Level, stars = h.Stars, rank = h.Rank,
                    // The guest tutorial shows empty gear slots. It awards the first rune
                    // to the bag and asks the player to equip it after the introductory fight.
                    equipment = Array.Empty<int>()
                }).ToList(),
                team = source.StartingHeroes.Select(h => h.UnitId).Take(5).ToArray()
            };
        }

        public HeroProgress Hero(int unitId) => heroes.Find(h => h.unitId == unitId);

        public void SetTeam(IReadOnlyList<int> selection)
        {
            if (selection.Count > 5 || selection.Distinct().Count() != selection.Count
                || selection.Any(id => Hero(id) == null))
                throw new InvalidOperationException("Недоступный состав отряда.");
            team = selection.ToArray();
        }

        public void AddItem(int itemId, int count) => AddItem(itemId, (long)count);

        public void AddItem(int itemId, long count)
        {
            if (count <= 0) return;
            // Historic saves may split a single item's balance over several stacks.
            if (GetItemCount(itemId) > long.MaxValue - count) throw new OverflowException("Переполнен запас предмета.");
            RecordIntroItem(itemId,(int)Math.Min(count,int.MaxValue));
            var entry = items.Find(x => x.id == itemId && x.count >= 0);
            if (entry == null)
            {
                entry = new ItemQuantity { id = itemId };
                items.Add(entry);
            }
            entry.count = checked(entry.count + count);
        }

        public long GetItemCount(int itemId) =>
            items.Where(stack => stack.id == itemId && stack.count > 0).Sum(stack => stack.count);

        public bool TrySpendItem(int itemId, long count)
        {
            if (count < 0 || GetItemCount(itemId) < count) return false;
            if (count == 0) return true;
            // Preserve the known opening balance when a pre-introduction profile spends its first stones.
            if (introQuests?.initialized != true && BattleArena.Items.ItemCatalog.Load().TryGetItem(itemId, out var item) && item.Category == 4)
                IntroLedger();
            long remaining = count;
            foreach (var stack in items)
            {
                if (stack.id != itemId || stack.count <= 0) continue;
                long take = Math.Min(remaining, stack.count);
                stack.count -= take;
                remaining -= take;
                if (remaining == 0) break;
            }
            items.RemoveAll(stack => stack.id == itemId && stack.count == 0);
            return true;
        }
    }

    // Each mutation reloads the last committed profile under a lock. Spending energy,
    // recording an attempt and redeeming its rewards can therefore be committed atomically.
    // Loads, migrates and saves the player profile (campaign-v1.json). The file itself is kept by the storage port
    // (GreenT Saves in the game): atomic replace, a .bak copy and a cross-process lock.
    public sealed class JourneyStore
    {
        public const string FileName = "campaign-v1.json";
        const string UnreadableMessage = "Не удалось прочитать сохранение кампании и его резервную копию.";

        readonly IDocumentStorage<PlayerJourney> storage;
        readonly Func<PlayerJourney> create;

        // Transitional for the verification scenarios that build a store directly; the game passes the storage from DI.
        public JourneyStore(string directory, Func<PlayerJourney> create)
            : this(directory, create, new BattleArena.Infrastructure.GreenTDocumentStorageFactory())
        {
        }

        public JourneyStore(string directory, Func<PlayerJourney> create, IDocumentStorageFactory storageFactory)
        {
            storage = storageFactory.Create(directory, FileName, new JourneyFormat(), UnreadableMessage);
            this.create = create;
        }

        public PlayerJourney Load() => Change(null);

        public PlayerJourney Change(Action<PlayerJourney> mutation) => storage.Transact(transaction =>
        {
            var profile = transaction.Read(IsUsable, out var recovered);
            bool fresh = profile == null;
            if (fresh) profile = create();
            bool migrated = profile.version < PlayerJourney.CurrentVersion;
            if (profile.version == 1)
            {
                profile.version = 2;
                profile.skillPoints = SkillProgressionRules.Load().MaxSkillPoints;
                foreach (var hero in profile.heroes) hero.trainedSkills = new List<LearnedSkill>();
            }
            if (profile.version == 2)
            {
                profile.claimedCampaignQuests ??= new List<int>();
                // The first Windows collection build charged the catalogue price for tutorial Raven.
                if (profile.Hero(4) != null && profile.claimedCampaignQuests.Contains(40001))
                    profile.coins = checked(profile.coins + 600);
                CampaignProgress.RestoreTeamLevelRewards(profile);
                profile.version = PlayerJourney.CurrentVersion;
            }
            mutation?.Invoke(profile);
            if (fresh || recovered || migrated || mutation != null) transaction.Commit(profile, keepBackup: !recovered);
            return profile;
        });

        static bool IsUsable(PlayerJourney profile)
        {
            if (profile.version == 0) return false;
            if (profile.version < 1 || profile.version > PlayerJourney.CurrentVersion) throw new NotSupportedException("Эта версия сохранения требует обновления игры.");
            return profile.teamLevel > 0 && profile.heroes != null && profile.heroes.Count > 0
                && profile.heroes.All(h => h != null && h.unitId > 0 && h.level > 0)
                && profile.team != null && profile.items != null && profile.completedStages != null;
        }

        // The profile JSON exactly as Unity serializes it, so existing saves and verification fixtures stay readable.
        sealed class JourneyFormat : IDocumentFormat<PlayerJourney>
        {
            public string Serialize(PlayerJourney profile) => BattleArena.Infrastructure.UnityJson.ToJson(profile);

            public PlayerJourney Deserialize(string json)
            {
                try
                {
                    var profile = BattleArena.Infrastructure.UnityJson.FromJson<PlayerJourney>(json);
                    if (profile != null) BattleArena.Market.GuildExpeditionImport.Read(profile, json);
                    return profile;
                }
                catch (ArgumentException) { return null; }
                catch (Newtonsoft.Json.JsonException) { return null; }
            }
        }
    }
}
