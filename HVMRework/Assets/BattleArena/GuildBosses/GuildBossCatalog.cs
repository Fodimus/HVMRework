using System;
using System.Collections.Generic;
using BattleArena.Campaign;
using UnityEngine;

namespace BattleArena.GuildBosses
{
    [Serializable]
    public sealed class GuildBossLevel
    {
        public int Level, AbilityLevel, Health, Damage, Armor, Resistance, Skin;
        public float Scale, AbilityMultiplier;
    }

    [Serializable]
    public sealed class GuildBossAbility
    {
        public int Id, MinimumLevel, SkillId, SourceHeroId;
    }

    public sealed class GuildBossCatalog
    {
        [Serializable]
        sealed class Content
        {
            public int ConfigId, UnitId, RequiredTeamLevel;
            public string Name, Background, ParticipationText;
            public string[] Tags;
            public GuildBossLevel[] Levels;
            public GuildBossAbility[] Abilities;
        }

        static GuildBossCatalog instance;
        readonly Content content;

        GuildBossCatalog(Content content)
        {
            if (content?.Levels == null || content.Levels.Length == 0)
                throw new InvalidOperationException("В каталоге Гидры отсутствуют уровни.");
            for (int i = 0; i < content.Levels.Length; ++i)
                if (content.Levels[i].Level != i + 1 || content.Levels[i].Health <= 0)
                    throw new InvalidOperationException("Нарушена последовательность уровней Гидры.");
            this.content = content;
        }

        public int ConfigId => content.ConfigId;
        public int UnitId => content.UnitId;
        public int RequiredTeamLevel => content.RequiredTeamLevel;
        public string Name => content.Name;
        public string Background => content.Background;
        public string ParticipationText => content.ParticipationText;
        public IReadOnlyList<string> Tags => content.Tags;
        public IReadOnlyList<GuildBossLevel> Levels => content.Levels;
        public IReadOnlyList<GuildBossAbility> Abilities => content.Abilities;

        public static GuildBossCatalog Load()
        {
            if (instance != null) return instance;
            var resource = Resources.Load<TextAsset>("BattleArena/GuildBoss");
            if (resource == null) throw new InvalidOperationException("Не найден каталог гильдейской Гидры.");
            return instance = new GuildBossCatalog(JsonUtility.FromJson<Content>(resource.text));
        }

        public bool TryGetLevel(int level, out GuildBossLevel result)
        {
            result = level > 0 && level <= content.Levels.Length ? content.Levels[level - 1] : null;
            return result != null;
        }

        public CampaignStage BuildEncounter(int battleSeconds)
        {
            var waves = new CampaignWave[content.Levels.Length];
            for (int i = 0; i < waves.Length; ++i)
                waves[i] = Wave(content.Levels[i], content.Levels[i].Health);
            return Stage(waves, 1, battleSeconds);
        }

        public CampaignStage BuildBattle(int level, int remainingHp, int battleSeconds = 0)
        {
            if (!TryGetLevel(level, out var row)) throw new ArgumentOutOfRangeException(nameof(level));
            if (remainingHp < 1 || remainingHp > row.Health) throw new ArgumentOutOfRangeException(nameof(remainingHp));
            return Stage(new[] { Wave(row, remainingHp) }, level, battleSeconds);
        }

        CampaignWave Wave(GuildBossLevel row, int startingHealth)
        {
            var boss = new CampaignEnemy
            {
                UnitId = UnitId, Slot = 1, Level = row.AbilityLevel, IsBoss = true, ShowAsBoss = true,
                HealthMultiplier = 1, DamageMultiplier = 1,
                VisualSizePercent = Mathf.RoundToInt(row.Scale * 100), FigureForm = row.Skin,
                FixedStats = new EnemyStatOverride
                {
                    Health = row.Health, StartingHealth = startingHealth, Attack = row.Damage, Magic = row.Damage,
                    Armor = row.Armor, Resistance = row.Resistance, AbilityLevel = row.AbilityLevel
                }
            };
            return new CampaignWave { Id = row.Level, Background = Background, Enemies = new[] { boss } };
        }

        CampaignStage Stage(CampaignWave[] waves, int level, int battleSeconds)
        {
            if (battleSeconds < 0) throw new ArgumentOutOfRangeException(nameof(battleSeconds));
            return new CampaignStage
            {
                Id = UnitId, Name = Name, Level = level, StageNumber = level, Waves = waves,
                EnergyGainMultiplier = 1, TimeoutSeconds = battleSeconds, Rewards = Array.Empty<CampaignReward>(),
                FirstRewards = Array.Empty<CampaignReward>(), ChapterDrops = Array.Empty<CampaignChapterDrop>()
            };
        }
    }
}
