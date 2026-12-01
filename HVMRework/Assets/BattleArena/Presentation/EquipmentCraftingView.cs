using System;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed class CraftingIngredientCard
    {
        public int Id, Required;
        public long Owned;
        public string Name;
        public Texture2D Icon;
        public bool HasRecipe, HasSource;
    }

    public sealed partial class CampaignView
    {
        public event Action<int> SlotRecipeRequested, IngredientRecipeRequested;
        public event Action<int, long> CraftConfirmed;

        public void ShowCrafting(string profile, int itemId, string name, Texture2D icon, long owned,
            long gold, int price, long revision, string reason, string notice, CraftingIngredientCard[] ingredients)
        {
            Open("Crafting");
            Picture(screen, "Hall", 0, 0, Width, Height, Art("Interface/SquadHall"), true);
            Box(screen, "Shade", 0, 0, Width, Height, new Color32(9, 18, 27, 188));
            TopBar("Рецепт снаряжения", profile, true);
            var panel = Box(screen, "Recipe", 132, 108, 1176, 662, Navy).rectTransform;
            Picture(panel, "Icon", 24, 19, 92, 92, icon);
            Label(panel, "Target", name, 137, 16, 750, 55, 33, Paper, bold:true);
            Label(panel, "Stock", $"В рюкзаке {owned}", 139, 72, 750, 36, 22, Muted);
            Label(panel, "Ingredients", "Ингредиенты", 24, 123, 1100, 45, 26, Paper, bold:true);
            for (int i = 0; i < ingredients.Length; i++)
            {
                var component = ingredients[i];
                var row = Box(panel, "Ingredient" + component.Id, 24, 175 + i * 83, 1128, 75, PanelLight).rectTransform;
                Picture(row, "Icon", 12, 7, 60, 60, component.Icon);
                Label(row, "Name", component.Name, 88, 6, 450, 60, 22, Paper);
                Label(row, "Count", $"В рюкзаке {component.Owned} / {component.Required}",
                    548, 8, 232, 56, 21, component.Owned >= component.Required ? Paper : Gold, TextAnchor.MiddleRight);
                if (component.HasRecipe)
                    ActionButton(row, "IngredientRecipe" + component.Id, "Рецепт", 801, 13, component.HasSource?145:307, 50,
                        () => IngredientRecipeRequested?.Invoke(component.Id));
                if (component.HasSource)
                    ActionButton(row, "IngredientSource" + component.Id, "Добыть", component.HasRecipe?962:801, 13,
                        component.HasRecipe?146:307, 50, () => EquipmentSourceRequested?.Invoke(component.Id));
            }
            Label(panel, "Price", $"Золото   {gold:N0} / {price:N0}", 24, 521, 760, 52, 25, Gold);
            Label(panel, "Availability", string.IsNullOrEmpty(notice) ? reason : notice,
                24, 580, 750, 57, 19, Muted);
            bool available = string.IsNullOrEmpty(reason);
            ActionButton(panel, "CraftItem" + itemId, "Изготовить", 805, 563, 347, 69,
                () => CraftConfirmed?.Invoke(itemId, revision), available, available);
        }
    }
}
