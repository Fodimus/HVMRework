using System;
using System.Collections.Generic;
using UnityEngine;
using BattleArena.Tables;

namespace BattleArena.Campaign
{
    [Serializable]
    public sealed class CampaignDialogueLine
    {
        public bool AllySpeaks;
        public int SpeakerId, OtherId;
        public string Text;
    }

    [Serializable]
    public sealed class CampaignBattleDialogue
    {
        public int TaskId, StageId, Wave;
        public CampaignDialogueLine[] Lines;
    }

    [Serializable]
    public sealed class CampaignDialogueCatalog
    {
        public CampaignBattleDialogue[] Scenes;
        static CampaignDialogueCatalog instance;

        public static CampaignDialogueCatalog Load()
        {
            if (instance != null) return instance;
            instance = GameData.Read<CampaignDialogueCatalog>("BattleArena/CampaignDialogues");
            Array.Sort(instance.Scenes, (a,b) => a.TaskId.CompareTo(b.TaskId));
            return instance;
        }

        public CampaignBattleDialogue Next(ICollection<int> completedStages)
        {
            foreach (var scene in Scenes)
                if (!completedStages.Contains(scene.StageId)) return scene;
            return null;
        }
    }
}
