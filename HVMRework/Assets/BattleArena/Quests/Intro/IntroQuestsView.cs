using System;
using BattleArena.Quests;
using UnityEngine;
namespace BattleArena.Presentation
{

    internal sealed class IntroQuestsView
    {

        readonly CampaignCanvas core;
        internal IntroQuestsView(CampaignCanvas core) => this.core = core;
        public  Action IntroQuestsRequested, IntroDungeonRequested;
        public event Action<int> IntroGroupRequested, ClaimIntroRequested;

        public void ShowIntroQuests(string profile,int group,int unlocked,int points,IntroQuestCard[] cards,string notice)
        {
            core.Open("IntroQuests");
            UiWidgets.Picture(core.screen,"Hall",0,0,CampaignCanvas.Width,CampaignCanvas.Height,core.Art("Interface/SquadHall"),true);
            UiWidgets.Box(core.screen,"Shade",0,0,CampaignCanvas.Width,CampaignCanvas.Height,new Color32(12,23,32,178));
            core.UiWidgets.TopBar("Вступительные задачи",profile,true);
            var panel=UiWidgets.Box(core.screen,"IntroJournal",86,102,1268,669,CampaignCanvas.Navy).rectTransform;
            core.UiWidgets.Label(panel,"IntroPoints",$"Очки задач   {points:N0}",27,9,426,56,30,CampaignCanvas.Gold,bold:true);
            core.UiWidgets.Label(panel,"IntroNotice",notice,450,9,790,57,21,CampaignCanvas.Paper,TextAnchor.MiddleRight);
            for(int i=1;i<=5;i++)
            {
                int index=i;
                core.UiWidgets.ActionButton(panel,"IntroGroup"+i,"Этап "+i,27+(i-1)*249,76,221,48,()=>IntroGroupRequested?.Invoke(index),true,i==group);
            }
            string hint=group>unlocked ? $"Получите одну награду этапа {group-1}, чтобы открыть эту группу." :
                "Первая полученная награда этапа открывает следующий. Доступные задачи остаются в журнале.";
            core.UiWidgets.Label(panel,"IntroRule",hint,30,130,1197,42,19,CampaignCanvas.Muted);
            for(int i=0;i<cards.Length;i++)
            {
                var card=cards[i]; var q=card.Quest;
                var line=UiWidgets.Box(panel,"IntroTask"+q.Id,24,185+92*i,1220,83,CampaignCanvas.PanelLight).rectTransform;
                UiWidgets.Box(line,"Edge",0,0,4,83,card.Claimed?CampaignCanvas.Teal:CampaignCanvas.Brass);
                int inset=q.Id==9?85:20;
                if (q.Id==9) UiWidgets.Picture(line,"DungeonQuestIcon",12,11,62,62,core.Art("Dungeon/Quest"));
                core.UiWidgets.Label(line,"Objective",q.Label,inset,1,695-inset,42,23,CampaignCanvas.Paper,bold:true);
                core.UiWidgets.Label(line,"Reward",q.RewardText,inset,41,709-inset,34,18,CampaignCanvas.Gold);
                core.UiWidgets.Label(line,"Progress",q.Supported&&group<=unlocked?$"{card.Progress:N0} / {q.Target:N0}":$"Цель: {q.Target:N0}",706,9,193,61,20,CampaignCanvas.Muted,TextAnchor.MiddleCenter);
                if(card.Claimed) core.UiWidgets.Label(line,"IntroClaimed"+q.Id,"Получено",930,11,255,56,21,CampaignCanvas.Teal,TextAnchor.MiddleCenter,true);
                else if(group<=unlocked && q.Supported && card.Progress>=q.Target)
                    core.UiWidgets.ActionButton(line,"ClaimIntroQuest"+q.Id,"Получить",948,12,233,56,()=>ClaimIntroRequested?.Invoke(q.Id),true,true);
                else if(group<=unlocked && card.CanVisitDungeon)
                    core.UiWidgets.ActionButton(line,"IntroVisit9","Перейти",948,12,233,56,()=>IntroDungeonRequested?.Invoke());
                else core.UiWidgets.Label(line,"Status",group>unlocked?"Этап закрыт":q.Supported?"В процессе":"Действие недоступно",903,11,293,56,19,CampaignCanvas.Muted,TextAnchor.MiddleCenter);
            }
        }
    }
}
