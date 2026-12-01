using System;
using BattleArena.Quests;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed class IntroQuestCard
    {
        public IntroQuest Quest;
        public int Progress;
        public bool Claimed, CanVisitDungeon;
    }

    public sealed partial class CampaignView
    {
        public event Action IntroQuestsRequested, IntroDungeonRequested;
        public event Action<int> IntroGroupRequested, ClaimIntroRequested;

        public void ShowIntroQuests(string profile,int group,int unlocked,int points,IntroQuestCard[] cards,string notice)
        {
            Open("IntroQuests");
            Picture(screen,"Hall",0,0,Width,Height,Art("Interface/SquadHall"),true);
            Box(screen,"Shade",0,0,Width,Height,new Color32(12,23,32,178));
            TopBar("Вступительные задачи",profile,true);
            var panel=Box(screen,"IntroJournal",86,102,1268,669,Navy).rectTransform;
            Label(panel,"IntroPoints",$"Очки задач   {points:N0}",27,9,426,56,30,Gold,bold:true);
            Label(panel,"IntroNotice",notice,450,9,790,57,21,Paper,TextAnchor.MiddleRight);
            for(int i=1;i<=5;i++)
            {
                int index=i;
                ActionButton(panel,"IntroGroup"+i,"Этап "+i,27+(i-1)*249,76,221,48,()=>IntroGroupRequested?.Invoke(index),true,i==group);
            }
            string hint=group>unlocked ? $"Получите одну награду этапа {group-1}, чтобы открыть эту группу." :
                "Первая полученная награда этапа открывает следующий. Доступные задачи остаются в журнале.";
            Label(panel,"IntroRule",hint,30,130,1197,42,19,Muted);
            for(int i=0;i<cards.Length;i++)
            {
                var card=cards[i]; var q=card.Quest;
                var line=Box(panel,"IntroTask"+q.Id,24,185+92*i,1220,83,PanelLight).rectTransform;
                Box(line,"Edge",0,0,4,83,card.Claimed?Teal:Brass);
                int inset=q.Id==9?85:20;
                if (q.Id==9) Picture(line,"DungeonQuestIcon",12,11,62,62,Art("Dungeon/Quest"));
                Label(line,"Objective",q.Label,inset,1,695-inset,42,23,Paper,bold:true);
                Label(line,"Reward",q.RewardText,inset,41,709-inset,34,18,Gold);
                Label(line,"Progress",q.Supported&&group<=unlocked?$"{card.Progress:N0} / {q.Target:N0}":$"Цель: {q.Target:N0}",706,9,193,61,20,Muted,TextAnchor.MiddleCenter);
                if(card.Claimed) Label(line,"IntroClaimed"+q.Id,"Получено",930,11,255,56,21,Teal,TextAnchor.MiddleCenter,true);
                else if(group<=unlocked && q.Supported && card.Progress>=q.Target)
                    ActionButton(line,"ClaimIntroQuest"+q.Id,"Получить",948,12,233,56,()=>ClaimIntroRequested?.Invoke(q.Id),true,true);
                else if(group<=unlocked && card.CanVisitDungeon)
                    ActionButton(line,"IntroVisit9","Перейти",948,12,233,56,()=>IntroDungeonRequested?.Invoke());
                else Label(line,"Status",group>unlocked?"Этап закрыт":q.Supported?"В процессе":"Действие недоступно",903,11,293,56,19,Muted,TextAnchor.MiddleCenter);
            }
        }
    }
}
