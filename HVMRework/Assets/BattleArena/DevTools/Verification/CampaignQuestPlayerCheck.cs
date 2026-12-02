#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        void AcceptEarnedTeamReward()
        {
            var service = ProfileStores.OpenProgress(CampaignCatalog.Load(), folder);
            var reward = service.GetPendingTeamReward();
            Require(reward!=null,"A team reward screen appeared without a corresponding pending grant.");
            var before=Saved();
            Click("AcceptTeamReward");
            var after=Saved();
            if (reward.Level==2 || reward.Level==3)
                Require(after.coins==before.coins+(reward.Level==2 ? 400 : 1000) && after.energy==before.energy+4,
                    "The original level-two/three team reward was not paid on acceptance.");
            var next=ProfileStores.OpenProgress(CampaignCatalog.Load(), folder).GetPendingTeamReward();
            Require(next==null || next.Level!=reward.Level,"Team reward is still available after payment.");
        }

        IEnumerator QuestPath()
        {
            float ready=Time.realtimeSinceStartup+30;
            while(!ButtonNamed("Quests") && !ButtonNamed("AcceptTeamReward") && Time.realtimeSinceStartup<ready) yield return null;
            while(ButtonNamed("AcceptTeamReward")) { AcceptEarnedTeamReward(); yield return null; }
            var before = Saved();
            Require(before.version==BattleArena.Progression.PlayerJourney.CurrentVersion,
                "The campaign profile was not migrated to the current schema.");
            if(collectionCheck=="potion-quest" || collectionCheck=="potion-restore")
            {
                if(collectionCheck=="potion-quest")
                {
                    Require(before.heroes.Count==4 && before.items.Any(i=>i.id==126 && i.count==10) &&
                        before.items.Any(i=>i.id==128 && i.count==10),"Expected a four-hero fixture with two recruitable stone stacks.");
                    Click("Collection");
                    yield return null;
                    foreach(int id in new[]{3,5})
                    {
                        Click("CollectionHero"+id);
                        yield return null;
                        Require(GameObject.Find("SummonedHero"),"A full personal fragment stack must recruit on the roster click.");
                        Click("HeroSheetClose");
                        yield return null;
                        Click("Back");
                        yield return null;
                    }
                    Require(Saved().heroes.Count==6 && Saved().coins==before.coins &&
                        Saved().GetItemCount(126)==0 && Saved().GetItemCount(128)==0,
                        "Two roster summons must spend ten personal fragments each and preserve the wallet.");
                    Click("Back");
                    yield return null;
                    Click("Quests");
                    yield return null;
                    Click("ClaimQuest22001");
                    yield return null;
                    Require(Saved().items.Any(i=>i.id==169 && i.count==10),"Six heroes did not earn ten minor experience potions.");
                    Click("Back");
                    yield return null;
                    Click("Inventory");
                    yield return null;
                    Click("EquipHero5");
                    yield return null;
                    Click("Experience");
                    yield return null;
                    Click("UsePotion169");
                    yield return null;
                    yield return new WaitForEndOfFrame();
                    Capture("hero-experience.png");
                }
                var received=Saved();
                Require(received.Hero(5).level==3 && received.Hero(5).experience==4 &&
                    received.items.Any(i=>i.id==169 && i.count==9) && received.claimedCampaignQuests.Contains(22001),
                    "The potion, XP or previous quest receipt did not persist.");
                yield break;
            }
            if(collectionCheck=="skill-quest" || collectionCheck=="skill-quest-restore")
            {
                if(collectionCheck=="skill-quest")
                {
                    Click("Quests");
                    yield return null;
                    Require(!ButtonNamed("ClaimQuest3001"),"Six upgrades quest was already available.");
                    Click("Back");
                    yield return null;
                    Click("Skills");
                    yield return null;
                    foreach(int id in new[]{1,2,45})
                    {
                        Click("SkillHero"+id);
                        yield return null;
                        for(int i=0;i<2;i++) { Click("Train0"); yield return null; }
                    }
                    Click("Back");
                    yield return null;
                    Click("Quests");
                    yield return null;
                    Require(ButtonNamed("ClaimQuest3001"),"Six purchases did not unlock the skill quest.");
                    yield return new WaitForEndOfFrame();
                    Capture("six-upgrades.png");
                    Click("ClaimQuest3001");
                    yield return null;
                    Require(Saved().gems==before.gems+60 && !ButtonNamed("ClaimQuest3001"),
                        "Claiming six upgrades did not grant exactly sixty gems.");
                }
                else
                {
                    Require(before.gems==70 && before.claimedCampaignQuests.Contains(3001),
                        "The sixty gems or their quest receipt did not persist.");
                    Click("Quests");
                    yield return null;
                    Require(!ButtonNamed("ClaimQuest3001"),"The sixty gems can be claimed again.");
                }
                yield break;
            }
            if (collectionCheck=="rank-restore")
            {
                Require(before.Hero(1).rank==2 && before.completedStages.Contains(8) &&
                    before.Hero(1).equipment.All(id=>id==0) && before.items.Any(i=>i.id==127 && i.count==5),
                    "Second rank, second quest reward or stage 8 not restored.");
                Click("Inventory");
                yield return null;
                Require(!ButtonNamed("Promote"),"Second promotion is available without a full new set.");
                yield return new WaitForEndOfFrame();
                Capture("rank-restored.png");
                yield break;
            }
            if (collectionCheck=="quest-restore")
            {
                Require(before.Hero(4)!=null && before.team.Contains(4) && before.completedStages.Contains(5),
                    "Recruited hero, equipped team or completed stage missing on restart.");
                Click("Quests");
                yield return null;
                Require(!ButtonNamed("ClaimQuest40001"),"Previously claimed quest is available again.");
                Click("Back");
                yield return null;
                Click("Collection");
                yield return null;
                Click("CollectionHero4");
                yield return null;
                Require(!ButtonNamed("PurchaseHero"),"Duplicate summon or unaffordable evolution was enabled.");
                yield break;
            }
            bool ranking = collectionCheck=="rank-path";
            bool rematch = collectionCheck=="raven-rematch";
            bool naturalTutorial = !ranking && before.coins==1000 && before.teamExperience==0;
            if(ranking) Require(before.completedStages.Contains(5) && before.Hero(4)!=null, "Missing the first recruitment.");
            else if(rematch) Require(before.completedStages.Contains(4) && before.Hero(4)!=null, "Rematch needs the recruited hero.");
            else
            {
                Require(before.completedStages.Contains(1) && before.Hero(4)==null,
                    "Quest test starts after the introductory fight, before owning Raven.");
                Click("Quests");
                yield return null;
                Require(!ButtonNamed("ClaimQuest40001"), "Quest is claimable before clearing stage 4.");
                Click("Back");
                yield return null;
            }
            for(int stageId=ranking?6:rematch?5:2; stageId<=(ranking?8:5); stageId++)
            {
                if(stageId==8)
                {
                    Click("Quests");
                    yield return null;
                    Click("ClaimQuest40002");
                    yield return null;
                    Require(Saved().items.Any(i=>i.id==127 && i.count==5),"Missing stage 7 quest stones.");
                    Click("Back");
                    yield return null;
                    Click("Inventory");
                    yield return null;
                    Click("EquipHero1");
                    yield return null;
                    var previousGear=Saved().Hero(1).equipment;
                    Click("EquipAll");
                    yield return null;
                    Require(Saved().Hero(1).equipment.SequenceEqual(previousGear),"Preview spent items before confirmation.");
                    yield return new WaitForEndOfFrame();
                    Capture("equip-preview.png");
                    Click("ConfirmEquipAll");
                    yield return null;
                    Require(ButtonNamed("Promote"), "Six real campaign drops did not unlock rank promotion.");
                    yield return new WaitForEndOfFrame();
                    Capture("rank-ready.png");
                    Click("Promote");
                    yield return null;
                    Require(Saved().Hero(1).rank==2 && Saved().Hero(1).equipment.All(id=>id==0),
                        "Promoting did not consume the six worn items and grant rank 2.");
                    Require(ButtonNamed("RankContinue"),"The rank receipt did not open.");
                    yield return new WaitForEndOfFrame();
                    Capture("rank-result.png");
                    Click("RankContinue");
                    yield return null;
                    Click("Back");
                    yield return null;
                }
                if(stageId==5 && !rematch)
                {
                    if(!ButtonNamed("ClaimQuest40001")) Click("Quests");
                    yield return AwaitButton("ClaimQuest40001");
                    Require(ButtonNamed("ClaimQuest40001"),"Stage 4 did not unlock story quest 40001.");
                    if(naturalTutorial)
                        Require(Saved().coins==2253 && Saved().energy==25 && Saved().teamLevel==3,
                            "Wallet or energy before the tutorial quest differs from the original guest.");
                    yield return new WaitForEndOfFrame();
                    Capture("quest-ready.png");
                    Click("ClaimQuest40001");
                    yield return null;
                    Require(Saved().items.Any(i=>i.id==127 && i.count==10) && !ButtonNamed("ClaimQuest40001"),
                        "The single quest settlement did not award the ten Raven stones.");
                    if(naturalTutorial) Require(Saved().coins==2253 && ButtonNamed("AcceptTeamReward"),
                        "The story quest must precede the separate team reward and only award ten stones.");
                    while(ButtonNamed("AcceptTeamReward"))
                    {
                        yield return new WaitForEndOfFrame();
                        Capture("team-reward.png");
                        AcceptEarnedTeamReward();
                        yield return null;
                    }
                    if(!ButtonNamed("CollectionHero4"))
                    {
                        if(!ButtonNamed("Collection")) { Click("Back"); yield return null; }
                        Click("Collection");
                        yield return null;
                    }
                    long gold=Saved().coins;
                    if(naturalTutorial) Require(gold==3253 && Saved().energy==29, "Wallet before recruiting Raven differs from the web guest.");
                    yield return new WaitForEndOfFrame();
                    Capture("raven-summon.png");
                    Click("CollectionHero4");
                    yield return null;
                    var recruited=Saved();
                    Require(recruited.heroes.Count(h=>h.unitId==4)==1 && recruited.Hero(4).stars==1
                        && recruited.Hero(4).level==1 && recruited.Hero(4).experience==0 && recruited.Hero(4).rank==1
                        && recruited.coins==gold && recruited.items.All(i=>i.id!=127 || i.count==0),
                        "Tutorial summon must consume ten stones, preserve gold and recruit a fresh level-one Raven.");
                    Require(!ButtonNamed("PurchaseHero"),"Raven can be purchased twice.");
                    Require(GameObject.Find("SummonedHero"),"Missing new hero receipt.");
                    Click("HeroSheetClose");
                    yield return null;
                    Click("Back");
                    yield return null;
                    if (ButtonNamed("CollectionHero1")) { Click("Back"); yield return null; }
                }
                if(stageId==5)
                {
                    Click("Inventory");
                    yield return null;
                    foreach(int id in new[]{1,4,2,45})
                    {
                        Click("EquipHero"+id);
                        yield return null;
                        if(!ButtonNamed("EquipAll")) continue;
                        Click("EquipAll");
                        yield return null;
                        Click("ConfirmEquipAll");
                        yield return null;
                    }
                    Click("Back");
                    yield return null;
                }
                Click("Stage"+stageId);
                yield return null;
                if (stageId == 2)
                {
                    Click("EpisodeSelectSquad");
                    yield return AwaitButton("StartBattle");
                }
                if(stageId==5)
                {
                    if(!Saved().team.Contains(4)) { Click("Hero4"); yield return null; }
                    Require(Saved().team.Contains(4),"Raven could not join the player's team.");
                }
                Click("StartBattle");
                yield return null;
                if(stageId==5)
                {
                    yield return new WaitForEndOfFrame();
                    Capture("raven-battle.png");
                }
                Time.timeScale=7;
                float until=Time.realtimeSinceStartup+95f;
                while(!ButtonNamed("Campaign") && Time.realtimeSinceStartup<until)
                {
                    foreach(var id in new[]{1,2,45,4})
                        if(ButtonNamed("Ultimate"+id)) Click("Ultimate"+id);
                    yield return null;
                }
                Time.timeScale=1;
                Require(Saved().completedStages.Contains(stageId),"Failed to clear stage "+stageId+".");
                Click("Campaign");
                yield return null;
                while(ButtonNamed("AcceptTeamReward"))
                {
                    yield return new WaitForEndOfFrame();
                    Capture("team-reward.png");
                    AcceptEarnedTeamReward();
                    yield return null;
                }
            }
        }
    }
}
#endif
