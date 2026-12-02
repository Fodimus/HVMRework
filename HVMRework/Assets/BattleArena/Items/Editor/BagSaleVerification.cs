using System;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEditor;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Items.Editor
{
    public static class BagSaleVerification
    {
        [MenuItem("Tools/Battle Arena/Verify bag item sales")]
        public static void Run()
        {
            var campaign = CampaignCatalog.Load();
            var directory = Path.Combine(Path.GetTempPath(), "battle-arena-bag-" + Guid.NewGuid().ToString("N"));
            try
            {
                var game = ProfileStores.OpenProgress(campaign, directory);
                var store = ProfileStores.OpenJourney(directory, () => throw new InvalidOperationException("Missing fixture."));
                store.Change(p =>
                {
                    p.Hero(1).equipment = new[] {102};
                    p.AddItem(102, 1);
                    p.items.Add(new ItemQuantity { id = 102, count = 2 });
                    p.AddItem(4000, 1);
                    p.AddItem(169, 2);
                });
                var quote = game.BagSales.GetBagSale(102);
                var other = ProfileStores.OpenProgress(campaign, directory);
                var stale = other.BagSales.GetBagSale(102);
                long gold = game.Profile.coins;
                Require(quote.UnitPrice == 50 && quote.Owned == 3 && quote.Maximum == 3, "Bag and equipment were mixed");
                Require(game.BagSales.GetBagSale(116).UnitPrice == 50 && game.BagSales.GetBagSale(169).UnitPrice == 600, "Published item prices");
                Require(game.BagSales.SellBagItem(102, 2, quote.Owned, quote.Revision) == 100, "Sale receipt");
                Require(game.Profile.coins == gold + 100 && game.Profile.Hero(1).equipment[0] == 102 &&
                    game.BagSales.GetBagSale(102).Owned == 1, "Wallet or equipped rune after selling two loose copies");
                Reject(() => other.BagSales.SellBagItem(102, 2, stale.Owned, stale.Revision));
                store.Change(p => p.AddItem(102, 2));
                Reject(() => other.BagSales.SellBagItem(102, 2, stale.Owned, stale.Revision));
                var again = game.BagSales.GetBagSale(102);
                Reject(() => game.BagSales.SellBagItem(102, 0, again.Owned, again.Revision));
                Reject(() => game.BagSales.SellBagItem(102, 4, again.Owned, again.Revision));
                var pick = game.BagSales.GetBagSale(4000);
                Require(pick.Owned == 1 && pick.Maximum == 0, "Tool without sell price");
                Reject(() => game.BagSales.SellBagItem(4000, 1, 1, pick.Revision));
                Require(game.BagSales.SellBagItem(102, 3, again.Owned, again.Revision) == 150, "Sell complete remaining stack");
                var restored = ProfileStores.OpenProgress(campaign, directory);
                Require(restored.Profile.coins == gold + 250 && !restored.BagSales.GetBagItems().Any(i => i.ItemId == 102) &&
                    restored.Profile.Hero(1).equipment[0] == 102 && restored.BagSales.GetBagSale(169).Owned == 2,
                    "Committed receipt, unsold potion or equipped rune was lost on reload");
                Reject(() => restored.BagSales.SellBagItem(102, 1, 0, restored.Profile.bagSaleRevision));
                store.Change(p => p.coins = long.MaxValue - 599);
                var potion = restored.BagSales.GetBagSale(169);
                Reject(() => restored.BagSales.SellBagItem(169, 1, potion.Owned, potion.Revision));
                Require(restored.BagSales.GetBagSale(169).Owned == 2 && restored.Profile.coins == long.MaxValue - 599,
                    "Rejected overflow changed inventory or balance");
                Debug.Log("Bag sales verified: prices, two gold receipts, equipped copy, stale duplicate, zero-price tool, overflow and reload.");
            }
            finally { if (Directory.Exists(directory)) Directory.Delete(directory, true); }
        }

        static void Reject(Action attempt)
        {
            try { attempt(); }
            catch (InvalidOperationException) { return; }
            throw new InvalidOperationException("Bag sale verification unexpectedly accepted the transaction.");
        }

        static void Require(bool passed, string reason)
        {
            if (!passed) throw new InvalidOperationException("Bag sale verification: " + reason);
        }
    }
}
