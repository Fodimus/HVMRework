using System;
using BattleArena.Portals;
using UnityEngine;

namespace BattleArena
{
    internal sealed class CampaignActivitiesComponent
    {

        readonly CampaignScene core;
        internal CampaignActivitiesComponent(CampaignScene core) => this.core = core;
        internal void ShowActivities()
        {
            core.CampaignNavigation.guardianFromCity=core.CampaignNavigation.trialFromCity=false;
            core.current = CampaignScreen.Activities;
            core.view.CampaignActivities.ShowActivities(core.CampaignFlow.ProfileText(),core.progress.Profile.teamLevel,TimePortalCatalog.Load().RequiredTeamLevel,
                BossRaids.BossRaidCatalog.Load().RequiredTeamLevel,core.HeroCards.Portrait(5033));
        }
    }
}

namespace BattleArena.Presentation
{
    internal sealed class CampaignActivities
    {

        readonly CampaignCanvas core;
        internal CampaignActivities(CampaignCanvas core) => this.core = core;
        public  Action ActivitiesRequested;

        public void ShowActivities(string profile, int level, int portalLevel, int raidLevel, Texture2D raidBoss)
        {
            core.Open("ActivitiesMenu");
            UiWidgets.Picture(core.screen,"Sea",0,0,CampaignCanvas.Width,CampaignCanvas.Height,core.Art("Interface/Sea"),true);
            UiWidgets.Box(core.screen,"Shade",0,0,CampaignCanvas.Width,CampaignCanvas.Height,new Color32(7,24,42,161));
            core.UiWidgets.TopBar("Походы",profile,true);
            Card(44,108,"TimePortal","Портал времени","Колодец опыта и Шахты",
                portalLevel,core.Art("Maps/Portal20001"),() => core.TimePortalView.TimePortalRequested?.Invoke());
            Card(735,108,"BossRaid","Боссы","Охотница за черепами",raidLevel,raidBoss,() => core.BossRaidView.BossRaidRequested?.Invoke());
            Card(44,459,"GuardianIsland","Остров стражей","Пять арен стражей",Guardians.GuardianIslandCatalog.Load().RequiredTeamLevel,core.Art("City/Building15"),() => core.GuardianIslandView.GuardianIslandRequested?.Invoke());
            Card(735,459,"TrialPortal","Портал испытаний","Три острова испытаний",Trials.TrialPortalCatalog.Load().RequiredTeamLevel,core.Art("City/Building14"),() => core.TrialPortalView.TrialPortalRequested?.Invoke());

            void Card(int x,int y,string action,string title,string detail,int requiredLevel,Texture2D illustration,Action open)
            {
                var panel=UiWidgets.Box(core.screen,action+"Card",x,y,660,315,CampaignCanvas.Panel).rectTransform;
                UiWidgets.Box(panel,"Edge",0,0,5,315,CampaignCanvas.Brass);
                if (illustration)
                {
                    float aspect=(float)illustration.width/illustration.height;
                    float h=Mathf.Min(163,178/aspect);
                    float w=h*aspect;
                    UiWidgets.Picture(panel,"Illustration",104-w/2,(210-h)/2,w,h,illustration);
                }
                core.UiWidgets.Label(panel,"Name",title,208,30,434,64,35,CampaignCanvas.Paper,TextAnchor.MiddleLeft,true);
                core.UiWidgets.Label(panel,"Stages",detail,210,98,420,90,25,CampaignCanvas.Muted);
                string access=level>=requiredLevel ? "Доступно" : $"Откроется на {requiredLevel}-м уровне команды";
                core.UiWidgets.Label(panel,"Access",access,26,221,359,66,20,CampaignCanvas.Gold);
                core.UiWidgets.ActionButton(panel,action,"Открыть",410,221,223,66,open,true,true);
            }
        }
    }
}
