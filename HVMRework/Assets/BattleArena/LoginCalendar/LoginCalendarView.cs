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

    public sealed partial class CampaignView
    {
        public void ShowLoginCalendar(string profile, string month, int visits, int streak, LoginGiftCard[] gifts,
            Action<int> select, Action claimStreak, bool streakTaken, Action pending)
        {
            HeroBackdrop("LoginCalendar", "Календарь подарков " + month, profile);
            var strip = Box(screen,"StreakPanel",57,109,1324,121,Panel).rectTransform;
            Picture(strip,"StreakChest",18,12,92,92,JournalChestIcon(45));
            Label(strip,"CalendarStreak",$"Входы подряд  ·  {streak} / 10",129,12,610,44,28,Paper,bold:true);
            for (int i=0;i<10;i++) Box(strip,"Day"+(i+1),130+i*54,74,49,16,i<streak ? Gold : Navy);
            if (claimStreak != null)
                ActionButton(strip,"CalendarStreakClaim",streakTaken ? "Награда серии" : "Открыть сундук",932,27,353,65,claimStreak,true,!streakTaken);
            else Label(strip,"StreakInfo","Легендарный сундук за 10 дней подряд",710,17,585,82,23,Muted,TextAnchor.MiddleRight);
            Label(screen,"CalendarMonthVisits","Посещений в этом месяце  ·  "+visits,64,239,920,56,25,Gold,bold:true);
            if (pending!=null) ActionButton(screen,"CalendarCarry","Незавершённая награда",1018,239,350,48,pending);
            var scroll=Scroll(screen,"CalendarScroll",57,307,1324,443,((gifts.Length+4)/5)*151);
            for (int i=0; i<gifts.Length; i++)
            {
                var g=gifts[i]; int visit=g.Visit;
                var frame=Box(scroll.content,"Gift"+visit,(i%5)*265,(i/5)*151,252,142,
                    g.Available && !g.Claimed ? Brass : PanelLight);
                var face=Box(frame.rectTransform,"CalendarDay"+visit,2,2,248,138,g.Available && !g.Claimed ? Teal : Navy);
                Picture(face.rectTransform,"RewardIcon",13,50,70,70,g.Icon);
                Label(face.rectTransform,"Visit","Вход "+visit,13,7,95,30,18,Muted);
                string status = g.ChoicePending ? "Выбрать" : g.Claimed ? "Получено" : g.Available ? "Получить" : "";
                Label(face.rectTransform,"State",status,103,7,132,30,18,g.Claimed && !g.ChoicePending ? HealthGreen : Gold,TextAnchor.MiddleRight);
                Label(face.rectTransform,"Reward",g.Name,90,41,148,56,20,Paper,bold:true);
                Label(face.rectTransform,"Amount",g.AmountText+(g.VipLevel>0 ? $"   ×2 VIP {g.VipLevel}" : ""),
                    90,98,150,28,17,Gold);
                ActionOn(face,()=>select(visit),true);
            }
        }

        public void ShowLoginDay(string profile,string heading,string summary,Texture2D icon,
            string actionName,string caption,Action action,string[] lines=null)
        {
            HeroBackdrop("LoginGift",heading,profile);
            var panel=Box(screen,"CalendarGiftPanel",282,133,876,574,Panel).rectTransform;
            if (icon) Picture(panel,"GiftIcon",354,18,168,154,icon);
            Label(panel,"CalendarGiftDescription",summary,36,180,804,81,28,Paper,TextAnchor.MiddleCenter,true);
            if (lines!=null)
            {
                var list=Scroll(panel,"CalendarRewardList",68,271,740,187,Math.Max(187,lines.Length*37));
                for(int i=0;i<lines.Length;i++)
                    Label(list.content,"CalendarReward"+i,lines[i],10,37*i,720,37,22,Gold,TextAnchor.MiddleCenter);
            }
            ActionButton(panel,actionName,caption,236,475,404,70,action,true,true);
        }

        public void ShowLoginPair(string profile,CalendarGift gift,int amount,string[] names,Texture2D[] portraits,Action<int> choose)
        {
            HeroBackdrop("LoginPair","Сундук с выбором квантов",profile);
            Label(screen,"CalendarPairStep",$"Выберите кванты героя  ·  {gift.step+1} из {gift.offered.Length/2}",
                122,116,1196,78,34,Gold,TextAnchor.MiddleCenter,true);
            for(int i=0;i<2;i++)
            {
                int unit=gift.offered[2*gift.step+i];
                var panel=Box(screen,"PairOffer"+i,268+i*473,225,427,445,Panel).rectTransform;
                Portrait(panel,132,31,163,portraits[i]);
                Label(panel,"HeroName",names[i],14,217,399,72,30,Paper,TextAnchor.MiddleCenter,true);
                ActionButton(panel,"CalendarPick"+unit,$"Выбрать  ·  {amount} квантов",35,325,357,72,()=>choose(unit),true,true);
            }
        }
    }
}
