using System;
using System.Collections.Generic;
using BattleArena.Campaign;
using UnityEngine;

namespace BattleArena.Dungeon
{
    [Serializable]
    public sealed class DungeonReward
    {
        public int Type, ItemId, Amount;
        public bool RandomHeroQuantum;
        public string ObservedName;

        internal DungeonReward Copy() => new DungeonReward
        {
            Type = Type, ItemId = ItemId, Amount = Amount, RandomHeroQuantum = RandomHeroQuantum, ObservedName = ObservedName
        };
    }

    public sealed class DungeonFloor
    {
        public int Number, EnergyCost, VictoryCoins, TeamExperience;
        public int[] GateUnits, ChestPrices;
        public string[] GatePortraits;
        public DungeonReward[] ChestPool, Milestone;
        public CampaignStage Stage;
        internal int[] QuantumItemIds;
    }

    public sealed class DungeonCatalog
    {
        [Serializable]
        sealed class FloorRow
        {
            public int Number, Level, Stars, EnergyCost, VictoryCoins, TeamExperience, EnergyReturn;
            public int[] GateUnits, ChestPrices, QuantumItemIds, GateHealth, GateBaseHealth;
            public string[] GatePortraits;
            public DungeonReward[] ChestPool;
            public string Background;
        }

        [Serializable]
        sealed class MilestoneRow
        {
            public int Floor;
            public DungeonReward[] Rewards;
        }

        [Serializable]
        sealed class Source
        {
            public int RequiredTeamLevel, BattleSeconds;
            public FloorRow[] Floors;
            public MilestoneRow[] Milestones;
        }

        static DungeonCatalog instance;
        readonly Dictionary<int, FloorRow> floors = new Dictionary<int, FloorRow>();
        readonly Dictionary<int, DungeonReward[]> milestones = new Dictionary<int, DungeonReward[]>();
        readonly Source source;
        public IReadOnlyList<int> MilestoneFloors { get; }
        public int RequiredTeamLevel => source.RequiredTeamLevel;
        public int HighestAvailableFloor { get; }

        DungeonCatalog(Source source)
        {
            this.source = source;
            var numbers = new List<int>();
            foreach (var row in source.Milestones)
            {
                milestones.Add(row.Floor, row.Rewards);
                numbers.Add(row.Floor);
            }
            numbers.Sort();
            MilestoneFloors = numbers.AsReadOnly();
            foreach (var row in source.Floors)
            {
                floors.Add(row.Number, row);
                HighestAvailableFloor = Math.Max(HighestAvailableFloor, row.Number);
            }
        }

        public static DungeonCatalog Load()
        {
            if (instance != null) return instance;
            var asset = Resources.Load<TextAsset>("BattleArena/Dungeon");
            if (asset == null) throw new InvalidOperationException("Dungeon data missing.");
            instance = new DungeonCatalog(JsonUtility.FromJson<Source>(asset.text));
            return instance;
        }

        public bool TryGetFloor(int number, out DungeonFloor floor)
        {
            floor = null;
            if (!floors.TryGetValue(number, out var row)) return false;
            TryGetMilestone(number, out var rewards);
            floor = new DungeonFloor
            {
                Number = row.Number, EnergyCost = row.EnergyCost, VictoryCoins = row.VictoryCoins,
                TeamExperience = row.TeamExperience, GateUnits = (int[])row.GateUnits.Clone(),
                GatePortraits = (string[])row.GatePortraits.Clone(),
                ChestPrices = (int[])row.ChestPrices.Clone(), QuantumItemIds = (int[])row.QuantumItemIds.Clone(),
                ChestPool = Array.ConvertAll(row.ChestPool, reward => reward.Copy()),
                Milestone = rewards, Stage = BuildStage(row)
            };
            return true;
        }

        public bool TryGetMilestone(int number, out DungeonReward[] rewards)
        {
            if (milestones.TryGetValue(number, out var contents))
            {
                rewards = Array.ConvertAll(contents, reward => reward.Copy());
                return true;
            }
            rewards = Array.Empty<DungeonReward>();
            return false;
        }

        public bool TryGetBattle(int number, out CampaignStage stage)
        {
            stage = null;
            if (!floors.TryGetValue(number, out var row)) return false;
            stage = BuildStage(row);
            return true;
        }

        CampaignStage BuildStage(FloorRow row)
        {
            int id = 830000 + row.Number;
            var enemies = new CampaignEnemy[row.GateUnits.Length];
            for (int i = 0; i < enemies.Length; ++i)
            {
                // The gate orders portraits back-to-front. Combat slot 1 is the front line.
                int gateIndex = enemies.Length - 1 - i;
                float hpMultiplier = (float)row.GateHealth[gateIndex] / row.GateBaseHealth[gateIndex];
                enemies[i] = new CampaignEnemy
                {
                    UnitId = row.GateUnits[gateIndex], Slot = i + 1, Level = row.Level, Stars = row.Stars,
                    HealthMultiplier = hpMultiplier, DamageMultiplier = 1
                };
            }
            return new CampaignStage
            {
                Id = id, StageNumber = row.Number, Level = 1, Name = "Этаж " + row.Number,
                ChapterName = "Подземелье", EnergyCost = row.EnergyCost, EnergyReturn = row.EnergyReturn,
                ExperienceReward = row.TeamExperience, TimeoutSeconds = source.BattleSeconds, EnergyGainMultiplier = 1,
                Waves = new[] { new CampaignWave { Id = id, Background = row.Background, Enemies = enemies } },
                Rewards = Array.Empty<CampaignReward>(), FirstRewards = Array.Empty<CampaignReward>(),
                ChapterDrops = Array.Empty<CampaignChapterDrop>()
            };
        }

        public static DungeonReward[] RollFloorChests(DungeonFloor floor, int seed)
        {
            if (floor == null) throw new ArgumentNullException(nameof(floor));
            var rewards = Array.ConvertAll(floor.ChestPool, reward => reward.Copy());
            var random = new System.Random(seed);
            foreach (var reward in rewards)
            {
                if (!reward.RandomHeroQuantum) continue;
                reward.ItemId = floor.QuantumItemIds[random.Next(floor.QuantumItemIds.Length)];
                reward.RandomHeroQuantum = false;
            }
            // The three distinct classes were observed. Their unopened positions have no published weights.
            for (int i = rewards.Length - 1; i > 0; --i)
            {
                int j = random.Next(i + 1);
                var previous = rewards[i];
                rewards[i] = rewards[j];
                rewards[j] = previous;
            }
            return rewards;
        }
    }
}
