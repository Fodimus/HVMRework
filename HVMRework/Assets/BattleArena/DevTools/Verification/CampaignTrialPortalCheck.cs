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
    public sealed partial class CampaignPlayerCheck
    {
        void SetIslandVerificationCalendar()
        {
            if (checkMode.StartsWith("trial-portal",System.StringComparison.Ordinal) ||
                checkMode.StartsWith("daily-trials",System.StringComparison.Ordinal) ||
                checkMode.StartsWith("island-catalog",System.StringComparison.Ordinal) ||
                checkMode.StartsWith("portal-",System.StringComparison.Ordinal))
                Portals.IslandRules.UseVerificationDay(20786);
        }
        void PrepareTrialCheck()
        {
            if(File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            var c=CampaignCatalog.Load(); var store=ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(c,30, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>
            {
                p.teamLevel=checkMode switch { "trial-portal-locked"=>24, "trial-portal-city"=>25, _=>160 };
                p.coins=1000;
                if(checkMode=="trial-portal-city") p.landingMap=LandingMap.City;
                p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=p.teamLevel;
                if(p.teamLevel<160) return;
                foreach(int id in new[]{4,39}) if(p.Hero(id)==null) p.heroes.Add(new HeroProgress{unitId=id});
                foreach(var h in p.heroes) {h.level=160;h.rank=12;h.stars=7;}
                p.SetTeam(new[]{1,2,45,4,39});
            });
        }

        IEnumerator TrialPortalScenario()
        {
            bool resume=checkMode=="trial-portal-resume";
            var start=Saved();
            if(checkMode=="trial-portal-city")
            {
                yield return AwaitButton("CityBuilding14");
                Require(start.teamLevel==25 && start.landingMap==LandingMap.City,"Expected a level 25 city profile");
                Click("CityWest");
                yield return new WaitForEndOfFrame();
                Capture("trials-city-building.png");
                Click("CityBuilding14");
                yield return AwaitButton("TrialStart20003");
                Click("TrialSelect20005");
                yield return AwaitButton("TrialStart20005");
                Require(ButtonNamed("TrialSelect20004") && !ButtonNamed("TrialStart21005"),"City opened the wrong trial or tier");
                yield return new WaitForEndOfFrame();
                Capture("trials-from-city.png");
                Click("Back");
                yield return AwaitButton("CityBuilding14");
                Require(Saved().landingMap==LandingMap.City && !ButtonNamed("TrialSelect20005") &&
                    !CampaignProgress.Pending(Saved()),"Trials failed to return to their city entry");
                yield break;
            }
            if(!resume)
            {
                yield return AwaitButton("Activities"); Click("Activities");
                yield return AwaitButton("TrialPortal"); Click("TrialPortal");
                yield return AwaitButton("TrialSelect20003");
                Require(ButtonNamed("TrialSelect20004") && ButtonNamed("TrialSelect20005"),"Missing a trial island");
                if(checkMode=="trial-portal-locked")
                {
                    Require(start.teamLevel==24 && !ButtonNamed("TrialStart20003"),"Level 24 entered the trial");
                    Capture("trials-locked.png"); yield break;
                }
                if(checkMode=="trial-portal-restore")
                {
                    Require(!CampaignProgress.Pending(start) && start.TrialRecord(20003)?.victories==3 &&
                        start.TrialRecord(20003).bestTier==2 && start.TrialRecord(20004)?.victories==1 &&
                        start.TrialRecord(20005)?.victories==1 && start.GetItemCount(273)>=3 && start.GetItemCount(273)<=4 && start.GetItemCount(285)==1 &&
                        start.GetItemCount(274)==1 && start.GetItemCount(272)==1,"Persisted island records / inventory");
                    Click("TrialTier21103"); yield return AwaitButton("TrialStart21103");
                    Require(ButtonNamed("TrialStart21103"),"Tier III was not restored");
                    Capture("trials-restored.png"); yield break;
                }
                Click("TrialTier21003"); yield return null;
                Require(!ButtonNamed("TrialStart21003"),"Tier II available early");
                Click("TrialTier20003"); yield return AwaitButton("TrialStart20003");
                Capture("trials-islands.png");
            }
            var route=resume || checkMode=="trial-portal-enter"?new[]{20005}:new[]{20003,21003,20003,20004,20005};
            foreach(int id in route)
            {
                int node=20000+id%1000;
                var before=Saved();
                if(!resume)
                {
                    Click("TrialSelect"+node); yield return AwaitButton("TrialTier"+id);
                    Click("TrialTier"+id); yield return AwaitButton("TrialStart"+id); Click("TrialStart"+id);
                    yield return AwaitButton("StartBattle"); Click("StartBattle");
                }
                yield return ArenaWait(()=>GameObject.Find("Enemy0"),15);
                var pending=Saved().attempt;
                Require(pending?.Kind==StageAttemptKind.TrialPortal && pending.stageId==id && pending.team.SequenceEqual(start.team) &&
                    pending.energyPaid==0 && (!resume || pending.token==start.attempt.token),"Unstable trial ticket");
                if(checkMode=="trial-portal-enter"){Capture("trials-pending.png");yield break;}
                if(before.TrialRecord(node)==null) Capture("trials-battle-"+node+".png");
                yield return PlayTrialBattle(start.team);
                var after=Saved();
                var previous=before.TrialRecord(node);
                var rule=Portals.IslandRules.Get(id).stage;
                Require(ButtonNamed("Campaign") && !CampaignProgress.Pending(after) &&
                    after.TrialRecord(node)?.victories==(previous?.victories??0)+1 &&
                    rule.Rewards.All(r=>after.GetItemCount(r.ItemId)-before.GetItemCount(r.ItemId)>=r.Min &&
                        after.GetItemCount(r.ItemId)-before.GetItemCount(r.ItemId)<=r.Max) && after.coins==before.coins &&
                    after.completedStages.Count==0,"Wrong trial outcome / duplicate inventory credit " + id);
                if(id==21003) Capture("trials-tier-2-reward.png");
                Click("Campaign"); yield return AwaitButton("TrialSelect"+node);
            }
        }

        static IEnumerator PlayTrialBattle(int[] team)
        {
            float deadline=Time.realtimeSinceStartup+130;
            Time.timeScale=5;
            try
            {
                while(!ButtonNamed("Campaign") && Time.realtimeSinceStartup<deadline)
                {
                    foreach(int member in team) if(ButtonNamed("Ultimate"+member)) Click("Ultimate"+member);
                    yield return null;
                }
            }
            finally { Time.timeScale=1; }
        }

        IEnumerator IslandCatalogScenario()
        {
            yield return AwaitButton("Activities"); Click("Activities");
            yield return AwaitButton("TimePortal"); Click("TimePortal");
            yield return AwaitButton("PortalAhead1020001");
            var rule=Portals.IslandRules.Get(20001).island;
            if (checkMode=="island-catalog")
            {
                for(int i=0;i<10;i++) {Click("PortalAhead1020001");yield return null;}
                Click("PortalNext20001"); yield return null;
                Require(!ButtonNamed("PortalNext20001") && !ButtonNamed("PortalSquad103001"),"Tier 102 unlock and pagination");
                Capture("islands-well-102.png");
                for(int i=0;i<11;i++) {Click("PortalBack1020001");yield return null;}
                for(int tier=1;tier<=2;tier++)
                {
                    var s=rule.Stages[tier-1];
                    if(tier==2) {Click("PortalNext20001");yield return null;}
                    yield return AwaitButton("PortalSquad"+s.Id);Click("PortalSquad"+s.Id);
                    yield return AwaitButton("StartBattle");Click("StartBattle");
                    yield return ArenaWait(()=>GameObject.Find("Enemy0"),15);
                    Require(Saved().attempt.stageId==s.Id && Saved().attempt.islandRulesVersion==1,"Wrong published battle");
                    yield return PlayTrialBattle(Saved().team);
                    Require(ButtonNamed("Campaign") && Saved().IslandVisit(rule,BattleArena.Portals.IslandRules.DayAt(BattleArena.Infrastructure.ProfileStores.Now)).bestTier==tier,"Portal tier victory");
                    if(tier==2) Capture("islands-well-2-rewards.png");
                    Click("Campaign");yield return AwaitButton("PortalNext20001");
                }
            }
            var p=Saved();
            Require(p.IslandVisit(rule,BattleArena.Portals.IslandRules.DayAt(BattleArena.Infrastructure.ProfileStores.Now)).bestTier==2 &&
                CampaignProgress.IslandAttemptsLeft(p,rule,BattleArena.Portals.IslandRules.DayAt(BattleArena.Infrastructure.ProfileStores.Now))==0 &&
                p.GetItemCount(169)>=20 && p.GetItemCount(169)<=24 && p.GetItemCount(218)>=7 &&
                p.GetItemCount(218)<=12 && p.GetItemCount(290)==1 && p.teamExperience==14 && p.energy==30 &&
                !ButtonNamed("PortalSquad21001") && !CampaignProgress.Pending(p),"Well tiers/limited attempts/native wallet after reopen");
            Capture(checkMode+"-complete.png");
        }

        IEnumerator DailyTrialQuestScenario()
        {
            yield return AwaitButton("Quests"); Click("Quests");
            yield return AwaitButton("DailyQuestTab"); Click("DailyQuestTab");
            yield return AwaitButton("PermanentQuestTab");
            var questIds=new[]{23,24,25,26,27};
            var islandIds=new[]{20001,20002,20005,20003,20004};
            var itemIds=new[]{169,371,272,273,274};
            var minimums=new[]{10,4,1,1,1};
            var maximums=new[]{12,5,1,1,1};
            var original=Saved();
            if(checkMode=="daily-trials")
            {
                for(int index=0;index<questIds.Length;index++)
                {
                    int id=questIds[index], island=islandIds[index];
                    bool timePortal=id==23 || id==24;
                    GameObject.Find("QuestList").GetComponent<ScrollRect>().verticalNormalizedPosition=timePortal ? .45f : 0f;
                    yield return new WaitForEndOfFrame();
                    Require(DailyRequirement(id).Contains("0/1") && !ButtonNamed("ClaimQuest"+id) &&
                        GameObject.Find("Quest"+id).transform.Find("Reward").GetComponent<Text>().text.Contains(
                            timePortal ? "60 опыта команды" : "40 опыта команды"),
                        "Missing trial objective or level 160 reward");
                    if(index==2) Capture("daily-trials-objectives.png");
                    Click("GoToTrialQuest"+id);
                    string entry=timePortal ? "StartBattle" : "TrialStart"+island;
                    yield return AwaitButton(entry);
                    if(index==0 || index==2)
                    {
                        Click("Back"); yield return AwaitButton("GoToTrialQuest"+id);
                        Click("GoToTrialQuest"+id); yield return AwaitButton(entry);
                    }
                    if(!timePortal) {Click(entry); yield return AwaitButton("StartBattle");}
                    Click("StartBattle");
                    yield return ArenaWait(()=>GameObject.Find("Enemy0"),15);
                    Require(Saved().attempt.stageId==island,"Journal opened another island");
                    yield return PlayTrialBattle(original.team);
                    Require(ButtonNamed("Campaign") && Saved().GetItemCount(itemIds[index])>=minimums[index] && Saved().GetItemCount(itemIds[index])<=maximums[index],"Missing island victory or equipment");
                    Click("Campaign"); yield return AwaitButton("ClaimQuest"+id);
                    Require(DailyRequirement(id).Contains("1/1") && Saved().coins==1000+14000*index,"Premature daily payout");
                    if(index==2) {yield return new WaitForEndOfFrame(); Capture("daily-trials-claim.png");}
                    Click("ClaimQuest"+id); yield return null;
                    Require(DailyRequirement(id)=="Награда получена" && !ButtonNamed("ClaimQuest"+id),"Repeatable daily claim");
                }
            }
            var final=Saved();
            Require(final.coins==71000 && final.teamExperience==263 && final.energy==30 &&
                questIds.All(id=>DailyRequirement(id)=="Награда получена" && !ButtonNamed("ClaimQuest"+id) && final.dailyQuests.Progress(id)==1) &&
                final.dailyQuests.claimed.OrderBy(id=>id).SequenceEqual(questIds) &&
                itemIds.Select((id,i)=>final.GetItemCount(id)>=minimums[i] && final.GetItemCount(id)<=maximums[i]).All(v=>v) &&
                final.GetItemCount(218)>=2 && final.GetItemCount(218)<=4 &&
                islandIds.Skip(2).All(i=>final.TrialRecord(i)?.victories==1) &&
                islandIds.Take(2).All(i=>final.portalIslands.Find(p=>p.islandId==i)?.totalWins==1),"Restored island awards or inventory");
            GameObject.Find("QuestList").GetComponent<ScrollRect>().verticalNormalizedPosition=0;
            yield return new WaitForEndOfFrame();
            Capture(checkMode+"-complete.png");
        }
    }
}
#endif
