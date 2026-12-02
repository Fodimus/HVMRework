using System;
using BattleArena.Portals;
using UnityEngine;

namespace BattleArena
{
    internal sealed class CampaignActivitiesComponent
    {

        readonly CampaignGame core;
        internal CampaignActivitiesComponent(CampaignGame core) => this.core = core;
        internal void ShowActivities()
        {
            core.CampaignNavigation.guardianFromCity=core.CampaignNavigation.trialFromCity=false;
            core.current = CampaignGameScreen.Activities;
            core.view.CampaignActivities.ShowActivities(core.ProfileText(),core.progress.Profile.teamLevel,TimePortalCatalog.Load().RequiredTeamLevel,
                BossRaids.BossRaidCatalog.Load().RequiredTeamLevel,core.Portrait(5033));
        }
    }
}

namespace BattleArena.Presentation
{
    internal sealed class CampaignActivities
    {

        readonly CampaignView core;
        internal CampaignActivities(CampaignView core) => this.core = core;
        public  Action ActivitiesRequested;

        public void ShowActivities(string profile, int level, int portalLevel, int raidLevel, Texture2D raidBoss)
        {
            core.Open("ActivitiesMenu");
            CampaignView.Picture(core.screen,"Sea",0,0,CampaignView.Width,CampaignView.Height,core.Art("Interface/Sea"),true);
            CampaignView.Box(core.screen,"Shade",0,0,CampaignView.Width,CampaignView.Height,new Color32(7,24,42,161));
            core.TopBar("Походы",profile,true);
            Card(44,108,"TimePortal","Портал времени","Колодец опыта и Шахты",
                portalLevel,core.Art("Maps/Portal20001"),() => core.TimePortalView.TimePortalRequested?.Invoke());
            Card(735,108,"BossRaid","Боссы","Охотница за черепами",raidLevel,raidBoss,() => core.BossRaidView.BossRaidRequested?.Invoke());
            Card(44,459,"GuardianIsland","Остров стражей","Пять арен стражей",Guardians.GuardianIslandCatalog.Load().RequiredTeamLevel,core.Art("City/Building15"),() => core.GuardianIslandView.GuardianIslandRequested?.Invoke());
            Card(735,459,"TrialPortal","Портал испытаний","Три острова испытаний",Trials.TrialPortalCatalog.Load().RequiredTeamLevel,core.Art("City/Building14"),() => core.TrialPortalView.TrialPortalRequested?.Invoke());

            void Card(int x,int y,string action,string title,string detail,int requiredLevel,Texture2D illustration,Action open)
            {
                var panel=CampaignView.Box(core.screen,action+"Card",x,y,660,315,CampaignView.Panel).rectTransform;
                CampaignView.Box(panel,"Edge",0,0,5,315,CampaignView.Brass);
                if (illustration)
                {
                    float aspect=(float)illustration.width/illustration.height;
                    float h=Mathf.Min(163,178/aspect);
                    float w=h*aspect;
                    CampaignView.Picture(panel,"Illustration",104-w/2,(210-h)/2,w,h,illustration);
                }
                core.Label(panel,"Name",title,208,30,434,64,35,CampaignView.Paper,TextAnchor.MiddleLeft,true);
                core.Label(panel,"Stages",detail,210,98,420,90,25,CampaignView.Muted);
                string access=level>=requiredLevel ? "Доступно" : $"Откроется на {requiredLevel}-м уровне команды";
                core.Label(panel,"Access",access,26,221,359,66,20,CampaignView.Gold);
                core.ActionButton(panel,action,"Открыть",410,221,223,66,open,true,true);
            }
        }
    }
}
