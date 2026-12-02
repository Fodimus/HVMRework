using System;
using BattleArena.Campaign;
using UnityEngine;
namespace BattleArena.Presentation
{

    internal sealed class CampaignTrophyRoadView
    {

        readonly CampaignView core;
        internal CampaignTrophyRoadView(CampaignView core) => this.core = core;
        public  Action CampaignTrophiesRequested;
        public event Action<int> CampaignTrophyClaimRequested, CampaignTrophyPageRequested;

        public void ShowCampaignTrophyRoad(string profile, int stars, int ungraded, CampaignTrophyCard[] cards,
            int page, int pages, string notice)
        {
            core.Open("CampaignTrophyRoad");
            CampaignView.Picture(core.screen,"Hall",0,0,CampaignView.Width,CampaignView.Height,core.Art("Interface/SquadHall"),true);
            CampaignView.Box(core.screen,"Shade",0,0,CampaignView.Width,CampaignView.Height,new Color32(13,22,34,185));
            core.TopBar("Награды за звёзды кампании",profile,true);
            var panel=CampaignView.Box(core.screen,"Milestones",86,102,1268,669,CampaignView.Navy).rectTransform;
            CampaignView.Picture(panel,"Star",29,19,47,47,core.Art("Interface/Star"));
            core.Label(panel,"CampaignTrophyStarTotal",$"Звёзды кампании   {stars:N0}",89,12,495,57,30,CampaignView.Gold,bold:true);
            core.Label(panel,"TrophyNotice",notice,562,15,681,52,20,CampaignView.Paper,TextAnchor.MiddleRight);
            string hint = ungraded == 0 ? "Для каждого эпизода учитывается ваш лучший результат." :
                $"Пройдено без сохранённой оценки: {ungraded}. Повторите эти эпизоды, чтобы учесть их звёзды.";
            core.Label(panel,"StarProgressHint",hint,30,65,1198,37,19,CampaignView.Muted);
            for (int i=0;i<cards.Length;++i)
            {
                var card=cards[i]; var row=card.Milestone;
                var tile=CampaignView.Box(panel,"TrophyMilestone"+row.Id,25,109+i*94,1218,85,CampaignView.PanelLight).rectTransform;
                CampaignView.Box(tile,"Edge",0,0,4,85,row.Major?CampaignView.Gold:CampaignView.Teal);
                core.Label(tile,"StarThreshold",$"{row.Stars:N0} ★",18,9,172,64,28,CampaignView.Gold,TextAnchor.MiddleCenter,true);
                core.Label(tile,"Reward",$"{row.RewardName} × {row.Amount:N0}",205,3,674,47,25,CampaignView.Paper,bold:true);
                core.Label(tile,"Balance",$"В запасе: {card.Balance:N0}",207,43,654,32,18,CampaignView.Muted);
                if (card.Claimed) core.Label(tile,"TrophyClaimed"+row.Id,"Получено",937,14,248,54,22,CampaignView.Teal,TextAnchor.MiddleCenter,true);
                else if (stars>=row.Stars)
                    core.ActionButton(tile,"ClaimCampaignTrophy"+row.Id,"Получить",956,14,225,55,()=>CampaignTrophyClaimRequested?.Invoke(row.Id),true,true);
                else core.Label(tile,"TrophyNeeded"+row.Id,$"Ещё {row.Stars-stars:N0} ★",942,14,242,54,20,CampaignView.Muted,TextAnchor.MiddleCenter);
            }
            core.ActionButton(panel,"PreviousTrophyPage","Назад",28,596,189,52,()=>CampaignTrophyPageRequested?.Invoke(page-1),page>0);
            core.Label(panel,"TrophyPage",$"{page+1} / {pages}",423,596,424,52,22,CampaignView.Paper,TextAnchor.MiddleCenter);
            core.ActionButton(panel,"NextTrophyPage","Вперёд",1055,596,189,52,()=>CampaignTrophyPageRequested?.Invoke(page+1),page+1<pages);
        }
    }
}
