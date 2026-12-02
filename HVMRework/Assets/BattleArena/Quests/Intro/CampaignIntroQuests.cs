using System;
using System.Linq;
using BattleArena.Presentation;
using BattleArena.Quests;

namespace BattleArena
{
    internal sealed class CampaignIntroQuests
    {

        readonly CampaignScene core;
        internal CampaignIntroQuests(CampaignScene core) => this.core = core;
        internal int introGroup=1;
        internal bool returnToIntroAfterReward;
        internal string introNotice="";

        internal void BindIntroQuests()
        {
            core.view.IntroQuestsView.IntroQuestsRequested+=()=>
            {
                if(core.current==CampaignScreen.Quests) ShowIntroQuests(core.progress.Profile.IntroQuestProgressComponent.OpenIntroGroup());
            };
            core.view.IntroQuestsView.IntroDungeonRequested+=()=>{if(core.current==CampaignScreen.IntroQuests) core.CampaignQuestsScreen.OpenQuestDungeon(CampaignScreen.IntroQuests);};
            core.view.IntroQuestsView.IntroGroupRequested+=g=>{if(core.current==CampaignScreen.IntroQuests) ShowIntroQuests(g);};
            core.view.IntroQuestsView.ClaimIntroRequested+=id=>
            {
                if(core.current!=CampaignScreen.IntroQuests) return;
                try
                {
                    int previous=core.progress.Profile.teamLevel;
                    bool paid=core.progress.IntroQuestProgress.ClaimIntroQuest(id);
                    introNotice=paid ? "Получено · "+IntroQuestCatalog.Load().Get(id).RewardText : "Награда уже получена";
                    if(paid && core.progress.Profile.teamLevel>previous && core.progress.TeamLevelRewards.GetPendingTeamReward() is { } reward)
                    {
                        returnToIntroAfterReward=true;
                        core.CampaignQuestsScreen.ShowTeamReward(reward);
                        return;
                    }
                    ShowIntroQuests(introGroup,introNotice);
                }
                catch(InvalidOperationException e) { ShowIntroQuests(introGroup,e.Message); }
                catch(Exception e) { core.CampaignFlow.ShowError(e); }
            };
        }

        internal void ShowIntroQuests(int group,string notice="")
        {
            core.current=CampaignScreen.IntroQuests;
            introGroup=Math.Max(1,Math.Min(5,group));
            var p=core.progress.Profile;
            int open=p.IntroQuestProgressComponent.OpenIntroGroup();
            var rows=IntroQuestCatalog.Load().All.Where(q=>q.Group==introGroup).Select(q=>new IntroQuestCard
            {
                Quest=q, Progress=p.IntroQuestProgressComponent.IntroTaskProgress(q),
                CanVisitDungeon=q.Id==9 && p.teamLevel>=Dungeon.DungeonCatalog.Load().RequiredTeamLevel && !Progression.CampaignProgress.Pending(p),
                Claimed=p.introQuests.claimed?.Contains(q.Id)==true
            }).ToArray();
            core.view.IntroQuestsView.ShowIntroQuests(core.CampaignFlow.ProfileText(),introGroup,open,p.introQuests.points,rows,notice);
        }
    }
}
