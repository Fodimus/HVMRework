using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Collection;
using BattleArena.Portals;
using BattleArena.Progression;
using BattleArena.Verification;
using UnityEditor;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Quests.Editor
{
    public static class DailyChestVerification
    {
        [MenuItem("Tools/Battle Arena/Verify daily chest milestones")]
        public static void Run()
        {
            const long sunday = 20786;
            using var calendar = IslandRules.UseVerificationDay(sunday);
            string directory = Path.Combine(Path.GetTempPath(), "battle-arena-daily-chests-" + Guid.NewGuid().ToString("N"));
            try
            {
                var catalog = CampaignCatalog.Load();
                var store = ProfileStores.OpenJourney(directory, () => PlayerJourney.Create(catalog, 30, BattleArena.Infrastructure.ProfileStores.Now));
                var game = ProfileStores.OpenProgress(catalog, directory);
                var staleClient = ProfileStores.OpenProgress(catalog, directory);
                Require(game.DailyChestProgress.GetDailyChestBoard().Points == 0, "Fresh wallet.");
                Reject(() => game.DailyChestProgress.ClaimDailyChest(1, sunday));
                var historical = new List<int> { 10,11,12,13,15,16,17,18,21,22,23,24,25,26,10,1,2,3,312,99999 };
                // An existing daily ledger is authoritative for historical claims, even for a quest
                // whose Unity route has not yet shipped. Unmarked and duplicate entries earn no points.
                store.Change(p =>
                {
                    p.teamLevel = 50;
                    p.dailyChests = null;
                    p.dailyQuests = new DailyQuestLedger { utcDay = sunday, claimed = historical,
                        claimLevels = new List<DailyClaimLevel> { new DailyClaimLevel { questId=10,teamLevel=29 } } };
                    p.bossRaidChests = new List<BossRaidChest> { new BossRaidChest { chestId=4,count=2 },
                        new BossRaidChest { chestId=5,count=1 }, new BossRaidChest { chestId=47,count=3 } };
                });
                var board = game.DailyChestProgress.GetDailyChestBoard();
                Require(board.SetId == 3 && board.Points == 14 && board.Milestones.Select(s => s.Target)
                    .SequenceEqual(new[] { 4,7,10 }), "Migrate on first claim's level; count distinct marked IDs.");
                Reject(() => staleClient.DailyChestProgress.ClaimDailyChest(4, sunday));
                store.Change(p => { p.dailyChests = null; p.dailyQuests.claimLevels[0].teamLevel = 30; });
                Require(game.DailyChestProgress.GetDailyChestBoard().SetId == 4 && game.DailyChestProgress.GetDailyChestBoard().Milestones.Last().Target == 12,
                    "Level 30 royal threshold.");
                store.Change(p => { p.dailyChests = null; p.dailyQuests.claimLevels = null; });
                board = game.DailyChestProgress.GetDailyChestBoard();
                Require(board.SetId == 5 && board.Milestones.Select(s=>s.Target).SequenceEqual(new[]{4,7,10,13,14}) &&
                    board.Milestones.Select(s=>s.ChestId).SequenceEqual(new[]{2,3,4,47,5}), "Level 50 fallback.");
                store.Change(p => p.teamLevel = 49);
                Require(game.DailyChestProgress.GetDailyChestBoard().SetId == 5, "Set changed during its day.");
                var baseline = File.ReadAllText(Path.Combine(directory,"campaign-v1.json"));
                foreach (var action in new Action[] { () => game.DailyChestProgress.ClaimDailyChest(0, sunday), () => game.DailyChestProgress.ClaimDailyChest(6, sunday),
                    () => game.DailyChestProgress.ClaimDailyChest(1, sunday-1), () => game.DailyChestProgress.ClaimDailyChest(1, sunday+1) }) Reject(action);
                Require(baseline == File.ReadAllText(Path.Combine(directory,"campaign-v1.json")), "Invalid request wrote a profile.");
                catalog.TryGetStage(1, out var first);
                var fight = game.Enter(first);
                Require(!game.DailyChestProgress.GetDailyChestBoard().Milestones.Any(s=>s.Claimable), "Pending fight allowed chest claims.");
                Reject(() => game.DailyChestProgress.ClaimDailyChest(1,sunday));
                game.Finish(first,fight.token,false);
                store.Change(p=>p.gems=long.MaxValue-1);
                CheckOverflow(store, game, directory, 2, sunday);
                store.Change(p =>
                {
                    p.gems=17;
                    p.signs=new List<ItemQuantity>();
                    for(int id=22;id<=26;id++)
                    {
                        p.signs.Add(new ItemQuantity{id=id,count=1});
                        p.signs.Add(new ItemQuantity{id=id,count=long.MaxValue-1});
                    }
                });
                CheckOverflow(store, game, directory, 4, sunday);
                store.Change(p=>p.signs.Clear());
                foreach(var milestone in board.Milestones.Reverse())
                {
                    var before=store.Load();
                    var receipt=game.DailyChestProgress.ClaimDailyChest(milestone.Slot,sunday);
                    Require(receipt.setId==5 && receipt.day==sunday && receipt.chestId==milestone.ChestId &&
                        receipt.slot==milestone.Slot && receipt.level==1, "Incorrect receipt identity.");
                    CheckContent(receipt);
                    DailyChestWalletCheck.Paid(before,store.Load(),receipt);
                    var after=DailyChestWalletCheck.Proof(store.Load(),game.DailyChestProgress.GetDailyChestBoard());
                    var second=staleClient.DailyChestProgress.ClaimDailyChest(milestone.Slot,sunday);
                    Require(JsonUtility.ToJson(second)==JsonUtility.ToJson(receipt) &&
                        after==DailyChestWalletCheck.Proof(store.Load(),staleClient.DailyChestProgress.GetDailyChestBoard()),
                        "Second client rerolled or paid a previous slot again.");
                }
                var reopened=ProfileStores.OpenProgress(catalog,directory);
                string paid=DailyChestWalletCheck.Proof(store.Load(),reopened.DailyChestProgress.GetDailyChestBoard());
                Require(reopened.DailyChestProgress.GetDailyChestBoard().Receipts.Length==5 && reopened.DailyChestProgress.GetDailyChestBoard().Milestones
                    .All(m=>m.Claimed && !m.Claimable),"Paid milestones on restart.");
                using (IslandRules.UseVerificationDay(sunday-1))
                {
                    var yesterday=reopened.DailyChestProgress.GetDailyChestBoard();
                    Require(yesterday.Points==0 && yesterday.Receipts.Length==0 && yesterday.Milestones.All(m=>!m.Claimable),
                        "Moving the clock back showed future grants.");
                    Reject(()=>reopened.DailyChestProgress.ClaimDailyChest(1,sunday-1));
                }
                Require(paid==DailyChestWalletCheck.Proof(store.Load(),reopened.DailyChestProgress.GetDailyChestBoard()), "Clock rollback erased today's record.");
                using (IslandRules.UseVerificationDay(sunday+1))
                {
                    var next=reopened.DailyChestProgress.GetDailyChestBoard();
                    Require(next.Day==sunday+1 && next.SetId==4 && next.Points==0 && next.Receipts.Length==0 &&
                        !next.Milestones.Any(m=>m.Claimed || m.Claimable),"Next day failed to reset.");
                    Reject(()=>reopened.DailyChestProgress.ClaimDailyChest(1,sunday));
                    Reject(()=>reopened.DailyChestProgress.ClaimDailyChest(1,sunday+1));
                }
                Debug.Log("Daily chest milestones passed: migration, distinct marks, level gates, all five bags, atomic overflows, UTC and second client.");
            }
            finally { if (Directory.Exists(directory)) Directory.Delete(directory,true); }
        }

        static void CheckOverflow(JourneyStore store,CampaignProgress game,string directory,int slot,long day)
        {
            string path=Path.Combine(directory,"campaign-v1.json");
            string before=File.ReadAllText(path);
            try { game.DailyChestProgress.ClaimDailyChest(slot,day); }
            catch(OverflowException)
            {
                Require(before==File.ReadAllText(path) && (store.Load().dailyChests.receipts?.Count ?? 0)==0,
                    "Overflow left a partial payout.");
                return;
            }
            throw new InvalidOperationException("Expected aggregate balance overflow for slot "+slot);
        }

        static void CheckContent(DailyChestReceipt receipt)
        {
            var heroes=HeroCollectionRules.Load();
            var prizes=receipt.rewards;
            int gems=prizes.Where(r=>r.type==10).Sum(r=>r.amount);
            int stones=prizes.Where(r=>r.type==1 && heroes.TryGetBySoulStone(r.itemId,out _)).Sum(r=>r.amount);
            int items=prizes.Where(r=>r.type==1 && !heroes.TryGetBySoulStone(r.itemId,out _)).Sum(r=>r.amount);
            var signs=prizes.Where(r=>r.type==29).ToArray();
            if(receipt.chestId!=47) Require(signs.Length==0,"Unexpected colored coins.");
            switch(receipt.chestId)
            {
                case 2: Require(gems==0 && items==1 && (stones==0 || stones==1),"Bronze pool."); break;
                case 3: Require(gems==2 && items==1 && stones==1,"Silver pool."); break;
                case 4: Require(gems==6 && items==5 && stones==3,"Gold pool."); break;
                case 5: Require(gems==8 && items==12 && stones==4,"Royal pool."); break;
                case 47: Require(gems==0 && items==5 && stones==3 && signs.Length==3 &&
                    signs.Select(r=>r.itemId).Distinct().Count()==3 && signs.All(r=>r.itemId>=22 && r.itemId<=26 && r.amount==80),
                    "Three different signs and 240 skin coins."); break;
                default: throw new InvalidOperationException("Unexpected chest " + receipt.chestId);
            }
        }

        static void Reject(Action action)
        {
            try { action(); } catch(InvalidOperationException) { return; }
            throw new InvalidOperationException("Expected the daily chest request to be rejected.");
        }

        static void Require(bool ok,string message)
        {
            if(!ok) throw new InvalidOperationException("Daily chest verification: " + message);
        }
    }
}
