using System;
using System.Collections.Generic;
using BattleArena.Campaign;
using UnityEngine;

namespace BattleArena.BossRaids
{
    [Serializable]
    public sealed class BossRaidStage
    {
        public CampaignStage Battle;
        public int Level, BossId, BossUnitId, BossMoney, ChestId, FirstChestId;
        public string ChestKey, FirstChestKey;
        public string ChestName(bool first) => ChestDisplayName(first ? FirstChestKey : ChestKey);
        public static string ChestDisplayName(string key) => key == "royal" ? "Королевский сундук" :
            key == "gold" ? "Золотой сундук" : key;
    }

    public sealed class BossRaidCatalog
    {
        [Serializable] sealed class Data { public int RequiredTeamLevel; public BossRaidStage[] Stages; }
        readonly Data source;
        readonly Dictionary<int, BossRaidStage> byId = new Dictionary<int, BossRaidStage>();
        static BossRaidCatalog instance;
        BossRaidCatalog(Data data)
        {
            source = data;
            foreach (var stage in data.Stages) byId.Add(stage.Battle.Id, stage);
        }
        public int RequiredTeamLevel => source.RequiredTeamLevel;
        public IReadOnlyList<BossRaidStage> Stages => source.Stages;
        public bool TryGetStage(int id, out BossRaidStage stage) => byId.TryGetValue(id, out stage);
        public bool CanEnter(int teamLevel, BossRaidStage stage) => teamLevel >= RequiredTeamLevel && teamLevel >= stage.Level;
        public static BossRaidCatalog Load()
        {
            if (instance != null) return instance;
            var text = Resources.Load<TextAsset>("BattleArena/BossRaids");
            if (text == null) throw new InvalidOperationException("Не найден каталог боссов.");
            return instance = new BossRaidCatalog(JsonUtility.FromJson<Data>(text.text));
        }
    }
}
