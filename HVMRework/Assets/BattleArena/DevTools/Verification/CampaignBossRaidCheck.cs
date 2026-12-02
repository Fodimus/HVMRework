#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignBossRaidCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignBossRaidCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareBossRaidCheck()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var c=CampaignCatalog.Load();
            var store=ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(c,30, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>
            {
                bool strong=core.checkMode!="boss-raid-loss" && core.checkMode!="boss-raid-locked";
                p.teamLevel=strong?120:core.checkMode=="boss-raid-loss"?35:34;
                p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=p.teamLevel;
                p.energy=100;
                if(!strong) { p.SetTeam(new[]{2}); return; }
                foreach(int unit in new[]{4,39}) if(p.Hero(unit)==null) p.heroes.Add(new HeroProgress {unitId=unit});
                foreach(var hero in p.heroes) { hero.level=110; hero.stars=5; hero.rank=7; }
                p.SetTeam(new[]{1,2,45,4,39});
            });
        }

        internal IEnumerator BossRaidScenario()
        {
            yield return null;
            var initial=core.Saved();
            bool resume=core.checkMode=="boss-raid-resume";
            bool openLoot=core.checkMode=="boss-chest-open";
            if(!resume)
            {
                yield return CampaignPlayerCheck.AwaitButton("Activities"); CampaignPlayerCheck.Click("Activities");
                yield return CampaignPlayerCheck.AwaitButton("BossRaid"); CampaignPlayerCheck.Click("BossRaid");
                yield return CampaignArenaCheck.ArenaWait(()=>GameObject.Find("BossRaidHub"),15);
                CampaignPlayerCheck.Require(GameObject.Find("BossRaidHub") && GameObject.Find("BossRaidCard1001") && GameObject.Find("BossRaidCard1002"),"Missing boss stages.");
                if(core.checkMode=="boss-raid-locked")
                {
                    CampaignPlayerCheck.Require(initial.teamLevel==34 && !CampaignPlayerCheck.ButtonNamed("BossRaidSquad1001") && !CampaignPlayerCheck.ButtonNamed("BossRaidSquad1002"),"Boss gate before level 35.");
                    core.Capture("boss-raid-locked.png"); yield break;
                }
                if(core.checkMode=="boss-raid-restore")
                {
                    CampaignPlayerCheck.Require(!CampaignProgress.Pending(initial) && initial.BossRaidProgressComponent.BossRaidWinCount(1001)==1 && initial.BossRaidProgressComponent.BossRaidWinCount(1002)==1 &&
                        initial.BossRaidProgressComponent.BossRaidChestCount(5)==2 && initial.BossRaidProgressComponent.BossRaidChestCount(4)==0 && initial.coins==1004 &&
                        initial.completedStages.Count==0 && initial.GetItemCount(5)==0,"Persisted boss rewards.");
                    core.Capture("boss-raid-restored.png"); yield break;
                }
                if (core.checkMode=="boss-chest-restore")
                {
                    CampaignPlayerCheck.Require(initial.BossRaidProgressComponent.BossRaidWinCount(1001)==2 && initial.BossRaidProgressComponent.BossRaidChestCount(4)==0 && initial.BossRaidProgressComponent.BossRaidChestCount(5)==0 &&
                        !CampaignPlayerCheck.ButtonNamed("OpenRaidGold") && !CampaignPlayerCheck.ButtonNamed("OpenRaidRoyal"),"Spent chests returned after restart");
                    string balances=File.ReadAllText(Path.Combine(core.folder,"boss-chest-profile.txt"));
                    CampaignPlayerCheck.Require(BossLootBalances(initial)==balances && initial.BossRaidChestOpeningComponent.LastBossRaidChestReceipt?.chestId==4,"Restored boss loot balances");
                    CampaignPlayerCheck.Click("LastRaidLoot"); yield return CampaignPlayerCheck.AwaitButton("RaidChestDone");
                    CampaignPlayerCheck.Require(GameObject.Find("ChestName").GetComponent<Text>().text=="Золотой сундук","Restored golden chest receipt");
                    core.Capture("boss-chest-restored.png");
                    CampaignPlayerCheck.Click("RaidChestDone"); yield return null;
                    CampaignPlayerCheck.Require(BossLootBalances(core.Saved())==balances,"Viewing a receipt credited the profile again");
                    yield break;
                }
                core.Capture("boss-raid-list.png");
            }
            bool lose=core.checkMode=="boss-raid-loss";
            if(lose) CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("BossRaidSquad1002"),"Level-36 boss available at level 35.");
            var stages=lose || core.checkMode=="boss-raid-enter" ? new[]{1001} : openLoot ? new[]{1001,1001} : new[]{1001,1002};
            var lootLog=new List<string>{"chest\tlevel\ttype\titem\tamount\tbefore\tafter"};
            foreach (int id in stages)
            {
                var before=core.Saved();
                bool resumedAttempt=resume && id==1001;
                if(!resumedAttempt)
                {
                    yield return CampaignPlayerCheck.AwaitButton("BossRaidSquad"+id); CampaignPlayerCheck.Click("BossRaidSquad"+id);
                    yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
                }
                yield return CampaignArenaCheck.ArenaWait(()=>GameObject.Find("Enemy0"),12);
                var entered=core.Saved();
                CampaignPlayerCheck.Require(entered.attempt?.IsBossRaid==true && entered.attempt.stageId==id && entered.attempt.energyPaid==20 &&
                    entered.energy==before.energy-(resumedAttempt?0:20) && entered.attempt.team.SequenceEqual(initial.team) &&
                    (!resumedAttempt || entered.attempt.token==before.attempt.token),"Wrong pending boss attempt or double charge.");
                if (core.checkMode=="boss-raid-enter") { core.Capture("boss-raid-pending.png"); yield break; }
                float end=Time.realtimeSinceStartup+100;
                Time.timeScale=5;
                try
                {
                    while(!CampaignPlayerCheck.ButtonNamed("Campaign") && Time.realtimeSinceStartup<end)
                    {
                        foreach(int unit in initial.team) if(CampaignPlayerCheck.ButtonNamed("Ultimate"+unit)) CampaignPlayerCheck.Click("Ultimate"+unit);
                        yield return null;
                    }
                }
                finally { Time.timeScale=1; }
                var after=core.Saved();
                CampaignPlayerCheck.Require(!CampaignProgress.Pending(after) && after.energy==entered.energy && after.completedStages.Count==0 && after.threeStarStages.Count==0 &&
                    after.GetItemCount(4)==0 && after.GetItemCount(5)==0 && CampaignPlayerCheck.ButtonNamed("Campaign"), "Boss battle corrupted the campaign or did not settle.");
                if(lose)
                {
                    CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Retry") && after.coins==before.coins && after.BossRaidProgressComponent.BossRaidChestCount(5)==0 &&
                        after.BossRaidProgressComponent.BossRaidWinCount(1001)==0 && after.Hero(2).experience==before.Hero(2).experience,"Defeat gave rewards.");
                    core.Capture("boss-raid-loss.png");
                    CampaignPlayerCheck.Click("Retry"); yield return CampaignPlayerCheck.AwaitButton("StartBattle");
                    CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("StartBattle"), "Boss retry did not restore the squad.");
                    yield break;
                }
                int xp=144/initial.team.Length;
                int chest=before.BossRaidProgressComponent.BossRaidWinCount(id)==0?5:4;
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("Retry") && after.coins==before.coins+2 && after.BossRaidProgressComponent.BossRaidWinCount(id)==before.BossRaidProgressComponent.BossRaidWinCount(id)+1 &&
                    after.BossRaidProgressComponent.BossRaidChestCount(chest)==before.BossRaidProgressComponent.BossRaidChestCount(chest)+1 &&
                    after.BossRaidProgressComponent.BossRaidChestCount(chest==4?5:4)==before.BossRaidProgressComponent.BossRaidChestCount(chest==4?5:4) &&
                    initial.team.All(unit=>after.Hero(unit).experience==before.Hero(unit).experience+xp) &&
                    GameObject.Find("Reward").GetComponent<Text>().text.Contains("+"+xp),"Boss victory reward or entering heroes' XP.");
                core.Capture("boss-raid-"+id+"-victory.png");
                CampaignPlayerCheck.Click("Campaign"); yield return CampaignPlayerCheck.AwaitButton("BossRaidSquad1001");
                if (openLoot)
                {
                    string button=chest==5?"OpenRaidRoyal":"OpenRaidGold";
                    yield return CampaignPlayerCheck.AwaitButton(button); CampaignPlayerCheck.Click(button); yield return CampaignPlayerCheck.AwaitButton("RaidChestDone");
                    var received=core.Saved();
                    var receipt=received.BossRaidChestOpeningComponent.LastBossRaidChestReceipt;
                    CampaignPlayerCheck.Require(receipt?.chestId==chest && receipt.level==1 &&
                        received.BossRaidProgressComponent.BossRaidChestCount(chest)==after.BossRaidProgressComponent.BossRaidChestCount(chest)-1 &&
                        GameObject.Find("ChestName").GetComponent<Text>().text==(chest==5?"Королевский сундук":"Золотой сундук"),
                        "Opening the boss chest did not publish its receipt");
                    foreach (var group in receipt.rewards.GroupBy(r=>(r.type,r.itemId)))
                    {
                        long Balance(PlayerJourney p)=>group.Key.type==10?p.gems:p.GetItemCount(group.Key.itemId);
                        int amount=group.Sum(r=>r.amount);
                        CampaignPlayerCheck.Require(Balance(received)==Balance(after)+amount && amount>0,"Credited amount for "+group.Key);
                        lootLog.Add($"{chest}\t{receipt.level}\t{group.Key.type}\t{group.Key.itemId}\t{amount}\t{Balance(after)}\t{Balance(received)}");
                    }
                    CampaignPlayerCheck.Require(received.gems-after.gems==(chest==5?8:6) && receipt.rewards.Any(r=>r.type==1) &&
                        GameObject.Find("Loot0") && GameObject.Find("RaidLoot") &&
                        GameObject.Find("GemBalance").GetComponent<Text>().text.Contains(received.gems.ToString("N0")),
                        "Visible chest wallet and item rewards");
                    yield return new WaitForEndOfFrame();
                    core.Capture(chest==5?"boss-chest-royal.png":"boss-chest-gold.png");
                    CampaignPlayerCheck.Click("RaidChestDone"); yield return null;
                    CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed(button),"A spent boss chest is still actionable");
                    File.WriteAllLines(Path.Combine(core.folder,"boss-chest-loot.tsv"),lootLog);
                    File.WriteAllText(Path.Combine(core.folder,"boss-chest-profile.txt"),BossLootBalances(received));
                }
            }
        }

        internal 
        static string BossLootBalances(PlayerJourney p) => string.Join("|",p.gems,p.coins,p.BossRaidProgressComponent.BossRaidChestCount(4),p.BossRaidProgressComponent.BossRaidChestCount(5),
            p.BossRaidChestOpeningComponent.LastBossRaidChestReceipt?.requestId,string.Join(",",p.items.OrderBy(s=>s.id).Select(s=>s.id+"="+s.count)));
    }
}
#endif
