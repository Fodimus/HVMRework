using System;
using System.Collections.Generic;
using BattleArena.Campaign;
using UnityEngine;

namespace BattleArena.Trials
{
    [Serializable] public sealed class TrialIsland
    {
        public int NodeId, QuestId, ItemId;
        public string Name, Icon, ItemName;
        [NonSerialized] public CampaignStage[] Stages;

        public string Describe(CampaignStage stage)
        {
            var wave = stage.Waves[0];
            if (wave.TrialImmuneDamageType == 1) return "Враги поглощают физический урон. Выберите героев с магическими атаками.";
            if (wave.TrialImmuneDamageType == 2) return "Враги поглощают магический урон. Выберите героев с физическими атаками.";
            return $"Яд снижает восстановление здоровья на {-wave.TrialHealthSupply} HP в секунду. Лечение поможет отряду пережить три волны.";
        }
    }

    public sealed class TrialPortalCatalog
    {
        [Serializable] sealed class Data { public int TeamLevel; public TrialIsland[] Islands; }
        readonly Data data;
        readonly Dictionary<int,(TrialIsland island,CampaignStage stage)> stages = new Dictionary<int,(TrialIsland,CampaignStage)>();
        static TrialPortalCatalog instance;

        TrialPortalCatalog(Data data)
        {
            this.data = data;
        }

        void LoadBattles()
        {
            if (stages.Count!=0) return;
            foreach (var island in data.Islands)
            {
                island.Stages = Portals.IslandBattleCatalog.ForExercise(island.NodeId);
                foreach (var stage in island.Stages) stages.Add(stage.Id,(island,stage));
            }
        }
        public int RequiredTeamLevel => data.TeamLevel;
        public IReadOnlyList<TrialIsland> Islands { get { LoadBattles(); return data.Islands; } }
        public bool TryGetStage(int id,out TrialIsland island,out CampaignStage stage)
        {
            LoadBattles();
            bool found = stages.TryGetValue(id,out var record);
            island = record.island; stage = record.stage;
            return found;
        }
        public static TrialPortalCatalog Load()
        {
            if (instance != null) return instance;
            var text = Resources.Load<TextAsset>("BattleArena/TrialPortal");
            if (text == null) throw new InvalidOperationException("Нет таблицы портала испытаний.");
            return instance = new TrialPortalCatalog(JsonUtility.FromJson<Data>(text.text));
        }
    }
}
