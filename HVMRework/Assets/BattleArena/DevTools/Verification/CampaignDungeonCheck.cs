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
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareDungeonCheck()
        {
            if (File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            if (checkMode!="dungeon-enter" && checkMode!="dungeon-locked" && checkMode!="dungeon-visits" &&
                checkMode!="dungeon-reset" && checkMode!="dungeon-leaders-new")
                throw new InvalidOperationException("Missing profile from the preceding dungeon run");
            var catalog=CampaignCatalog.Load();
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(catalog,61, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=checkMode=="dungeon-locked" ? 10 : 18;
                p.teamExperience=0; p.energy=61; p.gems=checkMode=="dungeon-reset" ? 100 : 10;
                p.introductoryBattleWon=true;
                p.landingMap=LandingMap.City;
                p.introQuests=new IntroQuestLedger { initialized=true, claimed=new System.Collections.Generic.List<int>{1} };
                foreach (var hero in p.heroes) hero.level=hero.unitId==1 ? 20 : hero.unitId==45 ? 5 : 4;
                p.Hero(1).equipment=new[]{102};
                p.Hero(1).trainedSkills.Add(new LearnedSkill {skillId=10,level=6});
                p.Hero(45).trainedSkills.Add(new LearnedSkill {skillId=450,level=4});
            });
        }

        IEnumerator DungeonPress(string button)
        {
            yield return AwaitButton(button);
            Click(button);
            yield return null;
        }

        IEnumerator DungeonPlayToResult(bool useUltimates=true)
        {
            float deadline=Time.realtimeSinceStartup+110;
            var participants=Saved().attempt.team;
            Time.timeScale=7;
            try
            {
                while (!ButtonNamed("DungeonResultContinue") && Time.realtimeSinceStartup<deadline)
                {
                    if (useUltimates)
                        foreach (int id in participants) if (ButtonNamed("Ultimate"+id)) Click("Ultimate"+id);
                    yield return null;
                }
            }
            finally { Time.timeScale=1; }
            Require(ButtonNamed("DungeonResultContinue"),"Dungeon battle did not settle");
        }

        IEnumerator DungeonScenario()
        {
            if (checkMode=="dungeon-visits" || checkMode=="dungeon-journal")
            {
                bool beforeBattles=checkMode=="dungeon-visits";
                var before=Saved();
                yield return DungeonPress("CityQuests"); yield return DungeonPress("DailyQuestTab");
                if (beforeBattles)
                {
                    yield return DungeonPress("GoToDailyQuest35"); yield return AwaitButton("DungeonGateOpen");
                    yield return DungeonPress("Back"); yield return AwaitButton("GoToDailyQuest35");
                }
                else
                {
                    yield return DungeonPress("ClaimQuest35");
                    Require(Saved().coins==before.coins+2000 && Saved().teamExperience==before.teamExperience+3 &&
                        !ButtonNamed("ClaimQuest35"),"Daily dungeon quest payment");
                    Capture("dungeon-daily-paid.png");
                }
                yield return DungeonPress("OpenIntroQuests"); yield return DungeonPress("IntroGroup2");
                if (beforeBattles)
                {
                    yield return DungeonPress("IntroVisit9"); yield return AwaitButton("DungeonGateOpen");
                    yield return DungeonPress("Back"); yield return AwaitButton("IntroVisit9");
                }
                else
                {
                    yield return DungeonPress("ClaimIntroQuest9");
                    var paid=Saved();
                    long gained=paid.teamExperience-before.teamExperience;
                    for (int level=before.teamLevel;level<paid.teamLevel;level++)
                    {
                        Require(CampaignCatalog.Load().TryGetTeamLevel(level,out var interval),"Unknown team XP threshold");
                        gained+=interval.ExperienceRequired;
                    }
                    Require(paid.coins==before.coins+7000 && gained==8 &&
                        paid.introQuests.claimed.Contains(9) && paid.introQuests.points==before.introQuests.points+20,
                        "Three completed dungeon fights should pay one introductory reward");
                    Capture("dungeon-intro-paid.png");
                }
                yield break;
            }
            if (checkMode=="dungeon-reopen")
            {
                var pending=Saved().attempt;
                yield return ArenaWait(()=>GameObject.Find("Enemy0"),15);
                Require(pending.Kind==StageAttemptKind.Dungeon && Saved().energy==56,"Resuming charged energy twice");
                yield return DungeonPlayToResult();
                var p=Saved();
                var result=p.dungeon.lastBattle;
                Require(result.token==pending.token && result.victory && Math.Abs(result.damage-1980)<.02f &&
                    result.coins==10 && result.teamExperience==5 &&
                    p.dungeonCoins==10 && p.teamExperience==5 && !CampaignProgress.Pending(p),"First-floor settlement");
                Capture("dungeon-victory.png");
                yield return DungeonPress("DungeonResultContinue");
                int coins=Array.FindIndex(p.dungeon.chestRewards,r=>r.Type==21);
                yield return DungeonPress("DungeonChest"+coins);
                Require(Saved().dungeonCoins==50 && Saved().gems==10 && Saved().dungeon.OpenedChestCount==1,
                    "First chest should pay 40 without spending gems");
                Capture("dungeon-first-chest.png");
                yield break;
            }
            if (checkMode=="dungeon-enter")
            {
                yield return AwaitButton("CityBuilding19");
                var gate=ButtonNamed("CityBuilding19");
                Canvas.ForceUpdateCanvases();
                var rect=(RectTransform)gate.transform;
                var pointer=new PointerEventData(EventSystem.current) {
                    button=PointerEventData.InputButton.Left,
                    position=RectTransformUtility.WorldToScreenPoint(null,rect.TransformPoint(rect.rect.center))
                };
                var hits=new System.Collections.Generic.List<RaycastResult>();
                EventSystem.current.RaycastAll(pointer,hits);
                Require(hits.Count>0 && hits[0].gameObject.GetComponentInParent<Button>()==gate,
                    "Dungeon city label is clipped or covered");
                Capture("dungeon-city.png");
                ExecuteEvents.ExecuteHierarchy(hits[0].gameObject,pointer,ExecuteEvents.pointerClickHandler);
                yield return null;
            }
            else yield return DungeonPress("CityBuilding19");
            if (checkMode=="dungeon-reset" || checkMode=="dungeon-reset-restore")
            {
                if (checkMode=="dungeon-reset")
                {
                    yield return DungeonPress("DungeonGateOpen"); yield return DungeonPress("DungeonChooseSquad");
                    yield return DungeonPress("DungeonSelected1"); yield return DungeonPress("DungeonSelected45");
                    yield return DungeonPress("StartBattle"); yield return DungeonPlayToResult(false);
                    Require(!Saved().dungeon.lastBattle.victory && Saved().DungeonHeroHealthFraction(2)==0,
                        "Setup defeat for the paid recovery");
                    yield return DungeonPress("DungeonResultContinue"); yield return DungeonPress("DungeonChooseSquad");
                    yield return DungeonPress("DungeonReset"); Capture("dungeon-paid-reset.png");
                    yield return DungeonPress("DungeonResetConfirm");
                }
                else
                {
                    yield return DungeonPress("DungeonGateOpen"); yield return DungeonPress("DungeonChooseSquad");
                }
                var restored=Saved();
                Require(restored.gems==0 && restored.energy==58 && restored.DungeonFloorNumber==1 &&
                    restored.DungeonHeroHealthFraction(2)==1 && restored.DungeonHeroEnergy(2)==0 &&
                    (restored.dungeon.enemyHealth==null || restored.dungeon.enemyHealth.Length==0) &&
                    ButtonNamed("Hero2"),"Paid recovery should survive restart and revive both sides at full HP");
                yield break;
            }
            if (checkMode=="dungeon-locked")
            {
                Require(!ButtonNamed("DungeonGateOpen") && !ButtonNamed("DungeonMarket"),"Dungeon opened below level 11");
                yield return DungeonPress("Back"); yield return AwaitButton("CityBuilding19");
                yield break;
            }
            if (checkMode=="dungeon-enter")
            {
                Capture("dungeon-hub.png");
                yield return DungeonPress("DungeonGateOpen"); Capture("dungeon-floor1.png");
                yield return DungeonPress("DungeonChooseSquad");
                yield return DungeonPress("StartBattle");
                var p=Saved();
                Require(p.attempt.Kind==StageAttemptKind.Dungeon && p.attempt.stageId==1 && p.energy==56 &&
                    p.attempt.team.SequenceEqual(p.team),"First entry ticket, team or price");
                yield break;
            }
            if (checkMode=="dungeon-loot")
            {
                yield return DungeonPress("DungeonOpenChests");
                var p=Saved();
                int item=Array.FindIndex(p.dungeon.chestRewards,r=>r.Type==1);
                Require(item>=0 && p.dungeonCoins==50 && p.dungeon.OpenedChestCount==1,"Restored chest choices");
                var loot=p.dungeon.chestRewards[item];
                long before=p.GetItemCount(loot.ItemId);
                yield return DungeonPress("DungeonChest"+item);
                Require(Saved().gems==0 && Saved().GetItemCount(loot.ItemId)==before+1 &&
                    Saved().dungeon.OpenedChestCount==2,"Second chest price or contents");
                yield return DungeonPress("DungeonAdvance");
                yield return DungeonPress("DungeonMilestone1");
                Require(Saved().DungeonFloorNumber==2 && Saved().GetItemCount(218)==1 &&
                    Saved().DungeonMilestoneClaimed(1),"Opening second floor or collecting its predecessor's milestone");
                yield return DungeonPress("DungeonMarket");
                yield return DungeonPress("MarketOffer157");
                yield return DungeonPress("MarketConfirm");
                Require(Saved().dungeonCoins==30 && Saved().GetItemCount(157)==1,"First quantum purchase");
                if (!GameObject.Find("MarketConfirmation")) yield return DungeonPress("MarketOffer157");
                Require(!ButtonNamed("MarketConfirm"),"Second quantum must cost 40");
                Capture("dungeon-quantum-next.png");
                yield return DungeonPress("Back"); yield return DungeonPress("Back");
                yield return DungeonPress("DungeonGateOpen");
                yield return DungeonPress("DungeonChooseSquad");
                yield return DungeonPress("DungeonSelected1"); yield return DungeonPress("DungeonSelected45");
                Require(Saved().DungeonSelectedTeam.SequenceEqual(new[]{2}) && Saved().team.Length==3,"Independent party selection");
                yield return DungeonPress("StartBattle");
                yield return DungeonPlayToResult(false);
                var after=Saved();
                Require(!after.dungeon.lastBattle.victory && after.dungeon.lastBattle.damage>0 && after.energy==53 &&
                    after.DungeonHeroHealthFraction(2)==0 && after.dungeon.enemyHealth.Zip(after.dungeon.enemyMaxHealth,(hp,max)=>hp<max).Any(x=>x),
                    "Defeat should preserve damage, casualties and two returned energy");
                Capture("dungeon-defeat.png");
                yield break;
            }
            if (checkMode=="dungeon-retry")
            {
                var before=Saved();
                Require(before.DungeonFloorNumber==2 && before.DungeonHeroHealthFraction(2)==0 &&
                    before.GetItemCount(157)==1 && before.GetItemCount(218)==1,"Defeat, market and reward should persist");
                yield return DungeonPress("DungeonGateOpen");
                Capture("dungeon-persisted-damage.png"); yield return DungeonPress("DungeonChooseSquad");
                Require(!ButtonNamed("Hero2") && !ButtonNamed("StartBattle"),"Fallen Arrow selected for retry");
                yield return DungeonPress("DungeonReset");
                Require(!ButtonNamed("DungeonResetConfirm"),"A paid reset without gems should be unavailable");
                yield return DungeonPress("DungeonResetCancel");
                yield return DungeonPress("Hero1"); yield return DungeonPress("Hero45");
                yield return DungeonPress("StartBattle"); yield return DungeonPlayToResult();
                var after=Saved();
                Require(after.dungeon.lastBattle.victory &&
                    Math.Abs(before.dungeon.lastBattle.damage+after.dungeon.lastBattle.damage-1981)<.02f &&
                    after.dungeonCoins==40 && after.teamExperience==10,
                    "Remaining enemies or repeat reward");
                yield return DungeonPress("DungeonResultContinue");
                yield return DungeonPress("DungeonChest0"); yield return DungeonPress("DungeonAdvance");
                yield return DungeonPress("DungeonMilestone2"); yield break;
            }
            if (checkMode=="dungeon-restore")
            {
                var p=Saved();
                Require(p.DungeonFloorNumber==3 && p.DungeonMilestoneClaimed(1) && p.DungeonMilestoneClaimed(2) &&
                    p.GetItemCount(106)==1 && p.GetItemCount(157)==1 && p.teamExperience==10 && p.team.Length==3 &&
                    p.DungeonHeroHealthFraction(2)==0 && p.DungeonHeroHealthFraction(1)==1,"Post-restart floor three");
                Capture("dungeon-floor3-restored.png");
                yield break;
            }
            int highest=DungeonCatalog.Load().HighestAvailableFloor;
            Require(highest>=5 && Saved().DungeonFloorNumber==3,"Upper-floor test needs recorded floors beyond two");
            for (int floor=3;floor<=highest;floor++)
            {
                yield return DungeonPress("DungeonGateOpen"); yield return DungeonPress("DungeonChooseSquad");
                yield return DungeonPress("StartBattle"); yield return DungeonPlayToResult();
                var result=Saved().dungeon.lastBattle;
                Require(result.floor==floor,"Wrong dungeon floor in attrition run");
                if (!result.victory)
                {
                    var defeated=Saved();
                    Require(result.damage>0 && defeated.dungeon.enemyHealth.Any(h=>h>0) &&
                        !CampaignProgress.Pending(defeated) && defeated.DungeonFloorNumber==floor,
                        "Partial expedition result was not preserved");
                    Capture("dungeon-attrition-result.png");
                    yield return DungeonPress("DungeonResultContinue"); yield return DungeonPress("DungeonChooseSquad");
                    Require(defeated.DungeonSelectedTeam.All(id=>defeated.DungeonHeroHealthFraction(id)>0),
                        "A fallen hero remained in the dungeon team");
                    Debug.Log("DUNGEON_ATTRITION floor="+floor+" damage="+result.damage+" coins="+result.coins);
                    yield break;
                }
                if (floor==5 || floor==highest) Capture("dungeon-floor"+floor+"-victory.png");
                yield return DungeonPress("DungeonResultContinue"); yield return DungeonPress("DungeonChest0");
                yield return DungeonPress("DungeonAdvance"); yield return DungeonPress("DungeonMilestone"+floor);
            }
        }
    }
}
#endif
