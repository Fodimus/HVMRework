using System;
using BattleArena.Campaign;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed class CampaignTrophyCard
    {
        public CampaignTrophyMilestone Milestone;
        public bool Claimed;
        public long Balance;
    }

    public sealed partial class CampaignView
    {
        public event Action CampaignTrophiesRequested;
        public event Action<int> CampaignTrophyClaimRequested, CampaignTrophyPageRequested;

        public void ShowCampaignTrophyRoad(string profile, int stars, int ungraded, CampaignTrophyCard[] cards,
            int page, int pages, string notice)
        {
            Open("CampaignTrophyRoad");
            Picture(screen,"Hall",0,0,Width,Height,Art("Interface/SquadHall"),true);
            Box(screen,"Shade",0,0,Width,Height,new Color32(13,22,34,185));
            TopBar("Награды за звёзды кампании",profile,true);
            var panel=Box(screen,"Milestones",86,102,1268,669,Navy).rectTransform;
            Picture(panel,"Star",29,19,47,47,Art("Interface/Star"));
            Label(panel,"CampaignTrophyStarTotal",$"Звёзды кампании   {stars:N0}",89,12,495,57,30,Gold,bold:true);
            Label(panel,"TrophyNotice",notice,562,15,681,52,20,Paper,TextAnchor.MiddleRight);
            string hint = ungraded == 0 ? "Для каждого эпизода учитывается ваш лучший результат." :
                $"Пройдено без сохранённой оценки: {ungraded}. Повторите эти эпизоды, чтобы учесть их звёзды.";
            Label(panel,"StarProgressHint",hint,30,65,1198,37,19,Muted);
            for (int i=0;i<cards.Length;++i)
            {
                var card=cards[i]; var row=card.Milestone;
                var tile=Box(panel,"TrophyMilestone"+row.Id,25,109+i*94,1218,85,PanelLight).rectTransform;
                Box(tile,"Edge",0,0,4,85,row.Major?Gold:Teal);
                Label(tile,"StarThreshold",$"{row.Stars:N0} ★",18,9,172,64,28,Gold,TextAnchor.MiddleCenter,true);
                Label(tile,"Reward",$"{row.RewardName} × {row.Amount:N0}",205,3,674,47,25,Paper,bold:true);
                Label(tile,"Balance",$"В запасе: {card.Balance:N0}",207,43,654,32,18,Muted);
                if (card.Claimed) Label(tile,"TrophyClaimed"+row.Id,"Получено",937,14,248,54,22,Teal,TextAnchor.MiddleCenter,true);
                else if (stars>=row.Stars)
                    ActionButton(tile,"ClaimCampaignTrophy"+row.Id,"Получить",956,14,225,55,()=>CampaignTrophyClaimRequested?.Invoke(row.Id),true,true);
                else Label(tile,"TrophyNeeded"+row.Id,$"Ещё {row.Stars-stars:N0} ★",942,14,242,54,20,Muted,TextAnchor.MiddleCenter);
            }
            ActionButton(panel,"PreviousTrophyPage","Назад",28,596,189,52,()=>CampaignTrophyPageRequested?.Invoke(page-1),page>0);
            Label(panel,"TrophyPage",$"{page+1} / {pages}",423,596,424,52,22,Paper,TextAnchor.MiddleCenter);
            ActionButton(panel,"NextTrophyPage","Вперёд",1055,596,189,52,()=>CampaignTrophyPageRequested?.Invoke(page+1),page+1<pages);
        }
    }
}
