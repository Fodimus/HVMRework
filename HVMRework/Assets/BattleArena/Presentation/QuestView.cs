using System;
using BattleArena.Progression;
using BattleArena.Quests;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed class QuestCard
    {
        public int Id, TrialIslandId;
        public string Title, Requirement, Reward;
        public bool Claimable, Claimed, CanVisitArena, CanVisitObjective, Locked;
    }

    internal sealed class QuestView
    {

        readonly CampaignView core;
        internal QuestView(CampaignView core) => this.core = core;
        public event Action<int> ClaimQuestRequested;
        public event Action<int,long> ClaimDailyQuestRequested;
        public event Action<int,long> DailyChestSelected;
        public event Action<int> DailyTrialRequested;
        public event Action<int> DailyObjectiveRequested;
        public event Action<bool> QuestTabSelected;
        public event Action<int> TeamRewardAccepted;

        public void ShowTeamReward(string profile, int level, int previousHeroCap, int heroCap,
            int previousEnergyCap, int energyCap, string reward)
        {
            core.Open("TeamReward");
            CampaignView.Picture(core.screen,"Hall",0,0,CampaignView.Width,CampaignView.Height,core.Art("Interface/SquadHall"),true);
            CampaignView.Box(core.screen,"Shade",0,0,CampaignView.Width,CampaignView.Height,new Color32(8,15,26,183));
            core.TopBar("Уровень команды",profile,false);
            var panel=CampaignView.Box(core.screen,"RewardPanel",295,152,850,485,CampaignView.Navy).rectTransform;
            CampaignView.Box(panel,"Edge",0,0,850,4,CampaignView.Brass);
            core.Label(panel,"NewLevel",$"Новый уровень {level}",45,39,760,76,47,CampaignView.Gold,TextAnchor.MiddleCenter,true);
            core.Label(panel,"HeroLimit",$"Максимальный уровень героев     {previousHeroCap} → {heroCap}",51,138,748,54,26,CampaignView.Paper);
            core.Label(panel,"EnergyLimit",$"Максимум энергии     {previousEnergyCap} → {energyCap}",51,202,748,54,26,CampaignView.Paper);
            core.Label(panel,"Reward",reward,51,278,748,61,25,CampaignView.Gold,TextAnchor.MiddleCenter,true);
            core.ActionButton(panel,"AcceptTeamReward","Принять",246,378,358,67,()=>TeamRewardAccepted?.Invoke(level),true,true);
        }

        public void ShowQuests(string profile, QuestCard[] quests, string notice, float scrollPosition, long crystals, bool daily = false, long utcDay = 0, DailyChestBoard board = null)
        {
            core.Open("Quests");
            CampaignView.Picture(core.screen,"Hall",0,0,CampaignView.Width,CampaignView.Height,core.Art("Interface/SquadHall"),true);
            CampaignView.Box(core.screen,"Shade",0,0,CampaignView.Width,CampaignView.Height,new Color32(12,23,32,175));
            core.TopBar("Задания",profile,true);
            var panel=CampaignView.Box(core.screen,"Journal",86,109,1268,664,CampaignView.Navy).rectTransform;
            core.Label(panel,"Title","Журнал заданий",23,12,315,61,33,CampaignView.Paper,bold:true);
            core.Label(panel,"CrystalBalance",$"Кристаллы: {crystals:N0}",350,12,276,61,20,CampaignView.Paper);
            core.Label(panel,"Notice",notice,637,12,605,61,20,CampaignView.Gold,TextAnchor.MiddleRight);
            core.ActionButton(panel,"PermanentQuestTab","Задания",19,78,166,42,()=>QuestTabSelected?.Invoke(false),true,!daily);
            core.ActionButton(panel,"DailyQuestTab","Ежедневные",196,78,203,42,()=>QuestTabSelected?.Invoke(true),true,daily);
            core.ActionButton(panel,"OpenCampaignTrophies","За звёзды",411,78,179,42,()=>core.CampaignTrophyRoadView.CampaignTrophiesRequested?.Invoke());
            core.ActionButton(panel,"OpenIntroQuests","Вступительные",602,78,209,42,()=>core.IntroQuestsView.IntroQuestsRequested?.Invoke());
            if(daily) core.Label(panel,"DailyReset","Сброс в 00:00 UTC",829,77,398,43,19,CampaignView.Muted,TextAnchor.MiddleRight);
            int listTop = board == null ? 137 : 260;
            var scroll=core.Scroll(panel,"QuestList",19,listTop,1230,640-listTop,quests.Length*121);
            scroll.verticalNormalizedPosition=scrollPosition;
            if (board != null)
                core.DailyChestView.DailyChestTrack(panel,board,slot =>
                {
                    questScrollPosition=scroll.verticalNormalizedPosition;
                    DailyChestSelected?.Invoke(slot,board.Day);
                });
            for(int i=0;i<quests.Length;i++)
            {
                var quest=quests[i];
                var tile=CampaignView.Box(scroll.content,"Quest"+quest.Id,0,i*121,1226,112,CampaignView.PanelLight);
                CampaignView.Box(tile.rectTransform,"Edge",0,0,4,112,quest.Claimable?CampaignView.Gold:CampaignView.Teal);
                bool dungeon=daily && quest.Id==DailyQuestCatalog.DungeonBattles;
                int inset=dungeon?100:22;
                if (dungeon) CampaignView.Picture(tile.rectTransform,"DungeonQuestIcon",14,22,68,68,core.Art("Dungeon/Quest"));
                core.Label(tile.rectTransform,"Title",quest.Title,inset,3,792-inset,48,25,CampaignView.Paper,bold:true);
                core.Label(tile.rectTransform,"Requirement",quest.Requirement,inset,51,780-inset,52,19,CampaignView.Muted);
                core.Label(tile.rectTransform,"Reward",quest.Reward,805,3,392,49,20,CampaignView.Gold,TextAnchor.MiddleRight);
                if(quest.Claimable)
                    core.ActionButton(tile.rectTransform,"ClaimQuest"+quest.Id,"Получить",969,55,225,47,()=>
                    {
                        questScrollPosition=scroll.verticalNormalizedPosition;
                        if(daily) ClaimDailyQuestRequested?.Invoke(quest.Id,utcDay);
                        else ClaimQuestRequested?.Invoke(quest.Id);
                    },true,true);
                else if (quest.CanVisitArena)
                    core.ActionButton(tile.rectTransform,"GoToArenaQuest"+quest.Id,"Перейти",969,55,225,47,
                        ()=>core.ArenaView.ArenaRequested?.Invoke(),true,false);
                else if (quest.CanVisitObjective)
                    core.ActionButton(tile.rectTransform,"GoToDailyQuest"+quest.Id,"Перейти",969,55,225,47,()=>
                    {
                        questScrollPosition=scroll.verticalNormalizedPosition;
                        DailyObjectiveRequested?.Invoke(quest.Id);
                    });
                else if (quest.TrialIslandId!=0 && !quest.Claimed)
                    core.ActionButton(tile.rectTransform,"GoToTrialQuest"+quest.Id,"Перейти",969,55,225,47,()=>
                    {
                        questScrollPosition=scroll.verticalNormalizedPosition;
                        DailyTrialRequested?.Invoke(quest.TrialIslandId);
                    });
                else core.Label(tile.rectTransform,"Status",quest.Claimed?"Получено":quest.Locked?"Закрыто":"В процессе",
                    964,57,228,43,19,CampaignView.Muted,TextAnchor.MiddleRight);
            }
        }

        internal float questScrollPosition=1;
        public float LastQuestPosition => questScrollPosition;
    }
}
