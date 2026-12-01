using System;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;

namespace BattleArena.Arena.Training
{
    [Serializable]
    public sealed class ArenaTrainingHero
    {
        public int UnitId, Level, Stars, Rank, SkinId;
        public bool HasSkin;
    }

    [Serializable]
    public sealed class ArenaTrainingOpponent
    {
        public int Id, TeamLevel;
        public string NameKey, Name, AvatarKey;
        public ArenaTrainingHero[] Heroes;
        public string DisplayName => string.IsNullOrEmpty(Name) ? $"Тренировочный отряд №{Id}" : Name;
    }

    public sealed class ArenaTrainingCatalog
    {
        [Serializable]
        private sealed class Content
        {
            public int RequiredStageId, RequiredTeamLevel, RequiredWins, TimeoutSeconds;
            public float LeagueHpMultiplier, LeagueEnergyMultiplier;
            public int LeagueTeamExperience, LeagueArenaCoins, LeagueRewardedWins;
            public ArenaTrainingOpponent[] Opponents;
        }

        private static ArenaTrainingCatalog instance;
        private readonly Content data;
        private readonly Dictionary<int, ArenaTrainingOpponent> byId;
        private ArenaTrainingCatalog(Content content)
        {
            data = content;
            byId = content.Opponents.ToDictionary(o => o.Id);
        }

        public int RequiredStageId => data.RequiredStageId;
        public int RequiredTeamLevel => data.RequiredTeamLevel;
        public int RequiredWins => data.RequiredWins;
        public int TimeoutSeconds => data.TimeoutSeconds;
        public float LeagueHpMultiplier => data.LeagueHpMultiplier;
        public float LeagueEnergyMultiplier => data.LeagueEnergyMultiplier;
        public int LeagueTeamExperience => data.LeagueTeamExperience;
        public int LeagueArenaCoins => data.LeagueArenaCoins;
        public int LeagueRewardedWins => data.LeagueRewardedWins;
        public IReadOnlyList<ArenaTrainingOpponent> Opponents => data.Opponents;

        public bool TryGetOpponent(int id, out ArenaTrainingOpponent opponent) => byId.TryGetValue(id, out opponent);

        public static ArenaTrainingCatalog Load()
        {
            if (instance != null) return instance;
            var asset = Resources.Load<TextAsset>("BattleArena/ArenaTraining");
            if (asset == null) throw new InvalidOperationException("Не найден каталог тренировочного лагеря.");
            instance = new ArenaTrainingCatalog(JsonUtility.FromJson<Content>(asset.text));
            return instance;
        }
    }
}
