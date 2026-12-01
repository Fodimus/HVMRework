using System;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;

namespace BattleArena.Items.Crafting
{
    [Serializable]
    public sealed class EquipmentIngredient
    {
        public int ItemId, Count;
    }

    [Serializable]
    public sealed class EquipmentRecipe
    {
        public int ItemId, GoldCost;
        public EquipmentIngredient[] Ingredients;
    }

    public sealed class EquipmentCraftingCatalog
    {
        [Serializable]
        private sealed class Content { public EquipmentRecipe[] Recipes; }

        private static EquipmentCraftingCatalog instance;
        private readonly Dictionary<int, EquipmentRecipe> recipes;
        private readonly Dictionary<int, EquipmentRecipe> fragments = new Dictionary<int, EquipmentRecipe>();

        private EquipmentCraftingCatalog(EquipmentRecipe[] entries)
        {
            recipes = entries.ToDictionary(r => r.ItemId);
            var items = ItemCatalog.Load();
            foreach (var recipe in entries)
            {
                if (recipe.Ingredients.Length != 1) continue;
                int material = recipe.Ingredients[0].ItemId;
                if (items.TryGetItem(material, out var item) && item.Category == 2)
                    fragments.Add(material, recipe);
            }
        }

        public int Count => recipes.Count;
        public bool TryGetRecipe(int itemId, out EquipmentRecipe recipe) => recipes.TryGetValue(itemId, out recipe);
        public bool TryGetFragmentRecipe(int fragmentId, out EquipmentRecipe recipe) => fragments.TryGetValue(fragmentId, out recipe);

        public static EquipmentCraftingCatalog Load()
        {
            if (instance != null) return instance;
            var asset = Resources.Load<TextAsset>("BattleArena/EquipmentCrafting");
            if (asset == null) throw new InvalidOperationException("Отсутствует таблица рецептов снаряжения.");
            instance = new EquipmentCraftingCatalog(JsonUtility.FromJson<Content>(asset.text).Recipes);
            return instance;
        }
    }
}
