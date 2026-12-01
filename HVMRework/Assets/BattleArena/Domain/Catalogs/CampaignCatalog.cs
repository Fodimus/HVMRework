using System;
using System.Collections.Generic;
using BattleArena.Tables;

namespace BattleArena.Campaign
{
    [Serializable]
    public sealed class CampaignStage
    {
        public int Id, ChapterId, StageNumber, StageGroup, Level, RequiredStageId;
        public string Name, ChapterName;
        public int EnergyCost, EnergyReturn, ExperienceReward, FailureExperienceReward;
        public int HeroExperienceReward, TimeoutSeconds;
        public float EnergyGainMultiplier;
        public CampaignWave[] Waves;
        public CampaignReward[] Rewards, FirstRewards;
        public CampaignChapterDrop[] ChapterDrops;
        public string DisplayName => Name;
    }

    [Serializable]
    public sealed class CampaignWave
    {
        public int Id;
        public string Background, Animation;
        public CampaignEnemy[] Enemies;
        public int TrialImmuneDamageType, TrialHealthSupply;
    }

    [Serializable]
    public sealed class CampaignEnemy
    {
        public int UnitId, Level, Stars, Slot, StartingEnergy, Money, SkinId;
        public bool IsBoss;
        // The wave's boss position, its visual size and the pre-battle boss badge are separate fields.
        public bool ShowAsBoss;
        public int VisualSizePercent, FigureForm;
        public float VisualScale => VisualSizePercent > 0 ? VisualSizePercent / 100f : 1f;
        public float HealthMultiplier, DamageMultiplier;
        public EnemyStatOverride FixedStats;
    }

    [Serializable]
    public sealed class EnemyStatOverride
    {
        public float Health, StartingHealth, Attack, Magic, Armor, Resistance;
        public int AbilityLevel;
    }

    [Serializable]
    public sealed class CampaignReward
    {
        public int ItemId, Type, Amount;
        public string Name;
        public float ProbabilityPercent;
        public string[] Platforms;
    }

    [Serializable]
    public sealed class CampaignChapterDrop
    {
        public int Number, DropType, Quality, Count;
        public float ProbabilityPercent;
        public string[] Filters;
    }

    [Serializable]
    public sealed class CampaignTeamLevel
    {
        public int Level, MaxEnergy, MaxHeroLevel;
        // exp2 exists throughout the published range. The exp and exp3 variants have gaps.
        public int ExperienceRequired, ExperienceLegacy, ExperienceAlternate;
        public CampaignReward[] Rewards;
    }

    [Serializable]
    public sealed class CampaignStartingHero
    {
        public int UnitId, Level, Stars, Rank;
        public int[] Equipment, Skills;
    }

    [Serializable]
    public struct CampaignRankStats
    {
        public float Hp, PhysicalAttack, MagicPower, Armor, MagicResistance;
        public float Strength, Agility, Intelligence, PhysicalCrit, MagicCrit, Energy;

        internal static CampaignRankStats Interpolate(CampaignRankStats a, CampaignRankStats b, float t)
        {
            return new CampaignRankStats
            {
                Hp = DomainMath.Lerp(a.Hp, b.Hp, t),
                PhysicalAttack = DomainMath.Lerp(a.PhysicalAttack, b.PhysicalAttack, t),
                MagicPower = DomainMath.Lerp(a.MagicPower, b.MagicPower, t),
                Armor = DomainMath.Lerp(a.Armor, b.Armor, t),
                MagicResistance = DomainMath.Lerp(a.MagicResistance, b.MagicResistance, t),
                Strength = DomainMath.Lerp(a.Strength, b.Strength, t),
                Agility = DomainMath.Lerp(a.Agility, b.Agility, t),
                Intelligence = DomainMath.Lerp(a.Intelligence, b.Intelligence, t),
                PhysicalCrit = DomainMath.Lerp(a.PhysicalCrit, b.PhysicalCrit, t),
                MagicCrit = DomainMath.Lerp(a.MagicCrit, b.MagicCrit, t),
                Energy = DomainMath.Lerp(a.Energy, b.Energy, t)
            };
        }
    }

    public sealed class CampaignCatalog
    {
        [Serializable]
        private sealed class Content
        {
            public CampaignStage[] Stages;
            public CampaignTeamLevel[] TeamLevels;
            public CampaignStartingHero[] StartingHeroes;
            public int StartingGold, StartingGems;
        }

        [Serializable]
        private sealed class EnemyRanks
        {
            public int UnitId;
            public CampaignRankStats[] Values;
        }

        [Serializable]
        private sealed class RankContent
        {
            public EnemyRanks[] Units;
        }

        private const string ResourcePrefix = "BattleArena/";
        private static CampaignCatalog instance;
        private readonly Content content;
        private readonly Dictionary<int, CampaignStage> stages = new Dictionary<int, CampaignStage>();
        private readonly Dictionary<int, CampaignTeamLevel> levels = new Dictionary<int, CampaignTeamLevel>();
        private readonly Dictionary<int, CampaignRankStats[]> ranks = new Dictionary<int, CampaignRankStats[]>();
        private readonly Dictionary<int, CampaignStage> nextStages = new Dictionary<int, CampaignStage>();

        private CampaignCatalog(Content source, RankContent sourceRanks)
        {
            content = source;
            foreach (var stage in source.Stages)
                stages.Add(stage.Id, stage);
            foreach (var stage in source.Stages)
            {
                if (!stages.TryGetValue(stage.RequiredStageId, out var previous))
                    continue;
                // Branches may unlock a higher difficulty. Continue in the current difficulty first.
                if (!nextStages.TryGetValue(previous.Id, out var current)
                    || (current.Level != previous.Level && stage.Level == previous.Level))
                    nextStages[previous.Id] = stage;
            }
            foreach (var level in source.TeamLevels)
                levels.Add(level.Level, level);
            foreach (var unit in sourceRanks.Units)
                ranks.Add(unit.UnitId, unit.Values);
        }

        public IReadOnlyList<CampaignStage> Stages => content.Stages;
        public IReadOnlyList<CampaignStartingHero> StartingHeroes => content.StartingHeroes;
        public int StartingGold => content.StartingGold;
        public int StartingGems => content.StartingGems;

        public static CampaignCatalog Load()
        {
            if (instance != null)
                return instance;
            var source = LoadJson<Content>("CampaignStages");
            var sourceRanks = LoadJson<RankContent>("CampaignEnemyRanks");
            instance = new CampaignCatalog(source, sourceRanks);
            return instance;
        }

        private static T LoadJson<T>(string name) where T : class
        {
            return GameData.Read<T>(ResourcePrefix + name);
        }

        public bool TryGetStage(int id, out CampaignStage stage) => stages.TryGetValue(id, out stage);

        public bool TryGetNextStage(int id, out CampaignStage stage) => nextStages.TryGetValue(id, out stage);

        public bool TryGetTeamLevel(int level, out CampaignTeamLevel definition) =>
            levels.TryGetValue(level, out definition);

        // Estimated-rank contributions from the campaign E.* fields, before base stats and wave factors.
        public bool TryGetRankStats(int unitId, int level, out CampaignRankStats stats)
        {
            stats = default;
            if (level < 1 || !ranks.TryGetValue(unitId, out var values) || values.Length == 0)
                return false;
            int lower = DomainMath.Min((level - 1) / 10, values.Length - 1);
            int upper = DomainMath.Min(lower + 1, values.Length - 1);
            float fraction = ((level - 1) % 10) / 10f;
            stats = CampaignRankStats.Interpolate(values[lower], values[upper], fraction);
            return true;
        }
    }
}
