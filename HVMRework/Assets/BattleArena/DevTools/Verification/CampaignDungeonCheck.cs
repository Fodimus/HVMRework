#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Dungeon;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignDungeonCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignDungeonCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareDungeonCheck()
        {
            if (File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            if (core.checkMode!="dungeon-enter" && core.checkMode!="dungeon-locked" && core.checkMode!="dungeon-visits" &&
                core.checkMode!="dungeon-reset" && core.checkMode!="dungeon-leaders-new")
                throw new InvalidOperationException("Missing profile from the preceding dungeon run");
            var catalog=CampaignCatalog.Load();
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(catalog,61, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=core.checkMode=="dungeon-locked" ? 10 : 18;
                p.teamExperience=0; p.energy=61; p.gems=core.checkMode=="dungeon-reset" ? 100 : 10;
                p.introductoryBattleWon=true;
                p.landingMap=LandingMap.City;
                p.introQuests=new IntroQuestLedger { initialized=true, claimed=new System.Collections.Generic.List<int>{1} };
                foreach (var hero in p.heroes) hero.level=hero.unitId==1 ? 20 : hero.unitId==45 ? 5 : 4;
                p.Hero(1).equipment=new[]{102};
                p.Hero(1).trainedSkills.Add(new LearnedSkill {skillId=10,level=6});
                p.Hero(45).trainedSkills.Add(new LearnedSkill {skillId=450,level=4});
            });
        }

        internal IEnumerator DungeonPress(string button)
        {
            yield return CampaignPlayerCheck.AwaitButton(button);
            CampaignPlayerCheck.Click(button);
            yield return null;
        }

        internal IEnumerator DungeonPlayToResult(bool useUltimates=true)
        {
            float deadline=Time.realtimeSinceStartup+110;
            var participants=core.Saved().attempt.team;
            Time.timeScale=7;
            try
            {
                while (!CampaignPlayerCheck.ButtonNamed("DungeonResultContinue") && Time.realtimeSinceStartup<deadline)
                {
                    if (useUltimates)
                        foreach (int id in participants) if (CampaignPlayerCheck.ButtonNamed("Ultimate"+id)) CampaignPlayerCheck.Click("Ultimate"+id);
                    yield return null;
                }
            }
            finally { Time.timeScale=1; }
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("DungeonResultContinue"),"Dungeon battle did not settle");
        }

        internal IEnumerator DungeonScenario()
        {
            if (core.checkMode=="dungeon-visits" || core.checkMode=="dungeon-journal")
            {
                bool beforeBattles=core.checkMode=="dungeon-visits";
                var before=core.Saved();
                yield return DungeonPress("CityQuests"); yield return DungeonPress("DailyQuestTab");
                if (beforeBattles)
                {
                    yield return DungeonPress("GoToDailyQuest35"); yield return CampaignPlayerCheck.AwaitButton("DungeonGateOpen");
                    yield return DungeonPress("Back"); yield return CampaignPlayerCheck.AwaitButton("GoToDailyQuest35");
                }
                else
                {
                    yield return DungeonPress("ClaimQuest35");
                    CampaignPlayerCheck.Require(core.Saved().coins==before.coins+2000 && core.Saved().teamExperience==before.teamExperience+3 &&
                        !CampaignPlayerCheck.ButtonNamed("ClaimQuest35"),"Daily dungeon quest payment");
                    core.Capture("dungeon-daily-paid.png");
                }
                yield return DungeonPress("OpenIntroQuests"); yield return DungeonPress("IntroGroup2");
                if (beforeBattles)
                {
                    yield return DungeonPress("IntroVisit9"); yield return CampaignPlayerCheck.AwaitButton("DungeonGateOpen");
                    yield return DungeonPress("Back"); yield return CampaignPlayerCheck.AwaitButton("IntroVisit9");
                }
                else
                {
                    yield return DungeonPress("ClaimIntroQuest9");
                    var paid=core.Saved();
                    long gained=paid.teamExperience-before.teamExperience;
                    for (int level=before.teamLevel;level<paid.teamLevel;level++)
                    {
                        CampaignPlayerCheck.Require(CampaignCatalog.Load().TryGetTeamLevel(level,out var interval),"Unknown team XP threshold");
                        gained+=interval.ExperienceRequired;
                    }
                    CampaignPlayerCheck.Require(paid.coins==before.coins+7000 && gained==8 &&
                        paid.introQuests.claimed.Contains(9) && paid.introQuests.points==before.introQuests.points+20,
                        "Three completed dungeon fights should pay one introductory reward");
                    core.Capture("dungeon-intro-paid.png");
                }
                yield break;
            }
            if (core.checkMode=="dungeon-reopen")
            {
                var pending=core.Saved().attempt;
                yield return CampaignArenaCheck.ArenaWait(()=>GameObject.Find("Enemy0"),15);
                CampaignPlayerCheck.Require(pending.Kind==StageAttemptKind.Dungeon && core.Saved().energy==56,"Resuming charged energy twice");
                yield return DungeonPlayToResult();
                var p=core.Saved();
                var result=p.dungeon.lastBattle;
                CampaignPlayerCheck.Require(result.token==pending.token && result.victory && Math.Abs(result.damage-1980)<.02f &&
                    result.coins==10 && result.teamExperience==5 &&
                    p.dungeonCoins==10 && p.teamExperience==5 && !CampaignProgress.Pending(p),"First-floor settlement");
                core.Capture("dungeon-victory.png");
                yield return DungeonPress("DungeonResultContinue");
                int coins=Array.FindIndex(p.dungeon.chestRewards,r=>r.Type==21);
                yield return DungeonPress("DungeonChest"+coins);
                CampaignPlayerCheck.Require(core.Saved().dungeonCoins==50 && core.Saved().gems==10 && core.Saved().dungeon.OpenedChestCount==1,
                    "First chest should pay 40 without spending gems");
                core.Capture("dungeon-first-chest.png");
                yield break;
            }
            if (core.checkMode=="dungeon-enter")
            {
                yield return CampaignPlayerCheck.AwaitButton("CityBuilding19");
                var gate=CampaignPlayerCheck.ButtonNamed("CityBuilding19");
                Canvas.ForceUpdateCanvases();
                var rect=(RectTransform)gate.transform;
                var pointer=new PointerEventData(EventSystem.current) {
                    button=PointerEventData.InputButton.Left,
                    position=RectTransformUtility.WorldToScreenPoint(null,rect.TransformPoint(rect.rect.center))
                };
                var hits=new System.Collections.Generic.List<RaycastResult>();
                EventSystem.current.RaycastAll(pointer,hits);
                CampaignPlayerCheck.Require(hits.Count>0 && hits[0].gameObject.GetComponentInParent<Button>()==gate,
                    "Dungeon city label is clipped or covered");
                core.Capture("dungeon-city.png");
                ExecuteEvents.ExecuteHierarchy(hits[0].gameObject,pointer,ExecuteEvents.pointerClickHandler);
                yield return null;
            }
            else yield return DungeonPress("CityBuilding19");
            if (core.checkMode=="dungeon-reset" || core.checkMode=="dungeon-reset-restore")
            {
                if (core.checkMode=="dungeon-reset")
                {
                    yield return DungeonPress("DungeonGateOpen"); yield return DungeonPress("DungeonChooseSquad");
                    yield return DungeonPress("DungeonSelected1"); yield return DungeonPress("DungeonSelected45");
                    yield return DungeonPress("StartBattle"); yield return DungeonPlayToResult(false);
                    CampaignPlayerCheck.Require(!core.Saved().dungeon.lastBattle.victory && core.Saved().DungeonProgressComponent.DungeonHeroHealthFraction(2)==0,
                        "Setup defeat for the paid recovery");
                    yield return DungeonPress("DungeonResultContinue"); yield return DungeonPress("DungeonChooseSquad");
                    yield return DungeonPress("DungeonReset"); core.Capture("dungeon-paid-reset.png");
                    yield return DungeonPress("DungeonResetConfirm");
                }
                else
                {
                    yield return DungeonPress("DungeonGateOpen"); yield return DungeonPress("DungeonChooseSquad");
                }
                var restored=core.Saved();
                CampaignPlayerCheck.Require(restored.gems==0 && restored.energy==58 && restored.DungeonProgressComponent.DungeonFloorNumber==1 &&
                    restored.DungeonProgressComponent.DungeonHeroHealthFraction(2)==1 && restored.DungeonProgressComponent.DungeonHeroEnergy(2)==0 &&
                    (restored.dungeon.enemyHealth==null || restored.dungeon.enemyHealth.Length==0) &&
                    CampaignPlayerCheck.ButtonNamed("Hero2"),"Paid recovery should survive restart and revive both sides at full HP");
                yield break;
            }
            if (core.checkMode=="dungeon-locked")
            {
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("DungeonGateOpen") && !CampaignPlayerCheck.ButtonNamed("DungeonMarket"),"Dungeon opened below level 11");
                yield return DungeonPress("Back"); yield return CampaignPlayerCheck.AwaitButton("CityBuilding19");
                yield break;
            }
            if (core.checkMode=="dungeon-enter")
            {
                core.Capture("dungeon-hub.png");
                yield return DungeonPress("DungeonGateOpen"); core.Capture("dungeon-floor1.png");
                yield return DungeonPress("DungeonChooseSquad");
                yield return DungeonPress("StartBattle");
                var p=core.Saved();
                CampaignPlayerCheck.Require(p.attempt.Kind==StageAttemptKind.Dungeon && p.attempt.stageId==1 && p.energy==56 &&
                    p.attempt.team.SequenceEqual(p.team),"First entry ticket, team or price");
                yield break;
            }
            if (core.checkMode=="dungeon-loot")
            {
                yield return DungeonPress("DungeonOpenChests");
                var p=core.Saved();
                int item=Array.FindIndex(p.dungeon.chestRewards,r=>r.Type==1);
                CampaignPlayerCheck.Require(item>=0 && p.dungeonCoins==50 && p.dungeon.OpenedChestCount==1,"Restored chest choices");
                var loot=p.dungeon.chestRewards[item];
                long before=p.GetItemCount(loot.ItemId);
                yield return DungeonPress("DungeonChest"+item);
                CampaignPlayerCheck.Require(core.Saved().gems==0 && core.Saved().GetItemCount(loot.ItemId)==before+1 &&
                    core.Saved().dungeon.OpenedChestCount==2,"Second chest price or contents");
                yield return DungeonPress("DungeonAdvance");
                yield return DungeonPress("DungeonMilestone1");
                CampaignPlayerCheck.Require(core.Saved().DungeonProgressComponent.DungeonFloorNumber==2 && core.Saved().GetItemCount(218)==1 &&
                    core.Saved().DungeonProgressComponent.DungeonMilestoneClaimed(1),"Opening second floor or collecting its predecessor's milestone");
                yield return DungeonPress("DungeonMarket");
                yield return DungeonPress("MarketOffer157");
                yield return DungeonPress("MarketConfirm");
                CampaignPlayerCheck.Require(core.Saved().dungeonCoins==30 && core.Saved().GetItemCount(157)==1,"First quantum purchase");
                if (!GameObject.Find("MarketConfirmation")) yield return DungeonPress("MarketOffer157");
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("MarketConfirm"),"Second quantum must cost 40");
                core.Capture("dungeon-quantum-next.png");
                yield return DungeonPress("Back"); yield return DungeonPress("Back");
                yield return DungeonPress("DungeonGateOpen");
                yield return DungeonPress("DungeonChooseSquad");
                yield return DungeonPress("DungeonSelected1"); yield return DungeonPress("DungeonSelected45");
                CampaignPlayerCheck.Require(core.Saved().DungeonProgressComponent.DungeonSelectedTeam.SequenceEqual(new[]{2}) && core.Saved().team.Length==3,"Independent party selection");
                yield return DungeonPress("StartBattle");
                yield return DungeonPlayToResult(false);
                var after=core.Saved();
                CampaignPlayerCheck.Require(!after.dungeon.lastBattle.victory && after.dungeon.lastBattle.damage>0 && after.energy==53 &&
                    after.DungeonProgressComponent.DungeonHeroHealthFraction(2)==0 && after.dungeon.enemyHealth.Zip(after.dungeon.enemyMaxHealth,(hp,max)=>hp<max).Any(x=>x),
                    "Defeat should preserve damage, casualties and two returned energy");
                core.Capture("dungeon-defeat.png");
                yield break;
            }
            if (core.checkMode=="dungeon-retry")
            {
                var before=core.Saved();
                CampaignPlayerCheck.Require(before.DungeonProgressComponent.DungeonFloorNumber==2 && before.DungeonProgressComponent.DungeonHeroHealthFraction(2)==0 &&
                    before.GetItemCount(157)==1 && before.GetItemCount(218)==1,"Defeat, market and reward should persist");
                yield return DungeonPress("DungeonGateOpen");
                core.Capture("dungeon-persisted-damage.png"); yield return DungeonPress("DungeonChooseSquad");
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("Hero2") && !CampaignPlayerCheck.ButtonNamed("StartBattle"),"Fallen Arrow selected for retry");
                yield return DungeonPress("DungeonReset");
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("DungeonResetConfirm"),"A paid reset without gems should be unavailable");
                yield return DungeonPress("DungeonResetCancel");
                yield return DungeonPress("Hero1"); yield return DungeonPress("Hero45");
                yield return DungeonPress("StartBattle"); yield return DungeonPlayToResult();
                var after=core.Saved();
                CampaignPlayerCheck.Require(after.dungeon.lastBattle.victory &&
                    Math.Abs(before.dungeon.lastBattle.damage+after.dungeon.lastBattle.damage-1981)<.02f &&
                    after.dungeonCoins==40 && after.teamExperience==10,
                    "Remaining enemies or repeat reward");
                yield return DungeonPress("DungeonResultContinue");
                yield return DungeonPress("DungeonChest0"); yield return DungeonPress("DungeonAdvance");
                yield return DungeonPress("DungeonMilestone2"); yield break;
            }
            if (core.checkMode=="dungeon-restore")
            {
                var p=core.Saved();
                CampaignPlayerCheck.Require(p.DungeonProgressComponent.DungeonFloorNumber==3 && p.DungeonProgressComponent.DungeonMilestoneClaimed(1) && p.DungeonProgressComponent.DungeonMilestoneClaimed(2) &&
                    p.GetItemCount(106)==1 && p.GetItemCount(157)==1 && p.teamExperience==10 && p.team.Length==3 &&
                    p.DungeonProgressComponent.DungeonHeroHealthFraction(2)==0 && p.DungeonProgressComponent.DungeonHeroHealthFraction(1)==1,"Post-restart floor three");
                core.Capture("dungeon-floor3-restored.png");
                yield break;
            }
            int highest=DungeonCatalog.Load().HighestAvailableFloor;
            CampaignPlayerCheck.Require(highest>=5 && core.Saved().DungeonProgressComponent.DungeonFloorNumber==3,"Upper-floor test needs recorded floors beyond two");
            for (int floor=3;floor<=highest;floor++)
            {
                yield return DungeonPress("DungeonGateOpen"); yield return DungeonPress("DungeonChooseSquad");
                yield return DungeonPress("StartBattle"); yield return DungeonPlayToResult();
                var result=core.Saved().dungeon.lastBattle;
                CampaignPlayerCheck.Require(result.floor==floor,"Wrong dungeon floor in attrition run");
                if (!result.victory)
                {
                    var defeated=core.Saved();
                    CampaignPlayerCheck.Require(result.damage>0 && defeated.dungeon.enemyHealth.Any(h=>h>0) &&
                        !CampaignProgress.Pending(defeated) && defeated.DungeonProgressComponent.DungeonFloorNumber==floor,
                        "Partial expedition result was not preserved");
                    core.Capture("dungeon-attrition-result.png");
                    yield return DungeonPress("DungeonResultContinue"); yield return DungeonPress("DungeonChooseSquad");
                    CampaignPlayerCheck.Require(defeated.DungeonProgressComponent.DungeonSelectedTeam.All(id=>defeated.DungeonProgressComponent.DungeonHeroHealthFraction(id)>0),
                        "A fallen hero remained in the dungeon team");
                    Debug.Log("DUNGEON_ATTRITION floor="+floor+" damage="+result.damage+" coins="+result.coins);
                    yield break;
                }
                if (floor==5 || floor==highest) core.Capture("dungeon-floor"+floor+"-victory.png");
                yield return DungeonPress("DungeonResultContinue"); yield return DungeonPress("DungeonChest0");
                yield return DungeonPress("DungeonAdvance"); yield return DungeonPress("DungeonMilestone"+floor);
            }
        }
    }
}
#endif
