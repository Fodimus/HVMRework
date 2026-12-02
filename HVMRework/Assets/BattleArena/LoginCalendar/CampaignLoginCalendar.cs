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
    internal sealed class CampaignLoginCalendar
    {

        readonly CampaignScene core;
        internal CampaignLoginCalendar(CampaignScene core) => this.core = core;
        internal bool loginCalendarDetail;
        internal long displayedLoginDay;

        internal void OpenLoginCalendar()
        {
            core.progress.LoginCalendarProgress.RecordLoginVisit();
            var l=core.progress.Profile.loginCalendar;
            core.current=CampaignScreen.LoginCalendar;
            loginCalendarDetail=false;
            displayedLoginDay=LoginCalendarClock.At(core.progress.UnixNow)/86400;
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
            core.view.LoginCalendarView.ShowLoginCalendar(core.CampaignFlow.ProfileText(),"в "+LoginCalendarCatalog.MonthName(date.Month),l.visits,l.streak,cards,
                visit=>
                {
                    currentGifts.TryGetValue(visit,out var earned);
                    if (earned!=null && !earned.claimed) TakeLoginGift(earned);
                    else ShowLoginDayDetail(month,definitions[visit-1],earned);
                },
                streak==null ? null : ()=>ShowLoginStreak(streak),streak?.Claimed==true,pending==null ? null : ()=>ResumeLoginGift(pending));
        }

        internal void BackFromLoginCalendar()
        {
            if (loginCalendarDetail) OpenLoginCalendar();
            else core.CampaignNavigation.ShowCity();
        }

        internal void UpdateLoginCalendarDay()
        {
            if (core.progress==null) return;
            long day=LoginCalendarClock.At(core.progress.UnixNow)/86400;
            if (day==displayedLoginDay) return;
            displayedLoginDay=day;
            core.progress.LoginCalendarProgress.RecordLoginVisit();
            if (core.current==CampaignScreen.LoginCalendar && !loginCalendarDetail) OpenLoginCalendar();
        }

        internal 
        static Texture2D CalendarArt(string key) => GameAssets.Load<Texture2D>("BattleArena/Presentation/Interface/"+key);
        internal LoginGiftCard CalendarCard(LoginCalendarDay d,LoginMonth month,CalendarGift earned)
        {
            var cat=LoginCalendarCatalog.Load();
            var rule=d.reward_type==100 ? cat.Pair(d.reward_id) : null;
            Texture2D icon=d.reward_type==100 ? CalendarArt("LoginPairChest") : d.drop_type switch
            {
                31=>CalendarArt("ChestSkinCoins"),12=>CalendarArt("ChestGems"),20=>CalendarArt("LoginEnergy"),
                11=>HeroCollectionRules.Load().TryGetBySoulStone(month.stone,out var recipient) ? core.HeroCards.Portrait(recipient.UnitId) : null,
                _=>ItemCatalog.Load().TryGetItem(cat.ItemId(d,month),out var item) ? core.HeroCards.ItemIcon(item) : null
            };
            return new LoginGiftCard {Visit=d.day, Name=cat.RewardName(d,month), Icon=icon, VipLevel=d.vip_level,
                Available=earned!=null, Claimed=earned?.claimed==true, ChoicePending=earned?.ChoicePending==true,
                AmountText=rule!=null ? $"{rule.rounds} × {rule.amount} кв." : "×"+d.count };
        }

        internal void ResumeLoginGift(CalendarGift gift)
        {
            var date=DateTimeOffset.FromUnixTimeSeconds(gift.day*86400);
            var catalog=LoginCalendarCatalog.Load();
            var month=catalog.Month(date.Year,date.Month);
            ShowLoginDayDetail(month,catalog.Days(month).Single(d=>d.day==gift.visit),gift);
        }

        internal void ShowLoginDayDetail(LoginMonth month,LoginCalendarDay day,CalendarGift earned)
        {
            loginCalendarDetail=true;
            if (earned?.ChoicePending==true) { ShowCalendarPair(earned); return; }
            var card=CalendarCard(day,month,earned);
            string title="Подарок за "+day.day+"-й вход";
            if (earned?.claimed==true)
            {
                core.view.LoginCalendarView.ShowLoginDay(core.CampaignFlow.ProfileText(),title,"Награда получена",card.Icon,"CalendarDone","К календарю",OpenLoginCalendar,LoginRewardLines(earned.rewards));
                return;
            }
            string text=card.Name+"  "+card.AmountText;
            if (earned==null)
            {
                core.view.LoginCalendarView.ShowLoginDay(core.CampaignFlow.ProfileText(),title,text,card.Icon,"CalendarDone","К календарю",OpenLoginCalendar,
                    new[]{"Доступно за "+day.day+" посещений в этом месяце"});
                return;
            }
            core.view.LoginCalendarView.ShowLoginDay(core.CampaignFlow.ProfileText(),title,text,card.Icon,"CalendarTake","Получить",()=>TakeLoginGift(earned));
        }

        internal void TakeLoginGift(CalendarGift earned)
        {
            try { ResumeLoginGift(core.progress.LoginCalendarProgress.ClaimCalendarGift(earned.day)); }
            catch (Exception error) { core.CampaignFlow.ShowError(error); }
        }

        internal void ShowCalendarPair(CalendarGift gift)
        {
            int step=gift.step;
            var ids=gift.offered.Skip(2*step).Take(2).ToArray();
            var heroes=HeroCollectionRules.Load();
            core.view.LoginCalendarView.ShowLoginPair(core.CampaignFlow.ProfileText(),gift,LoginCalendarCatalog.Load().Pair(gift.pairId).amount,
                ids.Select(id=>heroes.TryGetHero(id,out var h)?h.Name:"").ToArray(),ids.Select(core.HeroCards.Portrait).ToArray(),id=>
                {
                    try { ResumeLoginGift(core.progress.LoginCalendarProgress.ChooseCalendarHero(gift.day,step,id)); }
                    catch (Exception error) { core.CampaignFlow.ShowError(error); }
                });
        }

        internal string[] LoginRewardLines(IEnumerable<BossRaidChestReward> loot)
        {
            if (loot==null) return Array.Empty<string>();
            return loot.Select(r =>
            {
                if(r.type==9) return "Энергия  ×"+r.amount;
                if(r.type==10) return "Кристаллы  ×"+r.amount;
                var row=core.CampaignBossRaid.ChestLootRows(new[]{ r })[0];
                return row.Name+"  ×"+r.amount;
            }).ToArray();
        }

        internal void ShowLoginStreak(CalendarStreakPrize prize)
        {
            loginCalendarDetail=true;
            core.view.LoginCalendarView.ShowLoginDay(core.CampaignFlow.ProfileText(),"Сундук за серию входов",prize.Claimed?"Награда получена":"Легендарный сундук за 10 дней подряд",
                GameAssets.Load<Texture2D>("BattleArena/LeagueChestIcons/legend"),
                prize.Claimed?"CalendarDone":"CalendarTakeStreak",prize.Claimed?"К календарю":"Открыть сундук",()=>
                {
                    if(prize.Claimed) {OpenLoginCalendar();return;}
                    try {ShowLoginStreak(core.progress.LoginCalendarProgress.ClaimCalendarStreak(prize.day));}
                    catch(Exception error){core.CampaignFlow.ShowError(error);}
                },prize.Claimed ? LoginRewardLines(prize.rewards) : null);
        }
    }
}
