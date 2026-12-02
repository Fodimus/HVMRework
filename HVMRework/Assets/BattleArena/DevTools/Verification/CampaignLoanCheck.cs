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
    internal sealed class CampaignLoanCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignLoanCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PrepareCampaignLoan()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var catalog=CampaignCatalog.Load();
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.teamLevel=p.teamRewardClaimedThrough=p.teamRewardEarnedThrough=18;
                p.introductoryBattleWon=true; p.sideIntroductionLinesRead=2;
                p.completedStages.Add(1); p.CampaignStageStars.RecordStageStars(1,3); p.claimedCampaignQuests.Add(40001);
                foreach(var hero in p.heroes) hero.level=18;
                p.Hero(1).equipment=new[]{102}; p.coins=CampaignPlayerCheck.LoanStartingGold;
                p.landingMap=core.checkMode.StartsWith("campaign-loan-owner")?LandingMap.City:LandingMap.Chapter;
                p.mapChapter=p.mapDifficulty=1;
            });
        }

        internal IEnumerator CampaignLoanScenario()
        {
            if(core.checkMode.StartsWith("campaign-loan-owner")) {yield return CampaignLoanMail(); yield break;}
            if(core.checkMode=="campaign-loan-resume") {yield return ResumeLoanFight(); yield break;}
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Stage1");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("EpisodeSelectSquad");
            if(core.checkMode=="campaign-loan-pending")
            {
                var client=new LocalGuildClient(core.folder, BattleArena.Infrastructure.ServiceConnections.Local());
                var identity=client.Me(); yield return new WaitUntil(()=>identity.IsCompleted);
                var list=client.CampaignMercenariesPart.CampaignMercenaryOffers(identity.Result.guildId,core.Saved().teamLevel);
                yield return new WaitUntil(()=>list.IsCompleted);
                var offer=list.Result.offers.Single(a=>a.available && a.hero.unitId==CampaignPlayerCheck.LoanUnit);
                var wallet=ProfileStores.OpenProgress(CampaignCatalog.Load(),core.folder);
                var order=wallet.CampaignMercenaryProgress.ReserveCampaignHire(identity.Result.id,offer);
                var payment=client.CampaignMercenariesPart.HireCampaignMercenary(order.guildId,order.postingId,order.requestId,order.teamLevel,order.price);
                yield return new WaitUntil(()=>payment.IsCompleted);
                CampaignPlayerCheck.Require(payment.Result.requestId==order.requestId && core.Saved().CampaignMercenaryProgressComponent.PendingCampaignHire!=null &&
                    core.Saved().CampaignMercenaryProgressComponent.ActiveCampaignHire==null && core.Saved().coins==CampaignPlayerCheck.LoanStartingGold-offer.price,"Lost-reply setup");
                yield break;
            }
            if(core.checkMode=="campaign-loan-buy")
            {
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CampaignHire");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HireAlly0");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ChooseHireAlly");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ConfirmCampaignHire");
            }
            yield return CampaignPlayerCheck.AwaitButton("RemoveHero-"+CampaignPlayerCheck.LoanUnit);
            CampaignPlayerCheck.Require(GameObject.Find("HireCoin")?.GetComponent<RawImage>()?.texture?.name=="Coin","Hired portrait is missing its original coin");
            var charged=core.Saved();
            CampaignPlayerCheck.Require(charged.CampaignMercenaryProgressComponent.ActiveCampaignHire?.hero.unitId==CampaignPlayerCheck.LoanUnit && charged.CampaignMercenaryProgressComponent.ActiveCampaignHire.hero.level==12 &&
                charged.CampaignMercenaryProgressComponent.FieldsMercenary && charged.CampaignMercenaryProgressComponent.PendingCampaignHire==null && charged.Hero(CampaignPlayerCheck.LoanUnit)==null,"Missing selected rental");
            var online=new LocalGuildClient(core.folder, BattleArena.Infrastructure.ServiceConnections.Local());
            var me=online.Me(); yield return new WaitUntil(()=>me.IsCompleted);
            var quotes=online.CampaignMercenariesPart.CampaignMercenaryOffers(me.Result.guildId,charged.teamLevel);
            yield return new WaitUntil(()=>quotes.IsCompleted);
            var paid=quotes.Result.offers.Single(row=>row.hero.unitId==CampaignPlayerCheck.LoanUnit);
            CampaignPlayerCheck.Require(!paid.available && charged.coins==CampaignPlayerCheck.LoanStartingGold-paid.price && paid.price>0,"Daily gate or quoted payment mismatch");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RemoveHero-"+CampaignPlayerCheck.LoanUnit);
            CampaignPlayerCheck.Require(!core.Saved().CampaignMercenaryProgressComponent.FieldsMercenary && core.Saved().CampaignMercenaryProgressComponent.ActiveCampaignHire!=null,"Removing from squad discarded the loan");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Hero-"+CampaignPlayerCheck.LoanUnit);
            CampaignPlayerCheck.Require(core.Saved().CampaignMercenaryProgressComponent.FieldsMercenary && core.Saved().coins==charged.coins,"Reselecting contract charged again");
            if(core.checkMode=="campaign-loan-recover") yield break;
            yield return new WaitForSecondsRealtime(.35f);
            yield return new WaitForEndOfFrame(); core.Capture("hired-squad.png");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("StartBattle");
            var fighting=core.Saved();
            CampaignPlayerCheck.Require(fighting.attempt.HasHiredHero && fighting.attempt.team.Length==4 && fighting.attempt.team.Contains(CampaignPlayerCheck.LoanUnit) &&
                fighting.CampaignMercenaryProgressComponent.ActiveCampaignHire==null && !fighting.team.Contains(CampaignPlayerCheck.LoanUnit) && fighting.energy==27,"Loan was not consumed by exactly one battle");
            File.WriteAllText(Path.Combine(core.folder,"hired-battle-token.txt"),fighting.attempt.token);
        }

        internal IEnumerator ResumeLoanFight()
        {
            var before=core.Saved();
            CampaignPlayerCheck.Require(before.attempt.token==File.ReadAllText(Path.Combine(core.folder,"hired-battle-token.txt")) &&
                before.attempt.HasHiredHero && before.energy==27,"Interrupted rental was not restored");
            var game=UnityEngine.Object.FindFirstObjectByType<CampaignScene>();
            var battle=(BattleSession)typeof(CampaignScene).GetField("battle",BindingFlags.Instance|BindingFlags.NonPublic).GetValue(game);
            CampaignPlayerCheck.Require(battle.Heroes.Single(h=>h.UnitId==CampaignPlayerCheck.LoanUnit).Level==12,"Rental did not use the owner's saved level");
            yield return CampaignPlayerCheck.AwaitButton("EpisodePause");
            var badge=GameObject.Find("Ultimate"+CampaignPlayerCheck.LoanUnit)?.transform.Find("HireCoin")?.GetComponent<RawImage>();
            CampaignPlayerCheck.Require(badge && badge.texture?.name=="Coin","Battle HUD lost the ally marker");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("EpisodePause");
            var pause=GameObject.Find("EpisodePauseWindow");
            CampaignPlayerCheck.Require(pause && pause.GetComponentsInChildren<RawImage>().Count(i=>i.name=="HireCoin" && i.texture?.name=="Coin")==1,
                "Pause did not distinguish the rented hero");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("EpisodeResume");
            battle.AutoPartyUltimates=true;
            Time.timeScale=6;
            float deadline=Time.realtimeSinceStartup+65;
            while(Time.realtimeSinceStartup<deadline && !CampaignPlayerCheck.ButtonNamed("Next") && !CampaignPlayerCheck.ButtonNamed("Retry"))
            {
                if(CampaignPlayerCheck.ButtonNamed("EpisodeDialogNext")) CampaignPlayerCheck.Click("EpisodeDialogNext");
                yield return null;
            }
            Time.timeScale=1;
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Next") && battle.Status==BattleStatus.Victory && !CampaignProgress.Pending(core.Saved()) &&
                core.Saved().CampaignMercenaryProgressComponent.ActiveCampaignHire==null && core.Saved().Hero(CampaignPlayerCheck.LoanUnit)==null,"Hired combatant failed to finish a campaign battle");
            var view=CampaignPlayerCheck.ButtonNamed("Next").transform.parent;
            CampaignPlayerCheck.Require(view.GetComponentsInChildren<RawImage>().Any(i=>i.name=="Portrait-"+CampaignPlayerCheck.LoanUnit) &&
                view.GetComponentsInChildren<Text>().Count(t=>t.name=="HeroExperience")==3,"Victory awarded the rented hero experience or omitted his portrait");
            yield return new WaitForSecondsRealtime(.45f);
            yield return new WaitForEndOfFrame(); core.Capture("hired-victory.png");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Next");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Stage1");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("EpisodeSelectSquad");
            CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("Hero-"+CampaignPlayerCheck.LoanUnit) && core.Saved().energy==27,"Replay retained a spent mercenary");
        }

        internal IEnumerator CampaignLoanMail()
        {
            var client=new LocalGuildClient(core.folder, BattleArena.Infrastructure.ServiceConnections.Local());
            var inbox=client.CampaignMercenariesPart.CampaignMercenaryRewards(); yield return new WaitUntil(()=>inbox.IsCompleted);
            var mail=inbox.Result.rewards.Single(r=>r.unitId==CampaignPlayerCheck.LoanUnit);
            if(core.checkMode=="campaign-loan-owner-pending")
            {
                var wallet=ProfileStores.OpenProgress(CampaignCatalog.Load(),core.folder);
                wallet.CampaignHireMailboxComponent.RememberHireMail(inbox.Result.rewards);
                CampaignPlayerCheck.Require(wallet.CampaignHireMailboxComponent.ReserveHireRoyalty(mail.requestId),"Cannot reserve owner mail");
                var ack=client.CampaignMercenariesPart.ClaimCampaignMercenaryReward(mail.requestId);
                yield return new WaitUntil(()=>ack.IsCompleted);
                CampaignPlayerCheck.Require(ack.Result.claimedAt>0 && core.Saved().pendingHireRoyaltyRequestId==mail.requestId &&
                    core.Saved().coins==CampaignPlayerCheck.LoanStartingGold,"Lost owner reply setup");
                yield break;
            }
            if(core.checkMode=="campaign-loan-owner-recover")
            {
                float deadline=Time.realtimeSinceStartup+15;
                yield return new WaitUntil(()=>core.Saved().coins==CampaignPlayerCheck.LoanStartingGold+mail.gold || Time.realtimeSinceStartup>=deadline);
            }
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CityMail");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("MailTab");
            if(core.checkMode=="campaign-loan-owner")
            {
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("SelectLetterHire-"+mail.requestId);
                yield return new WaitForSecondsRealtime(.3f);
                yield return new WaitForEndOfFrame(); core.Capture("hired-owner-mail.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("TakeLetterHire-"+mail.requestId);
                float until=Time.realtimeSinceStartup+15;
                yield return new WaitUntil(()=>core.Saved().coins>CampaignPlayerCheck.LoanStartingGold || Time.realtimeSinceStartup>=until);
            }
            CampaignPlayerCheck.Require(core.Saved().coins==CampaignPlayerCheck.LoanStartingGold+mail.gold && mail.gold>0 &&
                core.Saved().collectedHireRoyalties.Count(k=>k==mail.requestId)==1 &&
                !CampaignPlayerCheck.ButtonNamed("TakeLetterHire-"+mail.requestId),"Owner reward differed from receipt or remained claimable");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            yield return CampaignPlayerCheck.AwaitButton("CityMail");
        }
    }
}
#endif
