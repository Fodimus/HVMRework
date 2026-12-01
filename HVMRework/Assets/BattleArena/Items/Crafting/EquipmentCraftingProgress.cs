using System;
using System.Collections.Generic;
using BattleArena.Items.Crafting;

namespace BattleArena.Progression
{
    public sealed class CraftingIngredientBalance
    {
        public int ItemId { get; }
        public int Required { get; }
        public long Owned { get; }
        public bool HasRecipe { get; }

        internal CraftingIngredientBalance(EquipmentIngredient ingredient, long owned, bool hasRecipe)
        {
            ItemId = ingredient.ItemId;
            Required = ingredient.Count;
            Owned = owned;
            HasRecipe = hasRecipe;
        }
    }

    public sealed class EquipmentCraftingQuote
    {
        public int ItemId { get; }
        public int GoldCost { get; }
        public long GoldOwned { get; }
        public long Owned { get; }
        public long Revision { get; }
        public IReadOnlyList<CraftingIngredientBalance> Ingredients { get; }
        public string UnavailableReason { get; }
        public bool CanCraft => UnavailableReason.Length == 0;
        public int MaximumFromStock { get; }

        internal EquipmentCraftingQuote(PlayerJourney player, EquipmentRecipe recipe, EquipmentCraftingCatalog catalog)
        {
            ItemId = recipe.ItemId;
            GoldCost = recipe.GoldCost;
            GoldOwned = player.coins;
            Revision = player.equipmentCraftRevision;
            Owned = player.GetItemCount(ItemId);
            var ingredients = new List<CraftingIngredientBalance>(recipe.Ingredients.Length);
            bool missing = false;
            int maximum = int.MaxValue;
            foreach (var component in recipe.Ingredients)
            {
                long stock = player.GetItemCount(component.ItemId);
                ingredients.Add(new CraftingIngredientBalance(component, stock, catalog.TryGetRecipe(component.ItemId, out _)));
                if (stock < component.Count) missing = true;
                maximum = (int)Math.Min(maximum, stock / component.Count);
            }
            Ingredients = ingredients;
            MaximumFromStock = maximum;
            if (CampaignProgress.Pending(player)) UnavailableReason = "Завершите текущий бой.";
            else if (missing) UnavailableReason = "Соберите недостающие ингредиенты.";
            else if (GoldOwned < GoldCost) UnavailableReason = "Недостаточно золота.";
            else UnavailableReason = string.Empty;
        }
    }

    public sealed partial class PlayerJourney
    {
        public long equipmentCraftRevision;
        public int lastCraftedEquipmentId;
        public int lastCraftedEquipmentCount;
    }

    public sealed partial class CampaignProgress
    {
        public EquipmentCraftingQuote GetCraftingQuote(int itemId)
        {
            // The forge is opened on demand. Refresh stock and the revision before showing a confirmation.
            Profile = store.Load();
            return CraftingQuote(Profile, itemId);
        }

        private static EquipmentCraftingQuote CraftingQuote(PlayerJourney player, int itemId)
        {
            var catalog = EquipmentCraftingCatalog.Load();
            if (!catalog.TryGetRecipe(itemId, out var recipe)) throw new InvalidOperationException("У этого предмета нет рецепта.");
            return new EquipmentCraftingQuote(player, recipe, catalog);
        }

        public void CraftEquipmentItem(int itemId, long expectedRevision, int quantity = 1)
        {
            if (quantity <= 0) throw new InvalidOperationException("Укажите количество предметов.");
            Profile = store.Change(player =>
            {
                // Older saves recorded only the item ID and could only craft one at a time.
                if (expectedRevision >= 0 && player.equipmentCraftRevision > 0 &&
                    expectedRevision == player.equipmentCraftRevision - 1 && player.lastCraftedEquipmentId == itemId &&
                    Math.Max(1, player.lastCraftedEquipmentCount) == quantity) return;
                if (expectedRevision != player.equipmentCraftRevision)
                    throw new InvalidOperationException("Список снаряжения изменился. Откройте рецепт ещё раз.");
                var quote = CraftingQuote(player, itemId);
                if (!quote.CanCraft) throw new InvalidOperationException(quote.UnavailableReason);
                if (quantity > quote.MaximumFromStock) throw new InvalidOperationException("Соберите недостающие ингредиенты.");
                long total = (long)quantity * quote.GoldCost;
                if (player.coins < total) throw new InvalidOperationException("Недостаточно золота.");
                foreach (var component in quote.Ingredients)
                {
                    if (!player.TrySpendItem(component.ItemId, (long)quantity * component.Required))
                        throw new InvalidOperationException("Соберите недостающие ингредиенты.");
                }
                player.coins -= total;
                player.RecordIntroSpend(14, (int)Math.Min(int.MaxValue, total));
                player.AddItem(itemId, quantity);
                player.equipmentCraftRevision = checked(player.equipmentCraftRevision + 1);
                player.lastCraftedEquipmentId = itemId;
                player.lastCraftedEquipmentCount = quantity;
            });
        }
    }
}
