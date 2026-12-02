using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.BossRaids;
using BattleArena.Campaign;
using BattleArena.Collection;
using BattleArena.Items;
using BattleArena.Progression;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public static class BossRaidChestCheck
    {
        sealed class RollAt : Random
        {
            readonly int value;
            public RollAt(int value) { this.value = value; }
            public override int Next(int maxValue) => maxValue == 100 ? value : 0;
        }

        public static string Run()
        {
            var catalog = BossRaidChestCatalog.Load();
            var items = ItemCatalog.Load();
            var heroes = HeroCollectionRules.Load();
            long when = new DateTimeOffset(2026, 12, 1, 0, 0, 0, TimeSpan.Zero).ToUnixTimeSeconds();
            for (int roll = 0; roll < 100; roll++)
            {
                var gold = catalog.Roll(4, when, new RollAt(roll));
                var royal = catalog.Roll(5, when, new RollAt(roll));
                Check(gold[0].type == 10 && gold[0].amount == 6 && royal[0].type == 10 && royal[0].amount == 8, "fixed gems");
                int goldCategory = roll < 74 ? 2 : roll < 88 ? 8 : 7;
                int goldQuality = roll < 64 || roll >= 74 && roll < 82 || roll >= 88 ? 3 : 4;
                int royalCategory = roll < 94 ? 2 : 8;
                int royalQuality = roll < 72 || roll >= 94 ? 4 : roll < 89 ? 5 : 6;
                Check(items.TryGetItem(gold[1].itemId, out var first) && first.Category == goldCategory && first.Quality == goldQuality, "slot 2 weights");
                var rolledRoyal = royal.Where(r => r.type == 1 && !heroes.TryGetBySoulStone(r.itemId, out _)).ToList();
                Check(rolledRoyal.Count == (roll < 94 ? 4 : 1) && rolledRoyal.Sum(r => r.amount) == 12 &&
                    rolledRoyal.All(r => items.TryGetItem(r.itemId, out var i) && i.Category == royalCategory && i.Quality == royalQuality),
                    "slot 5 weights, copies, distinct IDs and repeated one-item pool");
                foreach (var rewards in new[] { gold, royal })
                {
                    var stone = rewards.Single(r => heroes.TryGetBySoulStone(r.itemId, out _));
                    Check(heroes.TryGetBySoulStone(stone.itemId, out var hero) && BossRaidChestCatalog.CanDropStone(hero, when) &&
                        stone.amount == (rewards == gold ? 3 : 4) &&
                        rewards.Where(r => r.type == 1).Sum(r => r.amount) == (rewards == gold ? 8 : 16), "stones and total items");
                }
                var ordinary = gold.Where(r => r.type == 1 && !heroes.TryGetBySoulStone(r.itemId, out _)).ToList();
                Check(ordinary.All(r => items.TryGetItem(r.itemId, out _)) && ordinary.Sum(r => r.amount) == 5, "gold item count");
                // Slot 2 has already contributed one copy; the rest come from the same table as royal slot 5.
                Check(ordinary.Where(r => items.TryGetItem(r.itemId, out var i) && i.Category == royalCategory && i.Quality == royalQuality)
                    .Sum(r => r.amount) == (goldCategory == royalCategory && goldQuality == royalQuality ? 5 : 4), "slot 4 weights");
            }
            foreach (var type in new[] { 0, 1, 2, 3 })
            {
                var hero = new HeroCollectionEntry { ClassType = type, UnlockedAt = when, LockDropTo = when };
                Check(BossRaidChestCatalog.CanDropStone(hero, when) == (type <= 1), "hero class and inclusive timestamp");
            }
            foreach (var hero in new[] { new HeroCollectionEntry { NoDrop = true }, new HeroCollectionEntry { Status = 1 },
                new HeroCollectionEntry { UnlockedAt = when + 1 }, new HeroCollectionEntry { LockDropTo = when + 1 } })
                Check(!BossRaidChestCatalog.CanDropStone(hero, when), "restricted quantum");

            string directory = Path.Combine(Path.GetTempPath(), "ba-boss-chest-" + Guid.NewGuid().ToString("N"));
            try
            {
                var campaign = CampaignCatalog.Load();
                var store = ProfileStores.OpenJourney(directory, () => PlayerJourney.Create(campaign, 30, BattleArena.Infrastructure.ProfileStores.Now));
                store.Change(p =>
                {
                    p.gems = 20;
                    p.bossRaidChests = new List<BossRaidChest> {
                        new BossRaidChest { chestId = 4, chestKey = "gold", count = 0 },
                        new BossRaidChest { chestId = 4, chestKey = "gold", count = 1 },
                        new BossRaidChest { chestId = 5, chestKey = "royal", count = 0 },
                        new BossRaidChest { chestId = 5, chestKey = "royal", count = 1 },
                        new BossRaidChest { chestId = 45, chestKey = "legend", count = 1 },
                        new BossRaidChest { chestId = 45, chestKey = "legend", count = 2 } };
                });
                var first = ProfileStores.OpenProgress(campaign, directory);
                var stale = ProfileStores.OpenProgress(campaign, directory);
                Check(first.Profile.BossRaidProgressComponent.BossRaidChestCount(4) == 1 && first.Profile.BossRaidProgressComponent.BossRaidChestCount(5) == 1 &&
                    first.Profile.BossRaidProgressComponent.BossRaidChestCount(45) == 3, "visible stock from all positive legacy rows");
                string request = Guid.NewGuid().ToString("N");
                var paid = first.BossRaidChestOpening.OpenBossRaidChest(5, request);
                Check(paid.level == 1 && paid.chestId == 5 && paid.requestId == request && first.Profile.gems == 28, "legacy royal opened");
                var copy = stale.BossRaidChestOpening.OpenBossRaidChest(5, request);
                Check(copy.rewards.Select(r => (r.type,r.itemId,r.amount)).SequenceEqual(paid.rewards.Select(r => (r.type,r.itemId,r.amount))) &&
                    stale.Profile.gems == 28 && stale.Profile.bossRaidChestReceipts.Count == 1, "stale reader retry");
                foreach (var r in paid.rewards.Where(r => r.type == 1)) Check(stale.Profile.GetItemCount(r.itemId) == r.amount, "inventory");
                Reject(() => stale.BossRaidChestOpening.OpenBossRaidChest(4, request));
                Reject(() => stale.BossRaidChestOpening.OpenBossRaidChest(5, Guid.NewGuid().ToString("N")));
                Reject(() => stale.BossRaidChestOpening.OpenBossRaidChest(45, Guid.NewGuid().ToString("N")));
                Reject(() => stale.BossRaidChestOpening.OpenBossRaidChest(4, ""));
                string goldRequest = Guid.NewGuid().ToString("N");
                store.Change(p => p.gems = long.MaxValue);
                try { stale.BossRaidChestOpening.OpenBossRaidChest(4, goldRequest); throw new Exception("Expected wallet overflow."); }
                catch (OverflowException) { }
                var before = store.Load();
                Check(before.BossRaidProgressComponent.BossRaidChestCount(4) == 1 && before.bossRaidChestReceipts.Count == 1 && before.gems == long.MaxValue, "wallet rollback");
                var planned = catalog.Roll(4, DateTimeOffset.UtcNow.ToUnixTimeSeconds(), new Random(new Guid(goldRequest).GetHashCode()));
                int lastItem = planned.Last().itemId;
                long lastBalance = before.GetItemCount(lastItem);
                store.Change(p =>
                {
                    p.gems = 28;
                    if (p.items.All(x => x.id != lastItem)) p.items.Add(new ItemQuantity { id = lastItem });
                    p.items.Find(x => x.id == lastItem).count = 1;
                    p.items.Add(new ItemQuantity { id = lastItem, count = long.MaxValue - 1 });
                });
                try { stale.BossRaidChestOpening.OpenBossRaidChest(4, goldRequest); throw new Exception("Expected inventory overflow."); }
                catch (OverflowException) { }
                var intact = store.Load();
                Check(intact.gems == 28 && intact.GetItemCount(lastItem) == long.MaxValue && intact.BossRaidProgressComponent.BossRaidChestCount(4) == 1 &&
                    intact.bossRaidChestReceipts.Count == 1 && planned.Where(r => r.type == 1 && r.itemId != lastItem)
                        .All(r => intact.GetItemCount(r.itemId) == before.GetItemCount(r.itemId)) &&
                    intact.items.Where(x => x.id == lastItem).Select(x => x.count).SequenceEqual(new[] { 1L, long.MaxValue - 1 }),
                    "aggregate inventory overflow rolls back all payouts and preserves both original rows");
                store.Change(p =>
                {
                    p.items.Find(x => x.id == lastItem).count = lastBalance;
                    p.items.RemoveAt(p.items.FindLastIndex(x => x.id == lastItem));
                });
                var gold = stale.BossRaidChestOpening.OpenBossRaidChest(4, goldRequest);
                var restored = ProfileStores.OpenProgress(campaign, directory);
                Check(restored.Profile.BossRaidProgressComponent.BossRaidChestCount(4) == 0 && restored.Profile.BossRaidProgressComponent.BossRaidChestCount(5) == 0 &&
                    restored.Profile.BossRaidProgressComponent.BossRaidChestCount(45) == 3 && restored.Profile.gems == 34 && restored.Profile.bossRaidChestReceipts.Count == 2 &&
                    restored.Profile.BossRaidChestOpeningComponent.LastBossRaidChestReceipt.requestId == goldRequest && restored.Profile.introQuests.arenaChestsOpened == 0,
                    "reload both receipts with unrelated stock and arena quest intact");
                foreach (var r in gold.rewards.Where(r => r.type == 1))
                    Check(restored.Profile.GetItemCount(r.itemId) == before.GetItemCount(r.itemId) + r.amount, "restored gold payout");
                restored.BossRaidChestOpening.OpenBossRaidChest(5, request);
                Check(restored.Profile.BossRaidChestOpeningComponent.LastBossRaidChestReceipt.requestId == goldRequest && restored.Profile.gems == 34, "replay older receipt");
                store.Change(p =>
                {
                    p.items.RemoveAll(x => x.id == 372);
                    p.items.Add(new ItemQuantity { id = 372, count = -1 });
                    p.items.Add(new ItemQuantity { id = 372, count = 1 });
                    p.items.Add(new ItemQuantity { id = 372, count = long.MaxValue - 3 });
                    p.AddItem(372, 2);
                    p.bossRaidChests.FindLast(x => x.chestId == 45).count = long.MaxValue - 3;
                    p.CampaignTrophyRoadProgressComponent.AddChest(45, "legend", 2);
                });
                var full = store.Load();
                Check(full.GetItemCount(372) == long.MaxValue && full.BossRaidProgressComponent.BossRaidChestCount(45) == long.MaxValue &&
                    full.items.Where(x => x.id == 372).Select(x => x.count).SequenceEqual(new[] { -1L, 3L, long.MaxValue - 3 }) &&
                    full.bossRaidChests.Where(x => x.chestId == 45).Select(x => x.count).SequenceEqual(new[] { 3L, long.MaxValue - 3 }),
                    "exact-cap additions retain old stacks including unrelated chest types");
                try { store.Change(p => p.CampaignTrophyRoadProgressComponent.AddChest(45, "legend", 1)); throw new Exception("Expected aggregate chest overflow."); }
                catch (OverflowException) { }
                Check(store.Load().BossRaidProgressComponent.BossRaidChestCount(45) == long.MaxValue, "legacy trophy chest capacity rollback");
            }
            finally { if (Directory.Exists(directory)) Directory.Delete(directory, true); }
            return "BossRaidChestCheck OK: 100 weighted rolls per type, available hero stones, legacy stacks, atomic claims and restart.";
        }

        static void Check(bool holds, string message)
        {
            if (!holds) throw new InvalidDataException("BossRaidChestCheck: " + message);
        }

        static void Reject(Action attempt)
        {
            try { attempt(); }
            catch (InvalidOperationException) { return; }
            throw new InvalidDataException("Invalid raid chest command accepted.");
        }
    }
}
