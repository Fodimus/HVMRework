using System;
using System.Collections.Generic;
using BattleArena.Campaign;
using UnityEngine;

namespace BattleArena.Guardians
{
    [Serializable]
    public sealed class GuardianIsland
    {
        public int NodeId, QuestId, BossId;
        public string Name, BossName, Icon;
        // The verified first and highest enemy-level records, in that order.
        public CampaignStage[] Battles;
    }

    public sealed class GuardianIslandCatalog
    {
        [Serializable] sealed class Data { public int TeamLevel; public GuardianIsland[] Islands; }
        readonly Data data;
        readonly Dictionary<int,GuardianIsland> byStage = new Dictionary<int,GuardianIsland>();
        static GuardianIslandCatalog instance;

        GuardianIslandCatalog(Data source)
        {
            data = source;
            foreach (var island in data.Islands)
                foreach (var stage in island.Battles) byStage.Add(stage.Id,island);
        }

        public IReadOnlyList<GuardianIsland> Islands => data.Islands;
        public int RequiredTeamLevel => data.TeamLevel;
        public bool TryGetBattle(int id, out GuardianIsland island, out CampaignStage stage)
        {
            stage = null;
            if (!byStage.TryGetValue(id,out island)) return false;
            stage = id == island.NodeId ? island.Battles[0] : island.Battles[1];
            return true;
        }

        // One-time payouts set for the port. Monster stats come directly from the archive.
        public static int FirstClearGold(GuardianIsland island, int battleId) => battleId == island.NodeId ? 5000 : 20000;

        public static GuardianIslandCatalog Load()
        {
            if (instance != null) return instance;
            var source = Resources.Load<TextAsset>("BattleArena/GuardianIsland");
            if (source == null) throw new InvalidOperationException("Нет таблицы Острова стражей.");
            return instance = new GuardianIslandCatalog(JsonUtility.FromJson<Data>(source.text));
        }
    }
}
