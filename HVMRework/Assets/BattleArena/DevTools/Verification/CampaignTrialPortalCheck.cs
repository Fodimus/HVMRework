#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignTrialPortalCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignTrialPortalCheck(CampaignPlayerCheck core) => this.core = core;
        internal void SetIslandVerificationCalendar()
        {
            if (core.checkMode.StartsWith("trial-portal",System.StringComparison.Ordinal) ||
                core.checkMode.StartsWith("daily-trials",System.StringComparison.Ordinal) ||
                core.checkMode.StartsWith("island-catalog",System.StringComparison.Ordinal) ||
                core.checkMode.StartsWith("portal-",System.StringComparison.Ordinal))
                Portals.IslandRules.UseVerificationDay(20786);
        }
        internal void PrepareTrialCheck()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var c=CampaignCatalog.Load(); var store=ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(c,30, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>
            {
                p.teamLevel=core.checkMode switch { "trial-portal-locked"=>24, "trial-portal-city"=>25, _=>160 };
                p.coins=1000;
                if(core.checkMode=="trial-portal-city") p.landingMap=LandingMap.City;
                p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=p.teamLevel;
                if(p.teamLevel<160) return;
                foreach(int id in new[]{4,39}) if(p.Hero(id)==null) p.heroes.Add(new HeroProgress{unitId=id});
                foreach(var h in p.heroes) {h.level=160;h.rank=12;h.stars=7;}
                p.SetTeam(new[]{1,2,45,4,39});
            });
        }

        internal IEnumerator TrialPortalScenario()
        {
            bool resume=core.checkMode=="trial-portal-resume";
            var start=core.Saved();
            if(core.checkMode=="trial-portal-city")
            {
                yield return CampaignPlayerCheck.AwaitButton("CityBuilding14");
                CampaignPlayerCheck.Require(start.teamLevel==25 && start.landingMap==LandingMap.City,"Expected a level 25 city profile");
                CampaignPlayerCheck.Click("CityWest");
                yield return new WaitForEndOfFrame();
                core.Capture("trials-city-building.png");
                CampaignPlayerCheck.Click("CityBuilding14");
                yield return CampaignPlayerCheck.AwaitButton("TrialStart20003");
                CampaignPlayerCheck.Click("TrialSelect20005");
                yield return CampaignPlayerCheck.AwaitButton("TrialStart20005");
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("TrialSelect20004") && !CampaignPlayerCheck.ButtonNamed("TrialStart21005"),"City opened the wrong trial or tier");
                yield return new WaitForEndOfFrame();
                core.Capture("trials-from-city.png");
                CampaignPlayerCheck.Click("Back");
                yield return CampaignPlayerCheck.AwaitButton("CityBuilding14");
                CampaignPlayerCheck.Require(core.Saved().landingMap==LandingMap.City && !CampaignPlayerCheck.ButtonNamed("TrialSelect20005") &&
                    !CampaignProgress.Pending(core.Saved()),"Trials failed to return to their city entry");
                yield break;
            }
            if(!resume)
            {
                yield return CampaignPlayerCheck.AwaitButton("Activities"); CampaignPlayerCheck.Click("Activities");
                yield return CampaignPlayerCheck.AwaitButton("TrialPortal"); CampaignPlayerCheck.Click("TrialPortal");
                yield return CampaignPlayerCheck.AwaitButton("TrialSelect20003");
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("TrialSelect20004") && CampaignPlayerCheck.ButtonNamed("TrialSelect20005"),"Missing a trial island");
                if(core.checkMode=="trial-portal-locked")
                {
                    CampaignPlayerCheck.Require(start.teamLevel==24 && !CampaignPlayerCheck.ButtonNamed("TrialStart20003"),"Level 24 entered the trial");
                    core.Capture("trials-locked.png"); yield break;
                }
                if(core.checkMode=="trial-portal-restore")
                {
                    CampaignPlayerCheck.Require(!CampaignProgress.Pending(start) && start.TrialPortalProgressComponent.TrialRecord(20003)?.victories==3 &&
                        start.TrialPortalProgressComponent.TrialRecord(20003).bestTier==2 && start.TrialPortalProgressComponent.TrialRecord(20004)?.victories==1 &&
                        start.TrialPortalProgressComponent.TrialRecord(20005)?.victories==1 && start.GetItemCount(273)>=3 && start.GetItemCount(273)<=4 && start.GetItemCount(285)==1 &&
                        start.GetItemCount(274)==1 && start.GetItemCount(272)==1,"Persisted island records / inventory");
                    CampaignPlayerCheck.Click("TrialTier21103"); yield return CampaignPlayerCheck.AwaitButton("TrialStart21103");
                    CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("TrialStart21103"),"Tier III was not restored");
                    core.Capture("trials-restored.png"); yield break;
                }
                CampaignPlayerCheck.Click("TrialTier21003"); yield return null;
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("TrialStart21003"),"Tier II available early");
                CampaignPlayerCheck.Click("TrialTier20003"); yield return CampaignPlayerCheck.AwaitButton("TrialStart20003");
                core.Capture("trials-islands.png");
            }
            var route=resume || core.checkMode=="trial-portal-enter"?new[]{20005}:new[]{20003,21003,20003,20004,20005};
            foreach(int id in route)
            {
                int node=20000+id%1000;
                var before=core.Saved();
                if(!resume)
                {
                    CampaignPlayerCheck.Click("TrialSelect"+node); yield return CampaignPlayerCheck.AwaitButton("TrialTier"+id);
                    CampaignPlayerCheck.Click("TrialTier"+id); yield return CampaignPlayerCheck.AwaitButton("TrialStart"+id); CampaignPlayerCheck.Click("TrialStart"+id);
                    yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
                }
                yield return CampaignArenaCheck.ArenaWait(()=>GameObject.Find("Enemy0"),15);
                var pending=core.Saved().attempt;
                CampaignPlayerCheck.Require(pending?.Kind==StageAttemptKind.TrialPortal && pending.stageId==id && pending.team.SequenceEqual(start.team) &&
                    pending.energyPaid==0 && (!resume || pending.token==start.attempt.token),"Unstable trial ticket");
                if(core.checkMode=="trial-portal-enter"){core.Capture("trials-pending.png");yield break;}
                if(before.TrialPortalProgressComponent.TrialRecord(node)==null) core.Capture("trials-battle-"+node+".png");
                yield return PlayTrialBattle(start.team);
                var after=core.Saved();
                var previous=before.TrialPortalProgressComponent.TrialRecord(node);
                var rule=Portals.IslandRules.Get(id).stage;
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Campaign") && !CampaignProgress.Pending(after) &&
                    after.TrialPortalProgressComponent.TrialRecord(node)?.victories==(previous?.victories??0)+1 &&
                    rule.Rewards.All(r=>after.GetItemCount(r.ItemId)-before.GetItemCount(r.ItemId)>=r.Min &&
                        after.GetItemCount(r.ItemId)-before.GetItemCount(r.ItemId)<=r.Max) && after.coins==before.coins &&
                    after.completedStages.Count==0,"Wrong trial outcome / duplicate inventory credit " + id);
                if(id==21003) core.Capture("trials-tier-2-reward.png");
                CampaignPlayerCheck.Click("Campaign"); yield return CampaignPlayerCheck.AwaitButton("TrialSelect"+node);
            }
        }

        internal 
        static IEnumerator PlayTrialBattle(int[] team)
        {
            float deadline=Time.realtimeSinceStartup+130;
            Time.timeScale=5;
            try
            {
                while(!CampaignPlayerCheck.ButtonNamed("Campaign") && Time.realtimeSinceStartup<deadline)
                {
                    foreach(int member in team) if(CampaignPlayerCheck.ButtonNamed("Ultimate"+member)) CampaignPlayerCheck.Click("Ultimate"+member);
                    yield return null;
                }
            }
            finally { Time.timeScale=1; }
        }

        internal IEnumerator IslandCatalogScenario()
        {
            yield return CampaignPlayerCheck.AwaitButton("Activities"); CampaignPlayerCheck.Click("Activities");
            yield return CampaignPlayerCheck.AwaitButton("TimePortal"); CampaignPlayerCheck.Click("TimePortal");
            yield return CampaignPlayerCheck.AwaitButton("PortalAhead1020001");
            var rule=Portals.IslandRules.Get(20001).island;
            if (core.checkMode=="island-catalog")
            {
                for(int i=0;i<10;i++) {CampaignPlayerCheck.Click("PortalAhead1020001");yield return null;}
                CampaignPlayerCheck.Click("PortalNext20001"); yield return null;
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("PortalNext20001") && !CampaignPlayerCheck.ButtonNamed("PortalSquad103001"),"Tier 102 unlock and pagination");
                core.Capture("islands-well-102.png");
                for(int i=0;i<11;i++) {CampaignPlayerCheck.Click("PortalBack1020001");yield return null;}
                for(int tier=1;tier<=2;tier++)
                {
                    var s=rule.Stages[tier-1];
                    if(tier==2) {CampaignPlayerCheck.Click("PortalNext20001");yield return null;}
                    yield return CampaignPlayerCheck.AwaitButton("PortalSquad"+s.Id);CampaignPlayerCheck.Click("PortalSquad"+s.Id);
                    yield return CampaignPlayerCheck.AwaitButton("StartBattle");CampaignPlayerCheck.Click("StartBattle");
                    yield return CampaignArenaCheck.ArenaWait(()=>GameObject.Find("Enemy0"),15);
                    CampaignPlayerCheck.Require(core.Saved().attempt.stageId==s.Id && core.Saved().attempt.islandRulesVersion==1,"Wrong published battle");
                    yield return PlayTrialBattle(core.Saved().team);
                    CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Campaign") && core.Saved().IslandJourneyComponent.IslandVisit(rule,BattleArena.Portals.IslandRules.DayAt(BattleArena.Infrastructure.ProfileStores.Now)).bestTier==tier,"Portal tier victory");
                    if(tier==2) core.Capture("islands-well-2-rewards.png");
                    CampaignPlayerCheck.Click("Campaign");yield return CampaignPlayerCheck.AwaitButton("PortalNext20001");
                }
            }
            var p=core.Saved();
            CampaignPlayerCheck.Require(p.IslandJourneyComponent.IslandVisit(rule,BattleArena.Portals.IslandRules.DayAt(BattleArena.Infrastructure.ProfileStores.Now)).bestTier==2 &&
                global::BattleArena.Progression.IslandJourney.IslandAttemptsLeft(p,rule,BattleArena.Portals.IslandRules.DayAt(BattleArena.Infrastructure.ProfileStores.Now))==0 &&
                p.GetItemCount(169)>=20 && p.GetItemCount(169)<=24 && p.GetItemCount(218)>=7 &&
                p.GetItemCount(218)<=12 && p.GetItemCount(290)==1 && p.teamExperience==14 && p.energy==30 &&
                !CampaignPlayerCheck.ButtonNamed("PortalSquad21001") && !CampaignProgress.Pending(p),"Well tiers/limited attempts/native wallet after reopen");
            core.Capture(core.checkMode+"-complete.png");
        }

        internal IEnumerator DailyTrialQuestScenario()
        {
            yield return CampaignPlayerCheck.AwaitButton("Quests"); CampaignPlayerCheck.Click("Quests");
            yield return CampaignPlayerCheck.AwaitButton("DailyQuestTab"); CampaignPlayerCheck.Click("DailyQuestTab");
            yield return CampaignPlayerCheck.AwaitButton("PermanentQuestTab");
            var questIds=new[]{23,24,25,26,27};
            var islandIds=new[]{20001,20002,20005,20003,20004};
            var itemIds=new[]{169,371,272,273,274};
            var minimums=new[]{10,4,1,1,1};
            var maximums=new[]{12,5,1,1,1};
            var original=core.Saved();
            if(core.checkMode=="daily-trials")
            {
                for(int index=0;index<questIds.Length;index++)
                {
                    int id=questIds[index], island=islandIds[index];
                    bool timePortal=id==23 || id==24;
                    GameObject.Find("QuestList").GetComponent<ScrollRect>().verticalNormalizedPosition=timePortal ? .45f : 0f;
                    yield return new WaitForEndOfFrame();
                    CampaignPlayerCheck.Require(CampaignDailyQuestCheck.DailyRequirement(id).Contains("0/1") && !CampaignPlayerCheck.ButtonNamed("ClaimQuest"+id) &&
                        GameObject.Find("Quest"+id).transform.Find("Reward").GetComponent<Text>().text.Contains(
                            timePortal ? "60 опыта команды" : "40 опыта команды"),
                        "Missing trial objective or level 160 reward");
                    if(index==2) core.Capture("daily-trials-objectives.png");
                    CampaignPlayerCheck.Click("GoToTrialQuest"+id);
                    string entry=timePortal ? "StartBattle" : "TrialStart"+island;
                    yield return CampaignPlayerCheck.AwaitButton(entry);
                    if(index==0 || index==2)
                    {
                        CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("GoToTrialQuest"+id);
                        CampaignPlayerCheck.Click("GoToTrialQuest"+id); yield return CampaignPlayerCheck.AwaitButton(entry);
                    }
                    if(!timePortal) {CampaignPlayerCheck.Click(entry); yield return CampaignPlayerCheck.AwaitButton("StartBattle");}
                    CampaignPlayerCheck.Click("StartBattle");
                    yield return CampaignArenaCheck.ArenaWait(()=>GameObject.Find("Enemy0"),15);
                    CampaignPlayerCheck.Require(core.Saved().attempt.stageId==island,"Journal opened another island");
                    yield return PlayTrialBattle(original.team);
                    CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Campaign") && core.Saved().GetItemCount(itemIds[index])>=minimums[index] && core.Saved().GetItemCount(itemIds[index])<=maximums[index],"Missing island victory or equipment");
                    CampaignPlayerCheck.Click("Campaign"); yield return CampaignPlayerCheck.AwaitButton("ClaimQuest"+id);
                    CampaignPlayerCheck.Require(CampaignDailyQuestCheck.DailyRequirement(id).Contains("1/1") && core.Saved().coins==1000+14000*index,"Premature daily payout");
                    if(index==2) {yield return new WaitForEndOfFrame(); core.Capture("daily-trials-claim.png");}
                    CampaignPlayerCheck.Click("ClaimQuest"+id); yield return null;
                    CampaignPlayerCheck.Require(CampaignDailyQuestCheck.DailyRequirement(id)=="Награда получена" && !CampaignPlayerCheck.ButtonNamed("ClaimQuest"+id),"Repeatable daily claim");
                }
            }
            var final=core.Saved();
            CampaignPlayerCheck.Require(final.coins==71000 && final.teamExperience==263 && final.energy==30 &&
                questIds.All(id=>CampaignDailyQuestCheck.DailyRequirement(id)=="Награда получена" && !CampaignPlayerCheck.ButtonNamed("ClaimQuest"+id) && final.dailyQuests.Progress(id)==1) &&
                final.dailyQuests.claimed.OrderBy(id=>id).SequenceEqual(questIds) &&
                itemIds.Select((id,i)=>final.GetItemCount(id)>=minimums[i] && final.GetItemCount(id)<=maximums[i]).All(v=>v) &&
                final.GetItemCount(218)>=2 && final.GetItemCount(218)<=4 &&
                islandIds.Skip(2).All(i=>final.TrialPortalProgressComponent.TrialRecord(i)?.victories==1) &&
                islandIds.Take(2).All(i=>final.portalIslands.Find(p=>p.islandId==i)?.totalWins==1),"Restored island awards or inventory");
            GameObject.Find("QuestList").GetComponent<ScrollRect>().verticalNormalizedPosition=0;
            yield return new WaitForEndOfFrame();
            core.Capture(core.checkMode+"-complete.png");
        }
    }
}
#endif
