using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Progression;
using BattleArena.Items;
using BattleArena.Tables;
namespace BattleArena.Quests
{
    [Serializable]
    public sealed class CampaignQuestReward
    {
        public int ItemId, Amount, Type;
        public string Name;
        // The original campaign-only resource contains exclusively item rewards and omits Type.
        public bool IsItem => Type == 0 || Type == 1;
    }

    [Serializable]
    public sealed class CampaignQuestDefinition
    {
        public int Id, LineId, StageId, RequiredTeamLevel, RequiredStageId;
        public int Target, HeroRank;
        public string Objective;
        public string StageName, RequiredStageName, Title, Description;
        public CampaignQuestReward[] Rewards;
    }

    public sealed class CampaignQuestView
    {
        public CampaignQuestDefinition Definition { get; }
        public int Id => Definition.Id;
        public int LineId => Definition.LineId;
        public int StageId => Definition.StageId;
        public string Title => Definition.Title;
        public string Description => Definition.Description;
        public CampaignQuestReward[] Rewards => Definition.Rewards;
        public bool Claimed { get; }
        public bool Claimable { get; }
        public int Progress { get; }
        public int Target => Definition.Target > 0 ? Definition.Target : 1;
        public string RequirementText { get; }
        public string RewardText => string.Join(", ", Rewards.Select(reward =>
            !reward.IsItem ? $"{reward.Name} +{reward.Amount}"
            : ItemCatalog.Load().TryGetItem(reward.ItemId,out var item) && item.Category==4
                ? $"Кванты «{item.Name}» ×{reward.Amount}" : $"{reward.Name} ×{reward.Amount}"));

        internal CampaignQuestView(CampaignQuestDefinition definition, bool claimed, bool claimable, string requirement, int progress)
        {
            Definition = definition;
            Claimed = claimed;
            Claimable = claimable;
            RequirementText = requirement;
            Progress = progress;
        }
    }
}
