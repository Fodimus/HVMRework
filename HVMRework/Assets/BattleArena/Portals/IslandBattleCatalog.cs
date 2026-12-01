using System;
using System.Collections.Generic;
using BattleArena.Campaign;
using UnityEngine;
using BattleArena.Tables;

namespace BattleArena.Portals
{
    public static class IslandBattleCatalog
    {
        [Serializable] sealed class Island { public int ExerciseId; public CampaignStage[] Stages; }
        [Serializable] sealed class Source { public Island[] Islands; }
        [Serializable] sealed class LegacySource { public CampaignStage[] Stages; }
        static readonly Dictionary<int,CampaignStage[]> byExercise = new Dictionary<int,CampaignStage[]>();
        static readonly Dictionary<int,CampaignStage> byStage = new Dictionary<int,CampaignStage>();
        static Dictionary<int,CampaignStage> legacy;

        static IslandBattleCatalog()
        {
            var source = GameData.Read<Source>("BattleArena/IslandBattles");
            foreach (var island in source.Islands)
            {
                byExercise.Add(island.ExerciseId,island.Stages);
                for (int i=0;i<island.Stages.Length;i++)
                {
                    var stage=island.Stages[i];
                    if (stage.Level!=i+1 || stage.StageGroup!=island.ExerciseId || stage.Waves?.Length!=3)
                        throw new InvalidOperationException($"Неверная ступень {stage.Id} острова {island.ExerciseId}.");
                    byStage.Add(stage.Id,stage);
                }
            }
        }

        public static CampaignStage GetStage(int stageId) => byStage[stageId];
        public static CampaignStage[] ForExercise(int exerciseId) => byExercise[exerciseId];

        public static CampaignStage GetLegacyStage(int stageId)
        {
            if (legacy==null)
            {
                var rows=GameData.Read<LegacySource>("BattleArena/LegacyIslandBattles").Stages;
                legacy=new Dictionary<int,CampaignStage>(rows.Length);
                foreach (var row in rows) legacy.Add(row.Id,row);
            }
            return legacy[stageId];
        }
    }
}
