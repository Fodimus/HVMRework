#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignQuestPlayerCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignQuestPlayerCheck(CampaignPlayerCheck core) => this.core = core;
        internal void AcceptEarnedTeamReward()
        {
            var service = ProfileStores.OpenProgress(CampaignCatalog.Load(), core.folder);
            var reward = service.TeamLevelRewards.GetPendingTeamReward();
            CampaignPlayerCheck.Require(reward!=null,"A team reward screen appeared without a corresponding pending grant.");
            var before=core.Saved();
            CampaignPlayerCheck.Click("AcceptTeamReward");
            var after=core.Saved();
            if (reward.Level==2 || reward.Level==3)
                CampaignPlayerCheck.Require(after.coins==before.coins+(reward.Level==2 ? 400 : 1000) && after.energy==before.energy+4,
                    "The original level-two/three team reward was not paid on acceptance.");
            var next=ProfileStores.OpenProgress(CampaignCatalog.Load(), core.folder).TeamLevelRewards.GetPendingTeamReward();
            CampaignPlayerCheck.Require(next==null || next.Level!=reward.Level,"Team reward is still available after payment.");
        }

        internal IEnumerator QuestPath()
        {
            float ready=Time.realtimeSinceStartup+30;
            while(!CampaignPlayerCheck.ButtonNamed("Quests") && !CampaignPlayerCheck.ButtonNamed("AcceptTeamReward") && Time.realtimeSinceStartup<ready) yield return null;
            while(CampaignPlayerCheck.ButtonNamed("AcceptTeamReward")) { AcceptEarnedTeamReward(); yield return null; }
            var before = core.Saved();
            CampaignPlayerCheck.Require(before.version==BattleArena.Progression.PlayerJourney.CurrentVersion,
                "The campaign profile was not migrated to the current schema.");
            if(core.collectionCheck=="potion-quest" || core.collectionCheck=="potion-restore")
            {
                if(core.collectionCheck=="potion-quest")
                {
                    CampaignPlayerCheck.Require(before.heroes.Count==4 && before.items.Any(i=>i.id==126 && i.count==10) &&
                        before.items.Any(i=>i.id==128 && i.count==10),"Expected a four-hero fixture with two recruitable stone stacks.");
                    CampaignPlayerCheck.Click("Collection");
                    yield return null;
                    foreach(int id in new[]{3,5})
                    {
                        CampaignPlayerCheck.Click("CollectionHero"+id);
                        yield return null;
                        CampaignPlayerCheck.Require(GameObject.Find("SummonedHero"),"A full personal fragment stack must recruit on the roster click.");
                        CampaignPlayerCheck.Click("HeroSheetClose");
                        yield return null;
                        CampaignPlayerCheck.Click("Back");
                        yield return null;
                    }
                    CampaignPlayerCheck.Require(core.Saved().heroes.Count==6 && core.Saved().coins==before.coins &&
                        core.Saved().GetItemCount(126)==0 && core.Saved().GetItemCount(128)==0,
                        "Two roster summons must spend ten personal fragments each and preserve the wallet.");
                    CampaignPlayerCheck.Click("Back");
                    yield return null;
                    CampaignPlayerCheck.Click("Quests");
                    yield return null;
                    CampaignPlayerCheck.Click("ClaimQuest22001");
                    yield return null;
                    CampaignPlayerCheck.Require(core.Saved().items.Any(i=>i.id==169 && i.count==10),"Six heroes did not earn ten minor experience potions.");
                    CampaignPlayerCheck.Click("Back");
                    yield return null;
                    CampaignPlayerCheck.Click("Inventory");
                    yield return null;
                    CampaignPlayerCheck.Click("EquipHero5");
                    yield return null;
                    CampaignPlayerCheck.Click("Experience");
                    yield return null;
                    CampaignPlayerCheck.Click("UsePotion169");
                    yield return null;
                    yield return new WaitForEndOfFrame();
                    core.Capture("hero-experience.png");
                }
                var received=core.Saved();
                CampaignPlayerCheck.Require(received.Hero(5).level==3 && received.Hero(5).experience==4 &&
                    received.items.Any(i=>i.id==169 && i.count==9) && received.claimedCampaignQuests.Contains(22001),
                    "The potion, XP or previous quest receipt did not persist.");
                yield break;
            }
            if(core.collectionCheck=="skill-quest" || core.collectionCheck=="skill-quest-restore")
            {
                if(core.collectionCheck=="skill-quest")
                {
                    CampaignPlayerCheck.Click("Quests");
                    yield return null;
                    CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("ClaimQuest3001"),"Six upgrades quest was already available.");
                    CampaignPlayerCheck.Click("Back");
                    yield return null;
                    CampaignPlayerCheck.Click("Skills");
                    yield return null;
                    foreach(int id in new[]{1,2,45})
                    {
                        CampaignPlayerCheck.Click("SkillHero"+id);
                        yield return null;
                        for(int i=0;i<2;i++) { CampaignPlayerCheck.Click("Train0"); yield return null; }
                    }
                    CampaignPlayerCheck.Click("Back");
                    yield return null;
                    CampaignPlayerCheck.Click("Quests");
                    yield return null;
                    CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("ClaimQuest3001"),"Six purchases did not unlock the skill quest.");
                    yield return new WaitForEndOfFrame();
                    core.Capture("six-upgrades.png");
                    CampaignPlayerCheck.Click("ClaimQuest3001");
                    yield return null;
                    CampaignPlayerCheck.Require(core.Saved().gems==before.gems+60 && !CampaignPlayerCheck.ButtonNamed("ClaimQuest3001"),
                        "Claiming six upgrades did not grant exactly sixty gems.");
                }
                else
                {
                    CampaignPlayerCheck.Require(before.gems==70 && before.claimedCampaignQuests.Contains(3001),
                        "The sixty gems or their quest receipt did not persist.");
                    CampaignPlayerCheck.Click("Quests");
                    yield return null;
                    CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("ClaimQuest3001"),"The sixty gems can be claimed again.");
                }
                yield break;
            }
            if (core.collectionCheck=="rank-restore")
            {
                CampaignPlayerCheck.Require(before.Hero(1).rank==2 && before.completedStages.Contains(8) &&
                    before.Hero(1).equipment.All(id=>id==0) && before.items.Any(i=>i.id==127 && i.count==5),
                    "Second rank, second quest reward or stage 8 not restored.");
                CampaignPlayerCheck.Click("Inventory");
                yield return null;
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("Promote"),"Second promotion is available without a full new set.");
                yield return new WaitForEndOfFrame();
                core.Capture("rank-restored.png");
                yield break;
            }
            if (core.collectionCheck=="quest-restore")
            {
                CampaignPlayerCheck.Require(before.Hero(4)!=null && before.team.Contains(4) && before.completedStages.Contains(5),
                    "Recruited hero, equipped team or completed stage missing on restart.");
                CampaignPlayerCheck.Click("Quests");
                yield return null;
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("ClaimQuest40001"),"Previously claimed quest is available again.");
                CampaignPlayerCheck.Click("Back");
                yield return null;
                CampaignPlayerCheck.Click("Collection");
                yield return null;
                CampaignPlayerCheck.Click("CollectionHero4");
                yield return null;
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("PurchaseHero"),"Duplicate summon or unaffordable evolution was enabled.");
                yield break;
            }
            bool ranking = core.collectionCheck=="rank-path";
            bool rematch = core.collectionCheck=="raven-rematch";
            bool naturalTutorial = !ranking && before.coins==1000 && before.teamExperience==0;
            if(ranking) CampaignPlayerCheck.Require(before.completedStages.Contains(5) && before.Hero(4)!=null, "Missing the first recruitment.");
            else if(rematch) CampaignPlayerCheck.Require(before.completedStages.Contains(4) && before.Hero(4)!=null, "Rematch needs the recruited hero.");
            else
            {
                CampaignPlayerCheck.Require(before.completedStages.Contains(1) && before.Hero(4)==null,
                    "Quest test starts after the introductory fight, before owning Raven.");
                CampaignPlayerCheck.Click("Quests");
                yield return null;
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("ClaimQuest40001"), "Quest is claimable before clearing stage 4.");
                CampaignPlayerCheck.Click("Back");
                yield return null;
            }
            for(int stageId=ranking?6:rematch?5:2; stageId<=(ranking?8:5); stageId++)
            {
                if(stageId==8)
                {
                    CampaignPlayerCheck.Click("Quests");
                    yield return null;
                    CampaignPlayerCheck.Click("ClaimQuest40002");
                    yield return null;
                    CampaignPlayerCheck.Require(core.Saved().items.Any(i=>i.id==127 && i.count==5),"Missing stage 7 quest stones.");
                    CampaignPlayerCheck.Click("Back");
                    yield return null;
                    CampaignPlayerCheck.Click("Inventory");
                    yield return null;
                    CampaignPlayerCheck.Click("EquipHero1");
                    yield return null;
                    var previousGear=core.Saved().Hero(1).equipment;
                    CampaignPlayerCheck.Click("EquipAll");
                    yield return null;
                    CampaignPlayerCheck.Require(core.Saved().Hero(1).equipment.SequenceEqual(previousGear),"Preview spent items before confirmation.");
                    yield return new WaitForEndOfFrame();
                    core.Capture("equip-preview.png");
                    CampaignPlayerCheck.Click("ConfirmEquipAll");
                    yield return null;
                    CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Promote"), "Six real campaign drops did not unlock rank promotion.");
                    yield return new WaitForEndOfFrame();
                    core.Capture("rank-ready.png");
                    CampaignPlayerCheck.Click("Promote");
                    yield return null;
                    CampaignPlayerCheck.Require(core.Saved().Hero(1).rank==2 && core.Saved().Hero(1).equipment.All(id=>id==0),
                        "Promoting did not consume the six worn items and grant rank 2.");
                    CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("RankContinue"),"The rank receipt did not open.");
                    yield return new WaitForEndOfFrame();
                    core.Capture("rank-result.png");
                    CampaignPlayerCheck.Click("RankContinue");
                    yield return null;
                    CampaignPlayerCheck.Click("Back");
                    yield return null;
                }
                if(stageId==5 && !rematch)
                {
                    if(!CampaignPlayerCheck.ButtonNamed("ClaimQuest40001")) CampaignPlayerCheck.Click("Quests");
                    yield return CampaignPlayerCheck.AwaitButton("ClaimQuest40001");
                    CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("ClaimQuest40001"),"Stage 4 did not unlock story quest 40001.");
                    if(naturalTutorial)
                        CampaignPlayerCheck.Require(core.Saved().coins==2253 && core.Saved().energy==25 && core.Saved().teamLevel==3,
                            "Wallet or energy before the tutorial quest differs from the original guest.");
                    yield return new WaitForEndOfFrame();
                    core.Capture("quest-ready.png");
                    CampaignPlayerCheck.Click("ClaimQuest40001");
                    yield return null;
                    CampaignPlayerCheck.Require(core.Saved().items.Any(i=>i.id==127 && i.count==10) && !CampaignPlayerCheck.ButtonNamed("ClaimQuest40001"),
                        "The single quest settlement did not award the ten Raven stones.");
                    if(naturalTutorial) CampaignPlayerCheck.Require(core.Saved().coins==2253 && CampaignPlayerCheck.ButtonNamed("AcceptTeamReward"),
                        "The story quest must precede the separate team reward and only award ten stones.");
                    while(CampaignPlayerCheck.ButtonNamed("AcceptTeamReward"))
                    {
                        yield return new WaitForEndOfFrame();
                        core.Capture("team-reward.png");
                        AcceptEarnedTeamReward();
                        yield return null;
                    }
                    if(!CampaignPlayerCheck.ButtonNamed("CollectionHero4"))
                    {
                        if(!CampaignPlayerCheck.ButtonNamed("Collection")) { CampaignPlayerCheck.Click("Back"); yield return null; }
                        CampaignPlayerCheck.Click("Collection");
                        yield return null;
                    }
                    long gold=core.Saved().coins;
                    if(naturalTutorial) CampaignPlayerCheck.Require(gold==3253 && core.Saved().energy==29, "Wallet before recruiting Raven differs from the web guest.");
                    yield return new WaitForEndOfFrame();
                    core.Capture("raven-summon.png");
                    CampaignPlayerCheck.Click("CollectionHero4");
                    yield return null;
                    var recruited=core.Saved();
                    CampaignPlayerCheck.Require(recruited.heroes.Count(h=>h.unitId==4)==1 && recruited.Hero(4).stars==1
                        && recruited.Hero(4).level==1 && recruited.Hero(4).experience==0 && recruited.Hero(4).rank==1
                        && recruited.coins==gold && recruited.items.All(i=>i.id!=127 || i.count==0),
                        "Tutorial summon must consume ten stones, preserve gold and recruit a fresh level-one Raven.");
                    CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("PurchaseHero"),"Raven can be purchased twice.");
                    CampaignPlayerCheck.Require(GameObject.Find("SummonedHero"),"Missing new hero receipt.");
                    CampaignPlayerCheck.Click("HeroSheetClose");
                    yield return null;
                    CampaignPlayerCheck.Click("Back");
                    yield return null;
                    if (CampaignPlayerCheck.ButtonNamed("CollectionHero1")) { CampaignPlayerCheck.Click("Back"); yield return null; }
                }
                if(stageId==5)
                {
                    CampaignPlayerCheck.Click("Inventory");
                    yield return null;
                    foreach(int id in new[]{1,4,2,45})
                    {
                        CampaignPlayerCheck.Click("EquipHero"+id);
                        yield return null;
                        if(!CampaignPlayerCheck.ButtonNamed("EquipAll")) continue;
                        CampaignPlayerCheck.Click("EquipAll");
                        yield return null;
                        CampaignPlayerCheck.Click("ConfirmEquipAll");
                        yield return null;
                    }
                    CampaignPlayerCheck.Click("Back");
                    yield return null;
                }
                CampaignPlayerCheck.Click("Stage"+stageId);
                yield return null;
                if (stageId == 2)
                {
                    CampaignPlayerCheck.Click("EpisodeSelectSquad");
                    yield return CampaignPlayerCheck.AwaitButton("StartBattle");
                }
                if(stageId==5)
                {
                    if(!core.Saved().team.Contains(4)) { CampaignPlayerCheck.Click("Hero4"); yield return null; }
                    CampaignPlayerCheck.Require(core.Saved().team.Contains(4),"Raven could not join the player's team.");
                }
                CampaignPlayerCheck.Click("StartBattle");
                yield return null;
                if(stageId==5)
                {
                    yield return new WaitForEndOfFrame();
                    core.Capture("raven-battle.png");
                }
                Time.timeScale=7;
                float until=Time.realtimeSinceStartup+95f;
                while(!CampaignPlayerCheck.ButtonNamed("Campaign") && Time.realtimeSinceStartup<until)
                {
                    foreach(var id in new[]{1,2,45,4})
                        if(CampaignPlayerCheck.ButtonNamed("Ultimate"+id)) CampaignPlayerCheck.Click("Ultimate"+id);
                    yield return null;
                }
                Time.timeScale=1;
                CampaignPlayerCheck.Require(core.Saved().completedStages.Contains(stageId),"Failed to clear stage "+stageId+".");
                CampaignPlayerCheck.Click("Campaign");
                yield return null;
                while(CampaignPlayerCheck.ButtonNamed("AcceptTeamReward"))
                {
                    yield return new WaitForEndOfFrame();
                    core.Capture("team-reward.png");
                    AcceptEarnedTeamReward();
                    yield return null;
                }
            }
        }
    }
}
#endif
