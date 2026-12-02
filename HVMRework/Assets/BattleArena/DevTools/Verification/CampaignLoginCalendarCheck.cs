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
    internal sealed class CampaignLoginCalendarCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignLoginCalendarCheck(CampaignPlayerCheck core) => this.core = core;
        internal         static long CalendarDate(int year,int month,int day) =>
            new DateTimeOffset(year,month,day,12,0,0,TimeSpan.Zero).ToUnixTimeSeconds();

        internal void PrepareLoginCalendar()
        {
            CampaignPlayerCheck.loginCalendarTestTime=CalendarDate(2026,12,core.checkMode=="login-calendar" ? 1 : 2);
            LoginCalendarClock.VerificationNow=()=>CampaignPlayerCheck.loginCalendarTestTime;
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            if(core.checkMode=="login-calendar-restore") return;
            var c=CampaignCatalog.Load();
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(c,30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.landingMap=LandingMap.City;
                p.introductoryBattleWon=true;
            });
        }

        internal IEnumerator LoginCalendarScenario()
        {
            yield return CampaignPlayerCheck.AwaitButton("LoginCalendar"); CampaignPlayerCheck.Click("LoginCalendar");
            yield return CampaignPlayerCheck.AwaitButton("CalendarDay1");
            if (core.checkMode=="login-calendar")
            {
                CampaignPlayerCheck.Require(core.Saved().loginCalendar.visits==1 && core.Saved().loginCalendar.streak==1 &&
                    !(core.Saved().signs?.Any(s=>s.count>0)??false),"Fresh calendar differs.");
                yield return new WaitForEndOfFrame(); core.Capture("login-calendar-windows-board.png");
                CampaignPlayerCheck.Click("CalendarDay1"); yield return CampaignPlayerCheck.AwaitButton("CalendarDone");
                var gift=core.Saved().loginCalendar.gifts.Single();
                CampaignPlayerCheck.Require(gift.claimed && gift.rewards.Count==5 && Enumerable.Range(22,5).All(id=>
                    gift.rewards.Single(r=>r.itemId==id && r.type==29).amount==20 &&
                    core.Saved().signs.Where(s=>s.id==id).Sum(s=>s.count)==20),"The five original signs were not credited.");
                yield return new WaitForEndOfFrame(); core.Capture("login-calendar-windows-signs.png");
                CampaignPlayerCheck.Click("CalendarDone"); yield return CampaignPlayerCheck.AwaitButton("CalendarDay1"); CampaignPlayerCheck.Click("CalendarDay1");
                yield return CampaignPlayerCheck.AwaitButton("CalendarDone"); CampaignPlayerCheck.Click("CalendarDone");
                yield return CampaignPlayerCheck.AwaitButton("CalendarDay2");
                CampaignPlayerCheck.loginCalendarTestTime=CalendarDate(2026,12,2);
                yield return CampaignArenaCheck.ArenaWait(()=>core.Saved().loginCalendar.visits==2,10);
                CampaignPlayerCheck.Click("CalendarDay2"); yield return null;
                var pair=core.Saved().loginCalendar.gifts.Last();
                CampaignPlayerCheck.Require(pair.pairId==22112 && pair.offered.Length==4 && pair.offered.Distinct().Count()==4,"First pair chest offer.");
                int first=pair.offered[0]; string button="CalendarPick"+first;
                yield return CampaignPlayerCheck.AwaitButton(button); yield return new WaitForEndOfFrame(); core.Capture("login-calendar-windows-pair.png");
                CampaignPlayerCheck.Click(button); yield return null;
                pair=core.Saved().loginCalendar.gifts.Last();
                CampaignPlayerCheck.Require(pair.step==1 && pair.chosen[0]==first && pair.rewards.Single().amount==5,"First choice failed.");
                File.WriteAllText(Path.Combine(core.folder,"login-calendar-first-choice.txt"),string.Join(",",pair.offered));
                yield break;
            }
            var snapshot=core.Saved().loginCalendar;
            var pending=snapshot.gifts.Last();
            CampaignPlayerCheck.Require(snapshot.monthKey==202612 && snapshot.visits==2 && pending.step==1 && pending.ChoicePending &&
                string.Join(",",pending.offered)==File.ReadAllText(Path.Combine(core.folder,"login-calendar-first-choice.txt")),"Saved offers changed.");
            CampaignPlayerCheck.Click("CalendarDay2"); string second="CalendarPick"+pending.offered[3];
            yield return CampaignPlayerCheck.AwaitButton(second); CampaignPlayerCheck.Click(second); yield return CampaignPlayerCheck.AwaitButton("CalendarDone");
            var complete=core.Saved().loginCalendar.gifts.Last();
            CampaignPlayerCheck.Require(!complete.ChoicePending && complete.step==2 && complete.rewards.Sum(r=>r.amount)==10 &&
                complete.rewards.All(r=>core.Saved().GetItemCount(r.itemId)==r.amount) &&
                core.Saved().teamRewardPairChests.Where(s=>s.id==22112).Sum(s=>s.count)==0,"Pair payout on restart.");
            CampaignPlayerCheck.Click("CalendarDone"); yield return CampaignPlayerCheck.AwaitButton("CalendarDay3");
            for(int day=3; day<=10; day++)
            {
                int visit=day;
                CampaignPlayerCheck.loginCalendarTestTime=CalendarDate(2026,12,day);
                yield return CampaignArenaCheck.ArenaWait(()=>core.Saved().loginCalendar.visits==visit,10);
                if(day>5) continue;
                int energy=core.Saved().energy; long gems=core.Saved().gems, stones=core.Saved().GetItemCount(1030);
                CampaignPlayerCheck.Click("CalendarDay"+day); yield return CampaignPlayerCheck.AwaitButton("CalendarDone");
                if(day==3) CampaignPlayerCheck.Require(core.Saved().energy==energy+40,"40 energy not received.");
                if(day==4) CampaignPlayerCheck.Require(core.Saved().gems==gems+25,"25 crystals not received.");
                if(day==5) CampaignPlayerCheck.Require(core.Saved().GetItemCount(1030)==stones+10,"December hero did not receive the ten King of the North quanta.");
                CampaignPlayerCheck.Click("CalendarDone"); yield return CampaignPlayerCheck.AwaitButton("CalendarDay"+day);
            }
            yield return CampaignPlayerCheck.AwaitButton("CalendarStreakClaim"); CampaignPlayerCheck.Click("CalendarStreakClaim");
            yield return CampaignPlayerCheck.AwaitButton("CalendarTakeStreak"); CampaignPlayerCheck.Click("CalendarTakeStreak"); yield return CampaignPlayerCheck.AwaitButton("CalendarDone");
            var result=core.Saved().loginCalendar.streakPrizes.Single();
            CampaignPlayerCheck.Require(result.Claimed,"Ten genuine dated visits did not produce a legendary chest.");
            yield return new WaitForEndOfFrame(); core.Capture("login-calendar-windows-streak.png");
            string loot=JsonUtility.ToJson(result);
            var check=ProfileStores.OpenProgress(CampaignCatalog.Load(),core.folder);
            CampaignPlayerCheck.Require(JsonUtility.ToJson(check.LoginCalendarProgress.ClaimCalendarStreak(result.day))==loot,"The streak claim rerolled.");
            CampaignPlayerCheck.Click("CalendarDone"); yield return CampaignPlayerCheck.AwaitButton("CalendarDay1");
            CampaignPlayerCheck.loginCalendarTestTime=CalendarDate(2026,12,12);
            yield return CampaignArenaCheck.ArenaWait(()=>core.Saved().loginCalendar.visits==11,10);
            CampaignPlayerCheck.Require(core.Saved().loginCalendar.streak==1,"Missed date did not reset the streak.");
            CampaignPlayerCheck.loginCalendarTestTime=CalendarDate(2027,1,1);
            yield return CampaignArenaCheck.ArenaWait(()=>core.Saved().loginCalendar.monthKey==202701,10);
            CampaignPlayerCheck.Click("CalendarDay1"); yield return CampaignPlayerCheck.AwaitButton("CalendarDone");
            var fallback=core.Saved().loginCalendar.gifts.Last();
            CampaignPlayerCheck.Require(fallback.visit==1 && fallback.rewards.Single().itemId==218 && fallback.rewards.Single().amount==1 &&
                core.Saved().signs.Sum(s=>s.count)==100 && core.Saved().loginCalendar.streakPrizes.Single().Claimed,"Published wildcard month or old receipts.");
            yield return new WaitForEndOfFrame(); core.Capture("login-calendar-windows-january.png");
            File.WriteAllText(Path.Combine(core.folder,"login-calendar-native.txt"),
                "Windows UI: December 2026, 5×20 signs; pair 22112 and 2×5 quanta (second selection after process restart); "+
                "40 energy; 25 crystals; 10×1030; 10-day legendary reward "+loot+
                "; skipped date reset streak; January 2027 source fallback #218.\n");
        }
    }
}
#endif
