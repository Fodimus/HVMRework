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

    public sealed partial class CampaignView
    {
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
            Open("TeamReward");
            Picture(screen,"Hall",0,0,Width,Height,Art("Interface/SquadHall"),true);
            Box(screen,"Shade",0,0,Width,Height,new Color32(8,15,26,183));
            TopBar("Уровень команды",profile,false);
            var panel=Box(screen,"RewardPanel",295,152,850,485,Navy).rectTransform;
            Box(panel,"Edge",0,0,850,4,Brass);
            Label(panel,"NewLevel",$"Новый уровень {level}",45,39,760,76,47,Gold,TextAnchor.MiddleCenter,true);
            Label(panel,"HeroLimit",$"Максимальный уровень героев     {previousHeroCap} → {heroCap}",51,138,748,54,26,Paper);
            Label(panel,"EnergyLimit",$"Максимум энергии     {previousEnergyCap} → {energyCap}",51,202,748,54,26,Paper);
            Label(panel,"Reward",reward,51,278,748,61,25,Gold,TextAnchor.MiddleCenter,true);
            ActionButton(panel,"AcceptTeamReward","Принять",246,378,358,67,()=>TeamRewardAccepted?.Invoke(level),true,true);
        }

        public void ShowQuests(string profile, QuestCard[] quests, string notice, float scrollPosition, long crystals, bool daily = false, long utcDay = 0, DailyChestBoard board = null)
        {
            Open("Quests");
            Picture(screen,"Hall",0,0,Width,Height,Art("Interface/SquadHall"),true);
            Box(screen,"Shade",0,0,Width,Height,new Color32(12,23,32,175));
            TopBar("Задания",profile,true);
            var panel=Box(screen,"Journal",86,109,1268,664,Navy).rectTransform;
            Label(panel,"Title","Журнал заданий",23,12,315,61,33,Paper,bold:true);
            Label(panel,"CrystalBalance",$"Кристаллы: {crystals:N0}",350,12,276,61,20,Paper);
            Label(panel,"Notice",notice,637,12,605,61,20,Gold,TextAnchor.MiddleRight);
            ActionButton(panel,"PermanentQuestTab","Задания",19,78,166,42,()=>QuestTabSelected?.Invoke(false),true,!daily);
            ActionButton(panel,"DailyQuestTab","Ежедневные",196,78,203,42,()=>QuestTabSelected?.Invoke(true),true,daily);
            ActionButton(panel,"OpenCampaignTrophies","За звёзды",411,78,179,42,()=>CampaignTrophiesRequested?.Invoke());
            ActionButton(panel,"OpenIntroQuests","Вступительные",602,78,209,42,()=>IntroQuestsRequested?.Invoke());
            if(daily) Label(panel,"DailyReset","Сброс в 00:00 UTC",829,77,398,43,19,Muted,TextAnchor.MiddleRight);
            int listTop = board == null ? 137 : 260;
            var scroll=Scroll(panel,"QuestList",19,listTop,1230,640-listTop,quests.Length*121);
            scroll.verticalNormalizedPosition=scrollPosition;
            if (board != null)
                DailyChestTrack(panel,board,slot =>
                {
                    questScrollPosition=scroll.verticalNormalizedPosition;
                    DailyChestSelected?.Invoke(slot,board.Day);
                });
            for(int i=0;i<quests.Length;i++)
            {
                var quest=quests[i];
                var tile=Box(scroll.content,"Quest"+quest.Id,0,i*121,1226,112,PanelLight);
                Box(tile.rectTransform,"Edge",0,0,4,112,quest.Claimable?Gold:Teal);
                bool dungeon=daily && quest.Id==DailyQuestCatalog.DungeonBattles;
                int inset=dungeon?100:22;
                if (dungeon) Picture(tile.rectTransform,"DungeonQuestIcon",14,22,68,68,Art("Dungeon/Quest"));
                Label(tile.rectTransform,"Title",quest.Title,inset,3,792-inset,48,25,Paper,bold:true);
                Label(tile.rectTransform,"Requirement",quest.Requirement,inset,51,780-inset,52,19,Muted);
                Label(tile.rectTransform,"Reward",quest.Reward,805,3,392,49,20,Gold,TextAnchor.MiddleRight);
                if(quest.Claimable)
                    ActionButton(tile.rectTransform,"ClaimQuest"+quest.Id,"Получить",969,55,225,47,()=>
                    {
                        questScrollPosition=scroll.verticalNormalizedPosition;
                        if(daily) ClaimDailyQuestRequested?.Invoke(quest.Id,utcDay);
                        else ClaimQuestRequested?.Invoke(quest.Id);
                    },true,true);
                else if (quest.CanVisitArena)
                    ActionButton(tile.rectTransform,"GoToArenaQuest"+quest.Id,"Перейти",969,55,225,47,
                        ()=>ArenaRequested?.Invoke(),true,false);
                else if (quest.CanVisitObjective)
                    ActionButton(tile.rectTransform,"GoToDailyQuest"+quest.Id,"Перейти",969,55,225,47,()=>
                    {
                        questScrollPosition=scroll.verticalNormalizedPosition;
                        DailyObjectiveRequested?.Invoke(quest.Id);
                    });
                else if (quest.TrialIslandId!=0 && !quest.Claimed)
                    ActionButton(tile.rectTransform,"GoToTrialQuest"+quest.Id,"Перейти",969,55,225,47,()=>
                    {
                        questScrollPosition=scroll.verticalNormalizedPosition;
                        DailyTrialRequested?.Invoke(quest.TrialIslandId);
                    });
                else Label(tile.rectTransform,"Status",quest.Claimed?"Получено":quest.Locked?"Закрыто":"В процессе",
                    964,57,228,43,19,Muted,TextAnchor.MiddleRight);
            }
        }

        float questScrollPosition=1;
        public float LastQuestPosition => questScrollPosition;
    }
}
