using System;
using System.Linq;
using BattleArena.Presentation;
using BattleArena.Quests;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        int introGroup=1;
        bool returnToIntroAfterReward;
        string introNotice="";

        void BindIntroQuests()
        {
            view.IntroQuestsView.IntroQuestsRequested+=()=>
            {
                if(current==Screen.Quests) ShowIntroQuests(progress.Profile.OpenIntroGroup());
            };
            view.IntroQuestsView.IntroDungeonRequested+=()=>{if(current==Screen.IntroQuests) OpenQuestDungeon(Screen.IntroQuests);};
            view.IntroQuestsView.IntroGroupRequested+=g=>{if(current==Screen.IntroQuests) ShowIntroQuests(g);};
            view.IntroQuestsView.ClaimIntroRequested+=id=>
            {
                if(current!=Screen.IntroQuests) return;
                try
                {
                    int previous=progress.Profile.teamLevel;
                    bool paid=progress.ClaimIntroQuest(id);
                    introNotice=paid ? "Получено · "+IntroQuestCatalog.Load().Get(id).RewardText : "Награда уже получена";
                    if(paid && progress.Profile.teamLevel>previous && progress.GetPendingTeamReward() is { } reward)
                    {
                        returnToIntroAfterReward=true;
                        ShowTeamReward(reward);
                        return;
                    }
                    ShowIntroQuests(introGroup,introNotice);
                }
                catch(InvalidOperationException e) { ShowIntroQuests(introGroup,e.Message); }
                catch(Exception e) { ShowError(e); }
            };
        }

        void ShowIntroQuests(int group,string notice="")
        {
            current=Screen.IntroQuests;
            introGroup=Math.Max(1,Math.Min(5,group));
            var p=progress.Profile;
            int open=p.OpenIntroGroup();
            var rows=IntroQuestCatalog.Load().All.Where(q=>q.Group==introGroup).Select(q=>new IntroQuestCard
            {
                Quest=q, Progress=p.IntroTaskProgress(q),
                CanVisitDungeon=q.Id==9 && p.teamLevel>=Dungeon.DungeonCatalog.Load().RequiredTeamLevel && !Progression.CampaignProgress.Pending(p),
                Claimed=p.introQuests.claimed?.Contains(q.Id)==true
            }).ToArray();
            view.IntroQuestsView.ShowIntroQuests(ProfileText(),introGroup,open,p.introQuests.points,rows,notice);
        }
    }
}
