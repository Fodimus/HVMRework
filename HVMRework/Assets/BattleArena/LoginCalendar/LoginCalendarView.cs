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

        readonly CampaignView core;
        internal LoginCalendarView(CampaignView core) => this.core = core;
        public void ShowLoginCalendar(string profile, string month, int visits, int streak, LoginGiftCard[] gifts,
            Action<int> select, Action claimStreak, bool streakTaken, Action pending)
        {
            core.HeroDetailsView.HeroBackdrop("LoginCalendar", "Календарь подарков " + month, profile);
            var strip = CampaignView.Box(core.screen,"StreakPanel",57,109,1324,121,CampaignView.Panel).rectTransform;
            CampaignView.Picture(strip,"StreakChest",18,12,92,92,core.DailyChestView.JournalChestIcon(45));
            core.Label(strip,"CalendarStreak",$"Входы подряд  ·  {streak} / 10",129,12,610,44,28,CampaignView.Paper,bold:true);
            for (int i=0;i<10;i++) CampaignView.Box(strip,"Day"+(i+1),130+i*54,74,49,16,i<streak ? CampaignView.Gold : CampaignView.Navy);
            if (claimStreak != null)
                core.ActionButton(strip,"CalendarStreakClaim",streakTaken ? "Награда серии" : "Открыть сундук",932,27,353,65,claimStreak,true,!streakTaken);
            else core.Label(strip,"StreakInfo","Легендарный сундук за 10 дней подряд",710,17,585,82,23,CampaignView.Muted,TextAnchor.MiddleRight);
            core.Label(core.screen,"CalendarMonthVisits","Посещений в этом месяце  ·  "+visits,64,239,920,56,25,CampaignView.Gold,bold:true);
            if (pending!=null) core.ActionButton(core.screen,"CalendarCarry","Незавершённая награда",1018,239,350,48,pending);
            var scroll=core.Scroll(core.screen,"CalendarScroll",57,307,1324,443,((gifts.Length+4)/5)*151);
            for (int i=0; i<gifts.Length; i++)
            {
                var g=gifts[i]; int visit=g.Visit;
                var frame=CampaignView.Box(scroll.content,"Gift"+visit,(i%5)*265,(i/5)*151,252,142,
                    g.Available && !g.Claimed ? CampaignView.Brass : CampaignView.PanelLight);
                var face=CampaignView.Box(frame.rectTransform,"CalendarDay"+visit,2,2,248,138,g.Available && !g.Claimed ? CampaignView.Teal : CampaignView.Navy);
                CampaignView.Picture(face.rectTransform,"RewardIcon",13,50,70,70,g.Icon);
                core.Label(face.rectTransform,"Visit","Вход "+visit,13,7,95,30,18,CampaignView.Muted);
                string status = g.ChoicePending ? "Выбрать" : g.Claimed ? "Получено" : g.Available ? "Получить" : "";
                core.Label(face.rectTransform,"State",status,103,7,132,30,18,g.Claimed && !g.ChoicePending ? CampaignView.HealthGreen : CampaignView.Gold,TextAnchor.MiddleRight);
                core.Label(face.rectTransform,"Reward",g.Name,90,41,148,56,20,CampaignView.Paper,bold:true);
                core.Label(face.rectTransform,"Amount",g.AmountText+(g.VipLevel>0 ? $"   ×2 VIP {g.VipLevel}" : ""),
                    90,98,150,28,17,CampaignView.Gold);
                CampaignView.ActionOn(face,()=>select(visit),true);
            }
        }

        public void ShowLoginDay(string profile,string heading,string summary,Texture2D icon,
            string actionName,string caption,Action action,string[] lines=null)
        {
            core.HeroDetailsView.HeroBackdrop("LoginGift",heading,profile);
            var panel=CampaignView.Box(core.screen,"CalendarGiftPanel",282,133,876,574,CampaignView.Panel).rectTransform;
            if (icon) CampaignView.Picture(panel,"GiftIcon",354,18,168,154,icon);
            core.Label(panel,"CalendarGiftDescription",summary,36,180,804,81,28,CampaignView.Paper,TextAnchor.MiddleCenter,true);
            if (lines!=null)
            {
                var list=core.Scroll(panel,"CalendarRewardList",68,271,740,187,Math.Max(187,lines.Length*37));
                for(int i=0;i<lines.Length;i++)
                    core.Label(list.content,"CalendarReward"+i,lines[i],10,37*i,720,37,22,CampaignView.Gold,TextAnchor.MiddleCenter);
            }
            core.ActionButton(panel,actionName,caption,236,475,404,70,action,true,true);
        }

        public void ShowLoginPair(string profile,CalendarGift gift,int amount,string[] names,Texture2D[] portraits,Action<int> choose)
        {
            core.HeroDetailsView.HeroBackdrop("LoginPair","Сундук с выбором квантов",profile);
            core.Label(core.screen,"CalendarPairStep",$"Выберите кванты героя  ·  {gift.step+1} из {gift.offered.Length/2}",
                122,116,1196,78,34,CampaignView.Gold,TextAnchor.MiddleCenter,true);
            for(int i=0;i<2;i++)
            {
                int unit=gift.offered[2*gift.step+i];
                var panel=CampaignView.Box(core.screen,"PairOffer"+i,268+i*473,225,427,445,CampaignView.Panel).rectTransform;
                core.Portrait(panel,132,31,163,portraits[i]);
                core.Label(panel,"HeroName",names[i],14,217,399,72,30,CampaignView.Paper,TextAnchor.MiddleCenter,true);
                core.ActionButton(panel,"CalendarPick"+unit,$"Выбрать  ·  {amount} квантов",35,325,357,72,()=>choose(unit),true,true);
            }
        }
    }
}
