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

        readonly CampaignCanvas core;
        internal QuestView(CampaignCanvas core) => this.core = core;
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
            UiWidgets.Picture(core.screen,"Hall",0,0,CampaignCanvas.Width,CampaignCanvas.Height,core.Art("Interface/SquadHall"),true);
            UiWidgets.Box(core.screen,"Shade",0,0,CampaignCanvas.Width,CampaignCanvas.Height,new Color32(8,15,26,183));
            core.UiWidgets.TopBar("Уровень команды",profile,false);
            var panel=UiWidgets.Box(core.screen,"RewardPanel",295,152,850,485,CampaignCanvas.Navy).rectTransform;
            UiWidgets.Box(panel,"Edge",0,0,850,4,CampaignCanvas.Brass);
            core.UiWidgets.Label(panel,"NewLevel",$"Новый уровень {level}",45,39,760,76,47,CampaignCanvas.Gold,TextAnchor.MiddleCenter,true);
            core.UiWidgets.Label(panel,"HeroLimit",$"Максимальный уровень героев     {previousHeroCap} → {heroCap}",51,138,748,54,26,CampaignCanvas.Paper);
            core.UiWidgets.Label(panel,"EnergyLimit",$"Максимум энергии     {previousEnergyCap} → {energyCap}",51,202,748,54,26,CampaignCanvas.Paper);
            core.UiWidgets.Label(panel,"Reward",reward,51,278,748,61,25,CampaignCanvas.Gold,TextAnchor.MiddleCenter,true);
            core.UiWidgets.ActionButton(panel,"AcceptTeamReward","Принять",246,378,358,67,()=>TeamRewardAccepted?.Invoke(level),true,true);
        }

        public void ShowQuests(string profile, QuestCard[] quests, string notice, float scrollPosition, long crystals, bool daily = false, long utcDay = 0, DailyChestBoard board = null)
        {
            core.Open("Quests");
            UiWidgets.Picture(core.screen,"Hall",0,0,CampaignCanvas.Width,CampaignCanvas.Height,core.Art("Interface/SquadHall"),true);
            UiWidgets.Box(core.screen,"Shade",0,0,CampaignCanvas.Width,CampaignCanvas.Height,new Color32(12,23,32,175));
            core.UiWidgets.TopBar("Задания",profile,true);
            var panel=UiWidgets.Box(core.screen,"Journal",86,109,1268,664,CampaignCanvas.Navy).rectTransform;
            core.UiWidgets.Label(panel,"Title","Журнал заданий",23,12,315,61,33,CampaignCanvas.Paper,bold:true);
            core.UiWidgets.Label(panel,"CrystalBalance",$"Кристаллы: {crystals:N0}",350,12,276,61,20,CampaignCanvas.Paper);
            core.UiWidgets.Label(panel,"Notice",notice,637,12,605,61,20,CampaignCanvas.Gold,TextAnchor.MiddleRight);
            core.UiWidgets.ActionButton(panel,"PermanentQuestTab","Задания",19,78,166,42,()=>QuestTabSelected?.Invoke(false),true,!daily);
            core.UiWidgets.ActionButton(panel,"DailyQuestTab","Ежедневные",196,78,203,42,()=>QuestTabSelected?.Invoke(true),true,daily);
            core.UiWidgets.ActionButton(panel,"OpenCampaignTrophies","За звёзды",411,78,179,42,()=>core.CampaignTrophyRoadView.CampaignTrophiesRequested?.Invoke());
            core.UiWidgets.ActionButton(panel,"OpenIntroQuests","Вступительные",602,78,209,42,()=>core.IntroQuestsView.IntroQuestsRequested?.Invoke());
            if(daily) core.UiWidgets.Label(panel,"DailyReset","Сброс в 00:00 UTC",829,77,398,43,19,CampaignCanvas.Muted,TextAnchor.MiddleRight);
            int listTop = board == null ? 137 : 260;
            var scroll=core.UiWidgets.Scroll(panel,"QuestList",19,listTop,1230,640-listTop,quests.Length*121);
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
                var tile=UiWidgets.Box(scroll.content,"Quest"+quest.Id,0,i*121,1226,112,CampaignCanvas.PanelLight);
                UiWidgets.Box(tile.rectTransform,"Edge",0,0,4,112,quest.Claimable?CampaignCanvas.Gold:CampaignCanvas.Teal);
                bool dungeon=daily && quest.Id==DailyQuestCatalog.DungeonBattles;
                int inset=dungeon?100:22;
                if (dungeon) UiWidgets.Picture(tile.rectTransform,"DungeonQuestIcon",14,22,68,68,core.Art("Dungeon/Quest"));
                core.UiWidgets.Label(tile.rectTransform,"Title",quest.Title,inset,3,792-inset,48,25,CampaignCanvas.Paper,bold:true);
                core.UiWidgets.Label(tile.rectTransform,"Requirement",quest.Requirement,inset,51,780-inset,52,19,CampaignCanvas.Muted);
                core.UiWidgets.Label(tile.rectTransform,"Reward",quest.Reward,805,3,392,49,20,CampaignCanvas.Gold,TextAnchor.MiddleRight);
                if(quest.Claimable)
                    core.UiWidgets.ActionButton(tile.rectTransform,"ClaimQuest"+quest.Id,"Получить",969,55,225,47,()=>
                    {
                        questScrollPosition=scroll.verticalNormalizedPosition;
                        if(daily) ClaimDailyQuestRequested?.Invoke(quest.Id,utcDay);
                        else ClaimQuestRequested?.Invoke(quest.Id);
                    },true,true);
                else if (quest.CanVisitArena)
                    core.UiWidgets.ActionButton(tile.rectTransform,"GoToArenaQuest"+quest.Id,"Перейти",969,55,225,47,
                        ()=>core.ArenaView.ArenaRequested?.Invoke(),true,false);
                else if (quest.CanVisitObjective)
                    core.UiWidgets.ActionButton(tile.rectTransform,"GoToDailyQuest"+quest.Id,"Перейти",969,55,225,47,()=>
                    {
                        questScrollPosition=scroll.verticalNormalizedPosition;
                        DailyObjectiveRequested?.Invoke(quest.Id);
                    });
                else if (quest.TrialIslandId!=0 && !quest.Claimed)
                    core.UiWidgets.ActionButton(tile.rectTransform,"GoToTrialQuest"+quest.Id,"Перейти",969,55,225,47,()=>
                    {
                        questScrollPosition=scroll.verticalNormalizedPosition;
                        DailyTrialRequested?.Invoke(quest.TrialIslandId);
                    });
                else core.UiWidgets.Label(tile.rectTransform,"Status",quest.Claimed?"Получено":quest.Locked?"Закрыто":"В процессе",
                    964,57,228,43,19,CampaignCanvas.Muted,TextAnchor.MiddleRight);
            }
        }

        internal float questScrollPosition=1;
        public float LastQuestPosition => questScrollPosition;
    }
}
