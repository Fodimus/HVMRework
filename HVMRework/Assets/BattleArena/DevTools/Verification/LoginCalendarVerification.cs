#if UNITY_EDITOR
using System;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public static class LoginCalendarVerification
    {
        public static string Run()
        {
            var source=LoginCalendarCatalog.Load();
            if(source.Month(2026,12).stone!=1030 || source.Month(2026,11).stone!=1016 ||
                source.Month(2027,1).stone!=135 || source.Month(2027,1).type!=1 ||
                source.Days(source.Month(2026,12)).Length!=31 || source.Pair(22117).rounds!=6)
                throw new InvalidOperationException("Повреждены исходные шаблоны календаря.");
            string path=Path.Combine(Path.GetTempPath(),"ba-login-calendar-"+Guid.NewGuid().ToString("N"));
            var campaign=CampaignCatalog.Load();
            var storage=ProfileStores.OpenJourney(path,()=>PlayerJourney.Create(campaign,30, BattleArena.Infrastructure.ProfileStores.Now));
            var game=ProfileStores.OpenProgress(campaign,path);
            long first=new DateTimeOffset(2026,12,20,5,0,0,TimeSpan.Zero).ToUnixTimeSeconds();
            long day=first/86400;
            game.LoginCalendarProgress.RecordLoginVisitAt(first);
            game.LoginCalendarProgress.RecordLoginVisitAt(first+800);
            game.LoginCalendarProgress.RecordLoginVisitAt(first-86400);
            var other=ProfileStores.OpenProgress(campaign,path);
            other.LoginCalendarProgress.RecordLoginVisitAt(first);
            if(storage.Load().loginCalendar.visits!=1) throw new InvalidOperationException("Повторный вход за один день.");
            storage.Change(p=>p.signs=new System.Collections.Generic.List<ItemQuantity>{new ItemQuantity{id=26,count=long.MaxValue}});
            try { game.LoginCalendarProgress.ClaimCalendarGift(day); throw new InvalidOperationException("Принят переполненный баланс."); }
            catch(OverflowException) { }
            var before=storage.Load();
            if(before.loginCalendar.gifts.Single().claimed || before.signs.Count!=1) throw new InvalidOperationException("Награда выдана частично.");
            storage.Change(p=>p.signs.Clear());
            var signs=other.LoginCalendarProgress.ClaimCalendarGift(day);
            game.LoginCalendarProgress.ClaimCalendarGift(day);
            if(signs.rewards.Count!=5 || storage.Load().signs.Sum(s=>s.count)!=100)
                throw new InvalidOperationException("Неверны пять знаков по 20.");
            game.LoginCalendarProgress.RecordLoginVisitAt(first+86400);
            var pair=game.LoginCalendarProgress.ClaimCalendarGift(day+1);
            var left=other.LoginCalendarProgress.ChooseCalendarHero(day+1,0,pair.offered[0]);
            game.LoginCalendarProgress.ChooseCalendarHero(day+1,0,pair.offered[0]);
            try {other.LoginCalendarProgress.ChooseCalendarHero(day+1,0,pair.offered[1]);throw new ArgumentException("Принята замена выбора.");}
            catch(InvalidOperationException) { }
            if(left.rewards.Single().amount!=5 || storage.Load().loginCalendar.gifts.Last().step!=1)
                throw new InvalidOperationException("Повторный выбор выдал кванты.");
            var resumed=ProfileStores.OpenProgress(campaign,path);
            resumed.LoginCalendarProgress.ChooseCalendarHero(day+1,1,pair.offered[3]);
            foreach(int i in Enumerable.Range(2,8)) resumed.LoginCalendarProgress.RecordLoginVisitAt(first+i*86400);
            var prize=resumed.LoginCalendarProgress.ClaimCalendarStreak(day+9);
            other.LoginCalendarProgress.ClaimCalendarStreak(day+9);
            if(!prize.Claimed || storage.Load().loginCalendar.streakPrizes.Count!=1)
                throw new InvalidOperationException("Пропал или продублирован сундук за серию.");
            resumed.LoginCalendarProgress.RecordLoginVisitAt(first+12*86400); // January 1 after two missed days.
            var profile=storage.Load();
            if(profile.loginCalendar.monthKey!=202701 || profile.loginCalendar.visits!=1 || profile.loginCalendar.streak!=1)
                throw new InvalidOperationException("Неверная граница месяца или пропуск.");
            var fall=resumed.LoginCalendarProgress.ClaimCalendarGift(day+12);
            if(fall.rewards.Single().itemId!=218) throw new InvalidOperationException("Неверный резервный месяц.");
            return "Календарь: 111 месяцев и резервный шаблон, 5×20 знаков, откат переполнения, 2×5 квантов при повторе и перезапуске, одна награда серии, пропуск и смена года.";
        }
    }
}
#endif
