#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Collection;
using BattleArena.Progression;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        static long loginCalendarTestTime;
        static long CalendarDate(int year,int month,int day) =>
            new DateTimeOffset(year,month,day,12,0,0,TimeSpan.Zero).ToUnixTimeSeconds();

        void PrepareLoginCalendar()
        {
            loginCalendarTestTime=CalendarDate(2026,12,checkMode=="login-calendar" ? 1 : 2);
            LoginCalendarClock.VerificationNow=()=>loginCalendarTestTime;
            if(File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            if(checkMode=="login-calendar-restore") return;
            var c=CampaignCatalog.Load();
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(c,30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.landingMap=LandingMap.City;
                p.introductoryBattleWon=true;
            });
        }

        IEnumerator LoginCalendarScenario()
        {
            yield return AwaitButton("LoginCalendar"); Click("LoginCalendar");
            yield return AwaitButton("CalendarDay1");
            if (checkMode=="login-calendar")
            {
                Require(Saved().loginCalendar.visits==1 && Saved().loginCalendar.streak==1 &&
                    !(Saved().signs?.Any(s=>s.count>0)??false),"Fresh calendar differs.");
                yield return new WaitForEndOfFrame(); Capture("login-calendar-windows-board.png");
                Click("CalendarDay1"); yield return AwaitButton("CalendarDone");
                var gift=Saved().loginCalendar.gifts.Single();
                Require(gift.claimed && gift.rewards.Count==5 && Enumerable.Range(22,5).All(id=>
                    gift.rewards.Single(r=>r.itemId==id && r.type==29).amount==20 &&
                    Saved().signs.Where(s=>s.id==id).Sum(s=>s.count)==20),"The five original signs were not credited.");
                yield return new WaitForEndOfFrame(); Capture("login-calendar-windows-signs.png");
                Click("CalendarDone"); yield return AwaitButton("CalendarDay1"); Click("CalendarDay1");
                yield return AwaitButton("CalendarDone"); Click("CalendarDone");
                yield return AwaitButton("CalendarDay2");
                loginCalendarTestTime=CalendarDate(2026,12,2);
                yield return ArenaWait(()=>Saved().loginCalendar.visits==2,10);
                Click("CalendarDay2"); yield return null;
                var pair=Saved().loginCalendar.gifts.Last();
                Require(pair.pairId==22112 && pair.offered.Length==4 && pair.offered.Distinct().Count()==4,"First pair chest offer.");
                int first=pair.offered[0]; string button="CalendarPick"+first;
                yield return AwaitButton(button); yield return new WaitForEndOfFrame(); Capture("login-calendar-windows-pair.png");
                Click(button); yield return null;
                pair=Saved().loginCalendar.gifts.Last();
                Require(pair.step==1 && pair.chosen[0]==first && pair.rewards.Single().amount==5,"First choice failed.");
                File.WriteAllText(Path.Combine(folder,"login-calendar-first-choice.txt"),string.Join(",",pair.offered));
                yield break;
            }
            var snapshot=Saved().loginCalendar;
            var pending=snapshot.gifts.Last();
            Require(snapshot.monthKey==202612 && snapshot.visits==2 && pending.step==1 && pending.ChoicePending &&
                string.Join(",",pending.offered)==File.ReadAllText(Path.Combine(folder,"login-calendar-first-choice.txt")),"Saved offers changed.");
            Click("CalendarDay2"); string second="CalendarPick"+pending.offered[3];
            yield return AwaitButton(second); Click(second); yield return AwaitButton("CalendarDone");
            var complete=Saved().loginCalendar.gifts.Last();
            Require(!complete.ChoicePending && complete.step==2 && complete.rewards.Sum(r=>r.amount)==10 &&
                complete.rewards.All(r=>Saved().GetItemCount(r.itemId)==r.amount) &&
                Saved().teamRewardPairChests.Where(s=>s.id==22112).Sum(s=>s.count)==0,"Pair payout on restart.");
            Click("CalendarDone"); yield return AwaitButton("CalendarDay3");
            for(int day=3; day<=10; day++)
            {
                int visit=day;
                loginCalendarTestTime=CalendarDate(2026,12,day);
                yield return ArenaWait(()=>Saved().loginCalendar.visits==visit,10);
                if(day>5) continue;
                int energy=Saved().energy; long gems=Saved().gems, stones=Saved().GetItemCount(1030);
                Click("CalendarDay"+day); yield return AwaitButton("CalendarDone");
                if(day==3) Require(Saved().energy==energy+40,"40 energy not received.");
                if(day==4) Require(Saved().gems==gems+25,"25 crystals not received.");
                if(day==5) Require(Saved().GetItemCount(1030)==stones+10,"December hero did not receive the ten King of the North quanta.");
                Click("CalendarDone"); yield return AwaitButton("CalendarDay"+day);
            }
            yield return AwaitButton("CalendarStreakClaim"); Click("CalendarStreakClaim");
            yield return AwaitButton("CalendarTakeStreak"); Click("CalendarTakeStreak"); yield return AwaitButton("CalendarDone");
            var result=Saved().loginCalendar.streakPrizes.Single();
            Require(result.Claimed,"Ten genuine dated visits did not produce a legendary chest.");
            yield return new WaitForEndOfFrame(); Capture("login-calendar-windows-streak.png");
            string loot=JsonUtility.ToJson(result);
            var check=ProfileStores.OpenProgress(CampaignCatalog.Load(),folder);
            Require(JsonUtility.ToJson(check.ClaimCalendarStreak(result.day))==loot,"The streak claim rerolled.");
            Click("CalendarDone"); yield return AwaitButton("CalendarDay1");
            loginCalendarTestTime=CalendarDate(2026,12,12);
            yield return ArenaWait(()=>Saved().loginCalendar.visits==11,10);
            Require(Saved().loginCalendar.streak==1,"Missed date did not reset the streak.");
            loginCalendarTestTime=CalendarDate(2027,1,1);
            yield return ArenaWait(()=>Saved().loginCalendar.monthKey==202701,10);
            Click("CalendarDay1"); yield return AwaitButton("CalendarDone");
            var fallback=Saved().loginCalendar.gifts.Last();
            Require(fallback.visit==1 && fallback.rewards.Single().itemId==218 && fallback.rewards.Single().amount==1 &&
                Saved().signs.Sum(s=>s.count)==100 && Saved().loginCalendar.streakPrizes.Single().Claimed,"Published wildcard month or old receipts.");
            yield return new WaitForEndOfFrame(); Capture("login-calendar-windows-january.png");
            File.WriteAllText(Path.Combine(folder,"login-calendar-native.txt"),
                "Windows UI: December 2026, 5×20 signs; pair 22112 and 2×5 quanta (second selection after process restart); "+
                "40 energy; 25 crystals; 10×1030; 10-day legendary reward "+loot+
                "; skipped date reset streak; January 2027 source fallback #218.\n");
        }
    }
}
#endif
