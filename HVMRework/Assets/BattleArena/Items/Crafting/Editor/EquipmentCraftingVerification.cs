using System;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEditor;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Items.Crafting.Editor
{
    public static class EquipmentCraftingVerification
    {
        [MenuItem("Tools/Battle Arena/Verify equipment crafting")]
        public static void Run()
        {
            var recipes = EquipmentCraftingCatalog.Load();
            Require(recipes.Count == 284 && !recipes.TryGetRecipe(102, out _), "recipe coverage");
            Require(recipes.TryGetRecipe(254, out var staff) && staff.GoldCost == 3000 &&
                staff.Ingredients.Select(c => c.ItemId).SequenceEqual(new[] {223, 227}), "published staff recipe");
            var directory = Path.Combine(Path.GetTempPath(), "battle-arena-forge-" + Guid.NewGuid().ToString("N"));
            try
            {
                var campaign = CampaignCatalog.Load();
                var one = ProfileStores.OpenProgress(campaign, directory);
                var stale = ProfileStores.OpenProgress(campaign, directory);
                var store = ProfileStores.OpenJourney(directory, () => throw new InvalidOperationException("Missing test profile"));
                store.Change(p =>
                {
                    p.coins = 4800;
                    p.Hero(1).level = 34;
                    p.Hero(1).rank = 4;
                    p.items.Add(new ItemQuantity { id = 282, count = 2 });
                    p.items.Add(new ItemQuantity { id = 282, count = 3 });
                    p.AddItem(286, 5);
                });
                Reject(() => one.EquipmentCraftingProgress.CraftEquipmentItem(254, 0));
                Reject(() => one.EquipmentCraftingProgress.CraftEquipmentItem(282, 0));
                store.Change(p => p.attempt = new StageAttempt { token = "craft-test", stageId = 1, team = new[] {1} });
                Reject(() => one.EquipmentCraftingProgress.CraftEquipmentItem(223, 0));
                store.Change(p => p.attempt = null);
                one.EquipmentCraftingProgress.CraftEquipmentItem(223, 0);
                Require(one.Profile.coins == 3900 && Count(one.Profile, 223) == 1 && Count(one.Profile, 282) == 0, "first component");
                stale.EquipmentCraftingProgress.CraftEquipmentItem(223, 0);
                Require(stale.Profile.coins == 3900 && Count(stale.Profile, 223) == 1, "duplicate confirmation");
                Reject(() => stale.EquipmentCraftingProgress.CraftEquipmentItem(227, 0));
                stale.EquipmentCraftingProgress.CraftEquipmentItem(227, 1);
                var reopened = ProfileStores.OpenProgress(campaign, directory);
                var quote = reopened.EquipmentCraftingProgress.GetCraftingQuote(254);
                Require(quote.CanCraft && quote.Revision == 2 && quote.Ingredients.All(x => x.Owned == 1 && x.HasRecipe), "nested accounting");
                store.Change(p => p.coins = 2999);
                Reject(() => reopened.EquipmentCraftingProgress.CraftEquipmentItem(254, 2));
                Require(Count(store.Load(), 223) == 1 && Count(store.Load(), 227) == 1, "failed purchase consumed components");
                store.Change(p => p.coins = 3000);
                reopened.EquipmentCraftingProgress.CraftEquipmentItem(254, 2);
                one.EquipmentCraftingProgress.CraftEquipmentItem(254, 2);
                Require(one.Profile.coins == 0 && Count(one.Profile, 254) == 1 && Count(one.Profile, 223) == 0
                    && Count(one.Profile, 227) == 0 && one.Profile.Hero(1).equipment.Length == 0, "one completed staff");
                one.Equip(1, 0);
                var saved = ProfileStores.OpenProgress(campaign, directory).Profile;
                Require(saved.Hero(1).equipment[0] == 254 && Count(saved, 254) == 0 && saved.equipmentCraftRevision == 3, "persisted slot");
                Debug.Log("Crafting passed: 284 recipes, two fragment stacks, two intermediates, a staff, stale confirmations and equip.");
            }
            finally { if (Directory.Exists(directory)) Directory.Delete(directory, true); }
        }

        private static long Count(PlayerJourney p, int id) => p.items.Find(i => i.id == id)?.count ?? 0;
        private static void Reject(Action mutation)
        {
            try { mutation(); } catch (InvalidOperationException) { return; }
            throw new InvalidOperationException("Unexpectedly accepted an unavailable craft.");
        }
        private static void Require(bool ok, string info)
        {
            if (!ok) throw new InvalidOperationException("Equipment crafting check failed: " + info);
        }
    }
}
