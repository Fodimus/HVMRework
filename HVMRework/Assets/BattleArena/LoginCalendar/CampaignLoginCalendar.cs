using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Collection;
using BattleArena.Items;
using BattleArena.Presentation;
using BattleArena.Progression;
using UnityEngine;
using BattleArena.Ports;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        bool loginCalendarDetail;
        long displayedLoginDay;

        void OpenLoginCalendar()
        {
            progress.RecordLoginVisit();
            var l=progress.Profile.loginCalendar;
            current=Screen.LoginCalendar;
            loginCalendarDetail=false;
            displayedLoginDay=LoginCalendarClock.Now/86400;
            // A device that rolls its clock back keeps its last legitimate month on the screen.
            var date=DateTimeOffset.FromUnixTimeSeconds(l.lastDay*86400);
            var catalog=LoginCalendarCatalog.Load();
            var month=catalog.Month(date.Year,date.Month);
            var first=new DateTimeOffset(date.Year,date.Month,1,0,0,0,TimeSpan.Zero).ToUnixTimeSeconds()/86400;
            var currentGifts=l.gifts.Where(g=>g.day>=first).ToDictionary(g=>g.visit);
            var definitions=catalog.Days(month).Take(DateTime.DaysInMonth(date.Year,date.Month)).ToArray();
            var cards=definitions.Select(d=>
            {
                currentGifts.TryGetValue(d.day,out var earned);
                return CalendarCard(d,month,earned);
            }).ToArray();
            var streak=l.streakPrizes?.FirstOrDefault(p=>!p.Claimed) ?? l.streakPrizes?.LastOrDefault();
            var pending=l.gifts.FirstOrDefault(g=>g.day<first && (!g.claimed || g.ChoicePending));
            view.LoginCalendarView.ShowLoginCalendar(ProfileText(),"в "+LoginCalendarCatalog.MonthName(date.Month),l.visits,l.streak,cards,
                visit=>
                {
                    currentGifts.TryGetValue(visit,out var earned);
                    if (earned!=null && !earned.claimed) TakeLoginGift(earned);
                    else ShowLoginDayDetail(month,definitions[visit-1],earned);
                },
                streak==null ? null : ()=>ShowLoginStreak(streak),streak?.Claimed==true,pending==null ? null : ()=>ResumeLoginGift(pending));
        }

        void BackFromLoginCalendar()
        {
            if (loginCalendarDetail) OpenLoginCalendar();
            else ShowCity();
        }

        void UpdateLoginCalendarDay()
        {
            if (progress==null) return;
            long day=LoginCalendarClock.Now/86400;
            if (day==displayedLoginDay) return;
            displayedLoginDay=day;
            progress.RecordLoginVisit();
            if (current==Screen.LoginCalendar && !loginCalendarDetail) OpenLoginCalendar();
        }

        static Texture2D CalendarArt(string key) => GameAssets.Load<Texture2D>("BattleArena/Presentation/Interface/"+key);
        LoginGiftCard CalendarCard(LoginCalendarDay d,LoginMonth month,CalendarGift earned)
        {
            var cat=LoginCalendarCatalog.Load();
            var rule=d.reward_type==100 ? cat.Pair(d.reward_id) : null;
            Texture2D icon=d.reward_type==100 ? CalendarArt("LoginPairChest") : d.drop_type switch
            {
                31=>CalendarArt("ChestSkinCoins"),12=>CalendarArt("ChestGems"),20=>CalendarArt("LoginEnergy"),
                11=>HeroCollectionRules.Load().TryGetBySoulStone(month.stone,out var recipient) ? Portrait(recipient.UnitId) : null,
                _=>ItemCatalog.Load().TryGetItem(cat.ItemId(d,month),out var item) ? ItemIcon(item) : null
            };
            return new LoginGiftCard {Visit=d.day, Name=cat.RewardName(d,month), Icon=icon, VipLevel=d.vip_level,
                Available=earned!=null, Claimed=earned?.claimed==true, ChoicePending=earned?.ChoicePending==true,
                AmountText=rule!=null ? $"{rule.rounds} × {rule.amount} кв." : "×"+d.count };
        }

        void ResumeLoginGift(CalendarGift gift)
        {
            var date=DateTimeOffset.FromUnixTimeSeconds(gift.day*86400);
            var catalog=LoginCalendarCatalog.Load();
            var month=catalog.Month(date.Year,date.Month);
            ShowLoginDayDetail(month,catalog.Days(month).Single(d=>d.day==gift.visit),gift);
        }

        void ShowLoginDayDetail(LoginMonth month,LoginCalendarDay day,CalendarGift earned)
        {
            loginCalendarDetail=true;
            if (earned?.ChoicePending==true) { ShowCalendarPair(earned); return; }
            var card=CalendarCard(day,month,earned);
            string title="Подарок за "+day.day+"-й вход";
            if (earned?.claimed==true)
            {
                view.LoginCalendarView.ShowLoginDay(ProfileText(),title,"Награда получена",card.Icon,"CalendarDone","К календарю",OpenLoginCalendar,LoginRewardLines(earned.rewards));
                return;
            }
            string text=card.Name+"  "+card.AmountText;
            if (earned==null)
            {
                view.LoginCalendarView.ShowLoginDay(ProfileText(),title,text,card.Icon,"CalendarDone","К календарю",OpenLoginCalendar,
                    new[]{"Доступно за "+day.day+" посещений в этом месяце"});
                return;
            }
            view.LoginCalendarView.ShowLoginDay(ProfileText(),title,text,card.Icon,"CalendarTake","Получить",()=>TakeLoginGift(earned));
        }

        void TakeLoginGift(CalendarGift earned)
        {
            try { ResumeLoginGift(progress.ClaimCalendarGift(earned.day)); }
            catch (Exception error) { ShowError(error); }
        }

        void ShowCalendarPair(CalendarGift gift)
        {
            int step=gift.step;
            var ids=gift.offered.Skip(2*step).Take(2).ToArray();
            var heroes=HeroCollectionRules.Load();
            view.LoginCalendarView.ShowLoginPair(ProfileText(),gift,LoginCalendarCatalog.Load().Pair(gift.pairId).amount,
                ids.Select(id=>heroes.TryGetHero(id,out var h)?h.Name:"").ToArray(),ids.Select(Portrait).ToArray(),id=>
                {
                    try { ResumeLoginGift(progress.ChooseCalendarHero(gift.day,step,id)); }
                    catch (Exception error) { ShowError(error); }
                });
        }

        string[] LoginRewardLines(IEnumerable<BossRaidChestReward> loot)
        {
            if (loot==null) return Array.Empty<string>();
            return loot.Select(r =>
            {
                if(r.type==9) return "Энергия  ×"+r.amount;
                if(r.type==10) return "Кристаллы  ×"+r.amount;
                var row=ChestLootRows(new[]{ r })[0];
                return row.Name+"  ×"+r.amount;
            }).ToArray();
        }

        void ShowLoginStreak(CalendarStreakPrize prize)
        {
            loginCalendarDetail=true;
            view.LoginCalendarView.ShowLoginDay(ProfileText(),"Сундук за серию входов",prize.Claimed?"Награда получена":"Легендарный сундук за 10 дней подряд",
                GameAssets.Load<Texture2D>("BattleArena/LeagueChestIcons/legend"),
                prize.Claimed?"CalendarDone":"CalendarTakeStreak",prize.Claimed?"К календарю":"Открыть сундук",()=>
                {
                    if(prize.Claimed) {OpenLoginCalendar();return;}
                    try {ShowLoginStreak(progress.ClaimCalendarStreak(prize.day));}
                    catch(Exception error){ShowError(error);}
                },prize.Claimed ? LoginRewardLines(prize.rewards) : null);
        }
    }
}
