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
    internal sealed class CampaignAutoBattleComponent
    {

        readonly CampaignGame core;
        internal CampaignAutoBattleComponent(CampaignGame core) => this.core = core;
        internal int raidRewardReturnStage;

        internal void RunAutoBattle(int stageId, long expectedSequence)
        {
            if ((core.current != CampaignGameScreen.Squad && core.current != CampaignGameScreen.CampaignRaidReceipt) || core.CampaignFirstEpisode.episodeTeamVisible || core.stage?.Id != stageId) return;
            try
            {
                var receipt = core.progress.StageAutoBattle.SettleStageRaid(stageId,expectedSequence);
                var next = core.progress.StageAutoBattle.GetStageAutoBattle(stageId);
                var player = core.progress.Profile;
                core.campaign.TryGetTeamLevel(player.teamLevel,out var level);
                core.CampaignFirstEpisode.ShowEpisodeCard();
                core.current = CampaignGameScreen.CampaignRaidReceipt;
                core.view.CampaignRaidView.ShowRaidReceipt(player.energy+"/"+level.MaxEnergy,next.Cost,receipt.Outcome.Gold,receipt.Outcome.TeamExperience,
                    RaidTrophies(receipt.Trophies),RaidTrophies(receipt.ExperiencePotions),next.CanRun,
                    () => RunAutoBattle(stageId,next.Sequence),CollectRaidReceipt);
            }
            catch (Exception error) { core.ShowError(error); }
        }

        internal EpisodeTrophy[] RaidTrophies(ItemQuantity[] rows) => rows.Select(row => core.CampaignFirstEpisode.EpisodeItem(row.id,row.count)).ToArray();

        internal void CollectRaidReceipt()
        {
            if (core.current != CampaignGameScreen.CampaignRaidReceipt) return;
            core.view.CampaignRaidView.CloseRaidReceipt();
            core.current = CampaignGameScreen.Squad;
            if (core.progress.TeamLevelRewards.GetPendingTeamReward() is { } reward)
            {
                raidRewardReturnStage = core.stage.Id;
                core.CampaignQuestsScreen.ShowTeamReward(reward);
            }
        }

        internal bool ReturnFromRaidLevelReward()
        {
            if (raidRewardReturnStage == 0) return false;
            if (core.progress.TeamLevelRewards.GetPendingTeamReward() is { } pending) core.CampaignQuestsScreen.ShowTeamReward(pending);
            else
            {
                int id = raidRewardReturnStage;
                raidRewardReturnStage = 0;
                core.DrawChapterMap();
                core.ShowSquad(id);
            }
            return true;
        }
    }
}
