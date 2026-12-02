using System;
using System.Linq;
using BattleArena.Presentation;
using BattleArena.Progression;

namespace BattleArena.Presentation
{
    internal sealed class CampaignAutoBattle
    {

        readonly CampaignView core;
        internal CampaignAutoBattle(CampaignView core) => this.core = core;
        public  Action<int,long> StageAutoBattleRequested;
    }
}

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        int raidRewardReturnStage;

        void RunAutoBattle(int stageId, long expectedSequence)
        {
            if ((current != Screen.Squad && current != Screen.CampaignRaidReceipt) || episodeTeamVisible || stage?.Id != stageId) return;
            try
            {
                var receipt = progress.SettleStageRaid(stageId,expectedSequence);
                var next = progress.GetStageAutoBattle(stageId);
                var player = progress.Profile;
                campaign.TryGetTeamLevel(player.teamLevel,out var level);
                ShowEpisodeCard();
                current = Screen.CampaignRaidReceipt;
                view.CampaignRaidView.ShowRaidReceipt(player.energy+"/"+level.MaxEnergy,next.Cost,receipt.Outcome.Gold,receipt.Outcome.TeamExperience,
                    RaidTrophies(receipt.Trophies),RaidTrophies(receipt.ExperiencePotions),next.CanRun,
                    () => RunAutoBattle(stageId,next.Sequence),CollectRaidReceipt);
            }
            catch (Exception error) { ShowError(error); }
        }

        EpisodeTrophy[] RaidTrophies(ItemQuantity[] rows) => rows.Select(row => EpisodeItem(row.id,row.count)).ToArray();

        void CollectRaidReceipt()
        {
            if (current != Screen.CampaignRaidReceipt) return;
            view.CampaignRaidView.CloseRaidReceipt();
            current = Screen.Squad;
            if (progress.GetPendingTeamReward() is { } reward)
            {
                raidRewardReturnStage = stage.Id;
                ShowTeamReward(reward);
            }
        }

        bool ReturnFromRaidLevelReward()
        {
            if (raidRewardReturnStage == 0) return false;
            if (progress.GetPendingTeamReward() is { } pending) ShowTeamReward(pending);
            else
            {
                int id = raidRewardReturnStage;
                raidRewardReturnStage = 0;
                DrawChapterMap();
                ShowSquad(id);
            }
            return true;
        }
    }
}
