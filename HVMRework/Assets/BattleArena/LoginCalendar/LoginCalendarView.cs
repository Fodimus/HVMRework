using System;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed class LoginGiftCard
    {
        public string Name, AmountText;
        public int Visit, VipLevel;
        public bool Available, Claimed, ChoicePending;
        public Texture2D Icon;
    }

    internal sealed class LoginCalendarView
    {

        readonly CampaignCanvas core;
        internal LoginCalendarView(CampaignCanvas core) => this.core = core;
        public void ShowLoginCalendar(string profile, string month, int visits, int streak, LoginGiftCard[] gifts,
            Action<int> select, Action claimStreak, bool streakTaken, Action pending)
        {
            core.HeroDetailsView.HeroBackdrop("LoginCalendar", "Календарь подарков " + month, profile);
            var strip = UiWidgets.Box(core.screen,"StreakPanel",57,109,1324,121,CampaignCanvas.Panel).rectTransform;
            UiWidgets.Picture(strip,"StreakChest",18,12,92,92,core.DailyChestView.JournalChestIcon(45));
            core.UiWidgets.Label(strip,"CalendarStreak",$"Входы подряд  ·  {streak} / 10",129,12,610,44,28,CampaignCanvas.Paper,bold:true);
            for (int i=0;i<10;i++) UiWidgets.Box(strip,"Day"+(i+1),130+i*54,74,49,16,i<streak ? CampaignCanvas.Gold : CampaignCanvas.Navy);
            if (claimStreak != null)
                core.UiWidgets.ActionButton(strip,"CalendarStreakClaim",streakTaken ? "Награда серии" : "Открыть сундук",932,27,353,65,claimStreak,true,!streakTaken);
            else core.UiWidgets.Label(strip,"StreakInfo","Легендарный сундук за 10 дней подряд",710,17,585,82,23,CampaignCanvas.Muted,TextAnchor.MiddleRight);
            core.UiWidgets.Label(core.screen,"CalendarMonthVisits","Посещений в этом месяце  ·  "+visits,64,239,920,56,25,CampaignCanvas.Gold,bold:true);
            if (pending!=null) core.UiWidgets.ActionButton(core.screen,"CalendarCarry","Незавершённая награда",1018,239,350,48,pending);
            var scroll=core.UiWidgets.Scroll(core.screen,"CalendarScroll",57,307,1324,443,((gifts.Length+4)/5)*151);
            for (int i=0; i<gifts.Length; i++)
            {
                var g=gifts[i]; int visit=g.Visit;
                var frame=UiWidgets.Box(scroll.content,"Gift"+visit,(i%5)*265,(i/5)*151,252,142,
                    g.Available && !g.Claimed ? CampaignCanvas.Brass : CampaignCanvas.PanelLight);
                var face=UiWidgets.Box(frame.rectTransform,"CalendarDay"+visit,2,2,248,138,g.Available && !g.Claimed ? CampaignCanvas.Teal : CampaignCanvas.Navy);
                UiWidgets.Picture(face.rectTransform,"RewardIcon",13,50,70,70,g.Icon);
                core.UiWidgets.Label(face.rectTransform,"Visit","Вход "+visit,13,7,95,30,18,CampaignCanvas.Muted);
                string status = g.ChoicePending ? "Выбрать" : g.Claimed ? "Получено" : g.Available ? "Получить" : "";
                core.UiWidgets.Label(face.rectTransform,"State",status,103,7,132,30,18,g.Claimed && !g.ChoicePending ? CampaignCanvas.HealthGreen : CampaignCanvas.Gold,TextAnchor.MiddleRight);
                core.UiWidgets.Label(face.rectTransform,"Reward",g.Name,90,41,148,56,20,CampaignCanvas.Paper,bold:true);
                core.UiWidgets.Label(face.rectTransform,"Amount",g.AmountText+(g.VipLevel>0 ? $"   ×2 VIP {g.VipLevel}" : ""),
                    90,98,150,28,17,CampaignCanvas.Gold);
                UiWidgets.ActionOn(face,()=>select(visit),true);
            }
        }

        public void ShowLoginDay(string profile,string heading,string summary,Texture2D icon,
            string actionName,string caption,Action action,string[] lines=null)
        {
            core.HeroDetailsView.HeroBackdrop("LoginGift",heading,profile);
            var panel=UiWidgets.Box(core.screen,"CalendarGiftPanel",282,133,876,574,CampaignCanvas.Panel).rectTransform;
            if (icon) UiWidgets.Picture(panel,"GiftIcon",354,18,168,154,icon);
            core.UiWidgets.Label(panel,"CalendarGiftDescription",summary,36,180,804,81,28,CampaignCanvas.Paper,TextAnchor.MiddleCenter,true);
            if (lines!=null)
            {
                var list=core.UiWidgets.Scroll(panel,"CalendarRewardList",68,271,740,187,Math.Max(187,lines.Length*37));
                for(int i=0;i<lines.Length;i++)
                    core.UiWidgets.Label(list.content,"CalendarReward"+i,lines[i],10,37*i,720,37,22,CampaignCanvas.Gold,TextAnchor.MiddleCenter);
            }
            core.UiWidgets.ActionButton(panel,actionName,caption,236,475,404,70,action,true,true);
        }

        public void ShowLoginPair(string profile,CalendarGift gift,int amount,string[] names,Texture2D[] portraits,Action<int> choose)
        {
            core.HeroDetailsView.HeroBackdrop("LoginPair","Сундук с выбором квантов",profile);
            core.UiWidgets.Label(core.screen,"CalendarPairStep",$"Выберите кванты героя  ·  {gift.step+1} из {gift.offered.Length/2}",
                122,116,1196,78,34,CampaignCanvas.Gold,TextAnchor.MiddleCenter,true);
            for(int i=0;i<2;i++)
            {
                int unit=gift.offered[2*gift.step+i];
                var panel=UiWidgets.Box(core.screen,"PairOffer"+i,268+i*473,225,427,445,CampaignCanvas.Panel).rectTransform;
                core.UiWidgets.Portrait(panel,132,31,163,portraits[i]);
                core.UiWidgets.Label(panel,"HeroName",names[i],14,217,399,72,30,CampaignCanvas.Paper,TextAnchor.MiddleCenter,true);
                core.UiWidgets.ActionButton(panel,"CalendarPick"+unit,$"Выбрать  ·  {amount} квантов",35,325,357,72,()=>choose(unit),true,true);
            }
        }
    }
}
