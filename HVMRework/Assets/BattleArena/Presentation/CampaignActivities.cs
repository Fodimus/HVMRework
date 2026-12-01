using System;
using BattleArena.Portals;
using UnityEngine;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        void ShowActivities()
        {
            guardianFromCity=trialFromCity=false;
            current = Screen.Activities;
            view.ShowActivities(ProfileText(),progress.Profile.teamLevel,TimePortalCatalog.Load().RequiredTeamLevel,
                BossRaids.BossRaidCatalog.Load().RequiredTeamLevel,Portrait(5033));
        }
    }
}

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        public event Action ActivitiesRequested;

        public void ShowActivities(string profile, int level, int portalLevel, int raidLevel, Texture2D raidBoss)
        {
            Open("ActivitiesMenu");
            Picture(screen,"Sea",0,0,Width,Height,Art("Interface/Sea"),true);
            Box(screen,"Shade",0,0,Width,Height,new Color32(7,24,42,161));
            TopBar("Походы",profile,true);
            Card(44,108,"TimePortal","Портал времени","Колодец опыта и Шахты",
                portalLevel,Art("Maps/Portal20001"),() => TimePortalRequested?.Invoke());
            Card(735,108,"BossRaid","Боссы","Охотница за черепами",raidLevel,raidBoss,() => BossRaidRequested?.Invoke());
            Card(44,459,"GuardianIsland","Остров стражей","Пять арен стражей",Guardians.GuardianIslandCatalog.Load().RequiredTeamLevel,Art("City/Building15"),() => GuardianIslandRequested?.Invoke());
            Card(735,459,"TrialPortal","Портал испытаний","Три острова испытаний",Trials.TrialPortalCatalog.Load().RequiredTeamLevel,Art("City/Building14"),() => TrialPortalRequested?.Invoke());

            void Card(int x,int y,string action,string title,string detail,int requiredLevel,Texture2D illustration,Action open)
            {
                var panel=Box(screen,action+"Card",x,y,660,315,Panel).rectTransform;
                Box(panel,"Edge",0,0,5,315,Brass);
                if (illustration)
                {
                    float aspect=(float)illustration.width/illustration.height;
                    float h=Mathf.Min(163,178/aspect);
                    float w=h*aspect;
                    Picture(panel,"Illustration",104-w/2,(210-h)/2,w,h,illustration);
                }
                Label(panel,"Name",title,208,30,434,64,35,Paper,TextAnchor.MiddleLeft,true);
                Label(panel,"Stages",detail,210,98,420,90,25,Muted);
                string access=level>=requiredLevel ? "Доступно" : $"Откроется на {requiredLevel}-м уровне команды";
                Label(panel,"Access",access,26,221,359,66,20,Gold);
                ActionButton(panel,action,"Открыть",410,221,223,66,open,true,true);
            }
        }
    }
}
