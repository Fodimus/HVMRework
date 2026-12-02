#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.IO;
using System.Linq;
using System.Reflection;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Online;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        const int LoanUnit=4;
        const long LoanStartingGold=500000;

        void PrepareCampaignLoan()
        {
            if(File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            var catalog=CampaignCatalog.Load();
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.teamLevel=p.teamRewardClaimedThrough=p.teamRewardEarnedThrough=18;
                p.introductoryBattleWon=true; p.sideIntroductionLinesRead=2;
                p.completedStages.Add(1); p.RecordStageStars(1,3); p.claimedCampaignQuests.Add(40001);
                foreach(var hero in p.heroes) hero.level=18;
                p.Hero(1).equipment=new[]{102}; p.coins=LoanStartingGold;
                p.landingMap=checkMode.StartsWith("campaign-loan-owner")?LandingMap.City:LandingMap.Chapter;
                p.mapChapter=p.mapDifficulty=1;
            });
        }

        IEnumerator CampaignLoanScenario()
        {
            if(checkMode.StartsWith("campaign-loan-owner")) {yield return CampaignLoanMail(); yield break;}
            if(checkMode=="campaign-loan-resume") {yield return ResumeLoanFight(); yield break;}
            yield return PressVisibleWindowButton("Stage1");
            yield return PressVisibleWindowButton("EpisodeSelectSquad");
            if(checkMode=="campaign-loan-pending")
            {
                var client=new LocalGuildClient(folder, BattleArena.Infrastructure.ServiceConnections.Local());
                var identity=client.Me(); yield return new WaitUntil(()=>identity.IsCompleted);
                var list=client.CampaignMercenaryOffers(identity.Result.guildId,Saved().teamLevel);
                yield return new WaitUntil(()=>list.IsCompleted);
                var offer=list.Result.offers.Single(a=>a.available && a.hero.unitId==LoanUnit);
                var wallet=ProfileStores.OpenProgress(CampaignCatalog.Load(),folder);
                var order=wallet.ReserveCampaignHire(identity.Result.id,offer);
                var payment=client.HireCampaignMercenary(order.guildId,order.postingId,order.requestId,order.teamLevel,order.price);
                yield return new WaitUntil(()=>payment.IsCompleted);
                Require(payment.Result.requestId==order.requestId && Saved().PendingCampaignHire!=null &&
                    Saved().ActiveCampaignHire==null && Saved().coins==LoanStartingGold-offer.price,"Lost-reply setup");
                yield break;
            }
            if(checkMode=="campaign-loan-buy")
            {
                yield return PressVisibleWindowButton("CampaignHire");
                yield return PressVisibleWindowButton("HireAlly0");
                yield return PressVisibleWindowButton("ChooseHireAlly");
                yield return PressVisibleWindowButton("ConfirmCampaignHire");
            }
            yield return AwaitButton("RemoveHero-"+LoanUnit);
            Require(GameObject.Find("HireCoin")?.GetComponent<RawImage>()?.texture?.name=="Coin","Hired portrait is missing its original coin");
            var charged=Saved();
            Require(charged.ActiveCampaignHire?.hero.unitId==LoanUnit && charged.ActiveCampaignHire.hero.level==12 &&
                charged.FieldsMercenary && charged.PendingCampaignHire==null && charged.Hero(LoanUnit)==null,"Missing selected rental");
            var online=new LocalGuildClient(folder, BattleArena.Infrastructure.ServiceConnections.Local());
            var me=online.Me(); yield return new WaitUntil(()=>me.IsCompleted);
            var quotes=online.CampaignMercenaryOffers(me.Result.guildId,charged.teamLevel);
            yield return new WaitUntil(()=>quotes.IsCompleted);
            var paid=quotes.Result.offers.Single(row=>row.hero.unitId==LoanUnit);
            Require(!paid.available && charged.coins==LoanStartingGold-paid.price && paid.price>0,"Daily gate or quoted payment mismatch");
            yield return PressVisibleWindowButton("RemoveHero-"+LoanUnit);
            Require(!Saved().FieldsMercenary && Saved().ActiveCampaignHire!=null,"Removing from squad discarded the loan");
            yield return PressVisibleWindowButton("Hero-"+LoanUnit);
            Require(Saved().FieldsMercenary && Saved().coins==charged.coins,"Reselecting contract charged again");
            if(checkMode=="campaign-loan-recover") yield break;
            yield return new WaitForSecondsRealtime(.35f);
            yield return new WaitForEndOfFrame(); Capture("hired-squad.png");
            yield return PressVisibleWindowButton("StartBattle");
            var fighting=Saved();
            Require(fighting.attempt.HasHiredHero && fighting.attempt.team.Length==4 && fighting.attempt.team.Contains(LoanUnit) &&
                fighting.ActiveCampaignHire==null && !fighting.team.Contains(LoanUnit) && fighting.energy==27,"Loan was not consumed by exactly one battle");
            File.WriteAllText(Path.Combine(folder,"hired-battle-token.txt"),fighting.attempt.token);
        }

        IEnumerator ResumeLoanFight()
        {
            var before=Saved();
            Require(before.attempt.token==File.ReadAllText(Path.Combine(folder,"hired-battle-token.txt")) &&
                before.attempt.HasHiredHero && before.energy==27,"Interrupted rental was not restored");
            var game=UnityEngine.Object.FindFirstObjectByType<CampaignGame>();
            var battle=(BattleSession)typeof(CampaignGame).GetField("battle",BindingFlags.Instance|BindingFlags.NonPublic).GetValue(game);
            Require(battle.Heroes.Single(h=>h.UnitId==LoanUnit).Level==12,"Rental did not use the owner's saved level");
            yield return AwaitButton("EpisodePause");
            var badge=GameObject.Find("Ultimate"+LoanUnit)?.transform.Find("HireCoin")?.GetComponent<RawImage>();
            Require(badge && badge.texture?.name=="Coin","Battle HUD lost the ally marker");
            yield return PressVisibleWindowButton("EpisodePause");
            var pause=GameObject.Find("EpisodePauseWindow");
            Require(pause && pause.GetComponentsInChildren<RawImage>().Count(i=>i.name=="HireCoin" && i.texture?.name=="Coin")==1,
                "Pause did not distinguish the rented hero");
            yield return PressVisibleWindowButton("EpisodeResume");
            battle.AutoPartyUltimates=true;
            Time.timeScale=6;
            float deadline=Time.realtimeSinceStartup+65;
            while(Time.realtimeSinceStartup<deadline && !ButtonNamed("Next") && !ButtonNamed("Retry"))
            {
                if(ButtonNamed("EpisodeDialogNext")) Click("EpisodeDialogNext");
                yield return null;
            }
            Time.timeScale=1;
            Require(ButtonNamed("Next") && battle.Status==BattleStatus.Victory && !CampaignProgress.Pending(Saved()) &&
                Saved().ActiveCampaignHire==null && Saved().Hero(LoanUnit)==null,"Hired combatant failed to finish a campaign battle");
            var view=ButtonNamed("Next").transform.parent;
            Require(view.GetComponentsInChildren<RawImage>().Any(i=>i.name=="Portrait-"+LoanUnit) &&
                view.GetComponentsInChildren<Text>().Count(t=>t.name=="HeroExperience")==3,"Victory awarded the rented hero experience or omitted his portrait");
            yield return new WaitForSecondsRealtime(.45f);
            yield return new WaitForEndOfFrame(); Capture("hired-victory.png");
            yield return PressVisibleWindowButton("Next");
            yield return PressVisibleWindowButton("Stage1");
            yield return PressVisibleWindowButton("EpisodeSelectSquad");
            Require(!ButtonNamed("Hero-"+LoanUnit) && Saved().energy==27,"Replay retained a spent mercenary");
        }

        IEnumerator CampaignLoanMail()
        {
            var client=new LocalGuildClient(folder, BattleArena.Infrastructure.ServiceConnections.Local());
            var inbox=client.CampaignMercenaryRewards(); yield return new WaitUntil(()=>inbox.IsCompleted);
            var mail=inbox.Result.rewards.Single(r=>r.unitId==LoanUnit);
            if(checkMode=="campaign-loan-owner-pending")
            {
                var wallet=ProfileStores.OpenProgress(CampaignCatalog.Load(),folder);
                wallet.RememberHireMail(inbox.Result.rewards);
                Require(wallet.ReserveHireRoyalty(mail.requestId),"Cannot reserve owner mail");
                var ack=client.ClaimCampaignMercenaryReward(mail.requestId);
                yield return new WaitUntil(()=>ack.IsCompleted);
                Require(ack.Result.claimedAt>0 && Saved().pendingHireRoyaltyRequestId==mail.requestId &&
                    Saved().coins==LoanStartingGold,"Lost owner reply setup");
                yield break;
            }
            if(checkMode=="campaign-loan-owner-recover")
            {
                float deadline=Time.realtimeSinceStartup+15;
                yield return new WaitUntil(()=>Saved().coins==LoanStartingGold+mail.gold || Time.realtimeSinceStartup>=deadline);
            }
            yield return PressVisibleWindowButton("CityMail");
            yield return PressVisibleWindowButton("MailTab");
            if(checkMode=="campaign-loan-owner")
            {
                yield return PressVisibleWindowButton("SelectLetterHire-"+mail.requestId);
                yield return new WaitForSecondsRealtime(.3f);
                yield return new WaitForEndOfFrame(); Capture("hired-owner-mail.png");
                yield return PressVisibleWindowButton("TakeLetterHire-"+mail.requestId);
                float until=Time.realtimeSinceStartup+15;
                yield return new WaitUntil(()=>Saved().coins>LoanStartingGold || Time.realtimeSinceStartup>=until);
            }
            Require(Saved().coins==LoanStartingGold+mail.gold && mail.gold>0 &&
                Saved().collectedHireRoyalties.Count(k=>k==mail.requestId)==1 &&
                !ButtonNamed("TakeLetterHire-"+mail.requestId),"Owner reward differed from receipt or remained claimable");
            yield return PressVisibleWindowButton("Back");
            yield return AwaitButton("CityMail");
        }
    }
}
#endif
