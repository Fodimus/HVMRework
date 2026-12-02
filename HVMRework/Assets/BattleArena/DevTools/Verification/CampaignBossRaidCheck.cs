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
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareBossRaidCheck()
        {
            if(File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            var c=CampaignCatalog.Load();
            var store=ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(c,30, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>
            {
                bool strong=checkMode!="boss-raid-loss" && checkMode!="boss-raid-locked";
                p.teamLevel=strong?120:checkMode=="boss-raid-loss"?35:34;
                p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=p.teamLevel;
                p.energy=100;
                if(!strong) { p.SetTeam(new[]{2}); return; }
                foreach(int unit in new[]{4,39}) if(p.Hero(unit)==null) p.heroes.Add(new HeroProgress {unitId=unit});
                foreach(var hero in p.heroes) { hero.level=110; hero.stars=5; hero.rank=7; }
                p.SetTeam(new[]{1,2,45,4,39});
            });
        }

        IEnumerator BossRaidScenario()
        {
            yield return null;
            var initial=Saved();
            bool resume=checkMode=="boss-raid-resume";
            bool openLoot=checkMode=="boss-chest-open";
            if(!resume)
            {
                yield return AwaitButton("Activities"); Click("Activities");
                yield return AwaitButton("BossRaid"); Click("BossRaid");
                yield return ArenaWait(()=>GameObject.Find("BossRaidHub"),15);
                Require(GameObject.Find("BossRaidHub") && GameObject.Find("BossRaidCard1001") && GameObject.Find("BossRaidCard1002"),"Missing boss stages.");
                if(checkMode=="boss-raid-locked")
                {
                    Require(initial.teamLevel==34 && !ButtonNamed("BossRaidSquad1001") && !ButtonNamed("BossRaidSquad1002"),"Boss gate before level 35.");
                    Capture("boss-raid-locked.png"); yield break;
                }
                if(checkMode=="boss-raid-restore")
                {
                    Require(!CampaignProgress.Pending(initial) && initial.BossRaidWinCount(1001)==1 && initial.BossRaidWinCount(1002)==1 &&
                        initial.BossRaidChestCount(5)==2 && initial.BossRaidChestCount(4)==0 && initial.coins==1004 &&
                        initial.completedStages.Count==0 && initial.GetItemCount(5)==0,"Persisted boss rewards.");
                    Capture("boss-raid-restored.png"); yield break;
                }
                if (checkMode=="boss-chest-restore")
                {
                    Require(initial.BossRaidWinCount(1001)==2 && initial.BossRaidChestCount(4)==0 && initial.BossRaidChestCount(5)==0 &&
                        !ButtonNamed("OpenRaidGold") && !ButtonNamed("OpenRaidRoyal"),"Spent chests returned after restart");
                    string balances=File.ReadAllText(Path.Combine(folder,"boss-chest-profile.txt"));
                    Require(BossLootBalances(initial)==balances && initial.LastBossRaidChestReceipt?.chestId==4,"Restored boss loot balances");
                    Click("LastRaidLoot"); yield return AwaitButton("RaidChestDone");
                    Require(GameObject.Find("ChestName").GetComponent<Text>().text=="Золотой сундук","Restored golden chest receipt");
                    Capture("boss-chest-restored.png");
                    Click("RaidChestDone"); yield return null;
                    Require(BossLootBalances(Saved())==balances,"Viewing a receipt credited the profile again");
                    yield break;
                }
                Capture("boss-raid-list.png");
            }
            bool lose=checkMode=="boss-raid-loss";
            if(lose) Require(!ButtonNamed("BossRaidSquad1002"),"Level-36 boss available at level 35.");
            var stages=lose || checkMode=="boss-raid-enter" ? new[]{1001} : openLoot ? new[]{1001,1001} : new[]{1001,1002};
            var lootLog=new List<string>{"chest\tlevel\ttype\titem\tamount\tbefore\tafter"};
            foreach (int id in stages)
            {
                var before=Saved();
                bool resumedAttempt=resume && id==1001;
                if(!resumedAttempt)
                {
                    yield return AwaitButton("BossRaidSquad"+id); Click("BossRaidSquad"+id);
                    yield return AwaitButton("StartBattle"); Click("StartBattle");
                }
                yield return ArenaWait(()=>GameObject.Find("Enemy0"),12);
                var entered=Saved();
                Require(entered.attempt?.IsBossRaid==true && entered.attempt.stageId==id && entered.attempt.energyPaid==20 &&
                    entered.energy==before.energy-(resumedAttempt?0:20) && entered.attempt.team.SequenceEqual(initial.team) &&
                    (!resumedAttempt || entered.attempt.token==before.attempt.token),"Wrong pending boss attempt or double charge.");
                if (checkMode=="boss-raid-enter") { Capture("boss-raid-pending.png"); yield break; }
                float end=Time.realtimeSinceStartup+100;
                Time.timeScale=5;
                try
                {
                    while(!ButtonNamed("Campaign") && Time.realtimeSinceStartup<end)
                    {
                        foreach(int unit in initial.team) if(ButtonNamed("Ultimate"+unit)) Click("Ultimate"+unit);
                        yield return null;
                    }
                }
                finally { Time.timeScale=1; }
                var after=Saved();
                Require(!CampaignProgress.Pending(after) && after.energy==entered.energy && after.completedStages.Count==0 && after.threeStarStages.Count==0 &&
                    after.GetItemCount(4)==0 && after.GetItemCount(5)==0 && ButtonNamed("Campaign"), "Boss battle corrupted the campaign or did not settle.");
                if(lose)
                {
                    Require(ButtonNamed("Retry") && after.coins==before.coins && after.BossRaidChestCount(5)==0 &&
                        after.BossRaidWinCount(1001)==0 && after.Hero(2).experience==before.Hero(2).experience,"Defeat gave rewards.");
                    Capture("boss-raid-loss.png");
                    Click("Retry"); yield return AwaitButton("StartBattle");
                    Require(ButtonNamed("StartBattle"), "Boss retry did not restore the squad.");
                    yield break;
                }
                int xp=144/initial.team.Length;
                int chest=before.BossRaidWinCount(id)==0?5:4;
                Require(!ButtonNamed("Retry") && after.coins==before.coins+2 && after.BossRaidWinCount(id)==before.BossRaidWinCount(id)+1 &&
                    after.BossRaidChestCount(chest)==before.BossRaidChestCount(chest)+1 &&
                    after.BossRaidChestCount(chest==4?5:4)==before.BossRaidChestCount(chest==4?5:4) &&
                    initial.team.All(unit=>after.Hero(unit).experience==before.Hero(unit).experience+xp) &&
                    GameObject.Find("Reward").GetComponent<Text>().text.Contains("+"+xp),"Boss victory reward or entering heroes' XP.");
                Capture("boss-raid-"+id+"-victory.png");
                Click("Campaign"); yield return AwaitButton("BossRaidSquad1001");
                if (openLoot)
                {
                    string button=chest==5?"OpenRaidRoyal":"OpenRaidGold";
                    yield return AwaitButton(button); Click(button); yield return AwaitButton("RaidChestDone");
                    var received=Saved();
                    var receipt=received.LastBossRaidChestReceipt;
                    Require(receipt?.chestId==chest && receipt.level==1 &&
                        received.BossRaidChestCount(chest)==after.BossRaidChestCount(chest)-1 &&
                        GameObject.Find("ChestName").GetComponent<Text>().text==(chest==5?"Королевский сундук":"Золотой сундук"),
                        "Opening the boss chest did not publish its receipt");
                    foreach (var group in receipt.rewards.GroupBy(r=>(r.type,r.itemId)))
                    {
                        long Balance(PlayerJourney p)=>group.Key.type==10?p.gems:p.GetItemCount(group.Key.itemId);
                        int amount=group.Sum(r=>r.amount);
                        Require(Balance(received)==Balance(after)+amount && amount>0,"Credited amount for "+group.Key);
                        lootLog.Add($"{chest}\t{receipt.level}\t{group.Key.type}\t{group.Key.itemId}\t{amount}\t{Balance(after)}\t{Balance(received)}");
                    }
                    Require(received.gems-after.gems==(chest==5?8:6) && receipt.rewards.Any(r=>r.type==1) &&
                        GameObject.Find("Loot0") && GameObject.Find("RaidLoot") &&
                        GameObject.Find("GemBalance").GetComponent<Text>().text.Contains(received.gems.ToString("N0")),
                        "Visible chest wallet and item rewards");
                    yield return new WaitForEndOfFrame();
                    Capture(chest==5?"boss-chest-royal.png":"boss-chest-gold.png");
                    Click("RaidChestDone"); yield return null;
                    Require(!ButtonNamed(button),"A spent boss chest is still actionable");
                    File.WriteAllLines(Path.Combine(folder,"boss-chest-loot.tsv"),lootLog);
                    File.WriteAllText(Path.Combine(folder,"boss-chest-profile.txt"),BossLootBalances(received));
                }
            }
        }

        static string BossLootBalances(PlayerJourney p) => string.Join("|",p.gems,p.coins,p.BossRaidChestCount(4),p.BossRaidChestCount(5),
            p.LastBossRaidChestReceipt?.requestId,string.Join(",",p.items.OrderBy(s=>s.id).Select(s=>s.id+"="+s.count)));
    }
}
#endif
