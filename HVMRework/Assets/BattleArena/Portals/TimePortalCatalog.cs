using System;
using System.Collections.Generic;
using UnityEngine;
using BattleArena.Campaign;

namespace BattleArena.Portals
{
    [Serializable]
    public sealed class TimePortalStage
    {
        public int ExerciseId, DailyQuestId, DailyQuestTarget;
        public string DailyQuestDescription, MapImage;
        public int MapX, MapY, OriginX, OriginY;
        [NonSerialized] public CampaignStage Battle;
        [NonSerialized] public CampaignStage[] Tiers;
        public string Name => Battle.Name;

        internal TimePortalStage AtTier(CampaignStage stage)
        {
            var copy=(TimePortalStage)MemberwiseClone();
            copy.Battle=stage;
            return copy;
        }
    }

    public sealed class TimePortalCatalog
    {
        [Serializable]
        sealed class Content
        {
            public int BuildingId, RequiredTeamLevel;
            public string UnlockKey;
            public TimePortalStage[] Stages;
        }

        static TimePortalCatalog instance;
        readonly Content source;
        readonly Dictionary<int, TimePortalStage> byBattle = new Dictionary<int, TimePortalStage>();

        TimePortalCatalog(Content data)
        {
            source = data;
        }

        void LoadBattles()
        {
            if (byBattle.Count!=0) return;
            foreach (var island in source.Stages)
            {
                island.Tiers=IslandBattleCatalog.ForExercise(island.ExerciseId);
                island.Battle=island.Tiers[0];
                foreach (var stage in island.Tiers) byBattle.Add(stage.Id, stage==island.Battle ? island : island.AtTier(stage));
            }
        }

        public int BuildingId => source.BuildingId;
        public int RequiredTeamLevel => source.RequiredTeamLevel;
        public string UnlockKey => source.UnlockKey;
        public IReadOnlyList<TimePortalStage> Stages { get { LoadBattles(); return source.Stages; } }
        public bool HasPublishedSchedule => true;
        public bool HasPublishedDailyLimit => true;
        public bool HasPublishedStageRewards => true;

        public bool IsUnlocked(int teamLevel) => teamLevel >= RequiredTeamLevel;
        public bool TryGetStage(int battleId, out TimePortalStage stage)
        {
            LoadBattles();
            return byBattle.TryGetValue(battleId,out stage);
        }

        public static TimePortalCatalog Load()
        {
            if (instance != null) return instance;
            var text = Resources.Load<TextAsset>("BattleArena/TimePortal");
            if (text == null) throw new InvalidOperationException("Missing time portal catalog.");
            instance = new TimePortalCatalog(JsonUtility.FromJson<Content>(text.text));
            return instance;
        }
    }
}
