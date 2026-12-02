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
}
