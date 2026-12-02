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

    internal sealed class EquipmentCraftingView
    {

        readonly CampaignCanvas core;
        internal EquipmentCraftingView(CampaignCanvas core) => this.core = core;
        public  Action<int> SlotRecipeRequested, IngredientRecipeRequested;
        public event Action<int, long> CraftConfirmed;

        public void ShowCrafting(string profile, int itemId, string name, Texture2D icon, long owned,
            long gold, int price, long revision, string reason, string notice, CraftingIngredientCard[] ingredients)
        {
            core.Open("Crafting");
            UiWidgets.Picture(core.screen, "Hall", 0, 0, CampaignCanvas.Width, CampaignCanvas.Height, core.Art("Interface/SquadHall"), true);
            UiWidgets.Box(core.screen, "Shade", 0, 0, CampaignCanvas.Width, CampaignCanvas.Height, new Color32(9, 18, 27, 188));
            core.UiWidgets.TopBar("Рецепт снаряжения", profile, true);
            var panel = UiWidgets.Box(core.screen, "Recipe", 132, 108, 1176, 662, CampaignCanvas.Navy).rectTransform;
            UiWidgets.Picture(panel, "Icon", 24, 19, 92, 92, icon);
            core.UiWidgets.Label(panel, "Target", name, 137, 16, 750, 55, 33, CampaignCanvas.Paper, bold:true);
            core.UiWidgets.Label(panel, "Stock", $"В рюкзаке {owned}", 139, 72, 750, 36, 22, CampaignCanvas.Muted);
            core.UiWidgets.Label(panel, "Ingredients", "Ингредиенты", 24, 123, 1100, 45, 26, CampaignCanvas.Paper, bold:true);
            for (int i = 0; i < ingredients.Length; i++)
            {
                var component = ingredients[i];
                var row = UiWidgets.Box(panel, "Ingredient" + component.Id, 24, 175 + i * 83, 1128, 75, CampaignCanvas.PanelLight).rectTransform;
                UiWidgets.Picture(row, "Icon", 12, 7, 60, 60, component.Icon);
                core.UiWidgets.Label(row, "Name", component.Name, 88, 6, 450, 60, 22, CampaignCanvas.Paper);
                core.UiWidgets.Label(row, "Count", $"В рюкзаке {component.Owned} / {component.Required}",
                    548, 8, 232, 56, 21, component.Owned >= component.Required ? CampaignCanvas.Paper : CampaignCanvas.Gold, TextAnchor.MiddleRight);
                if (component.HasRecipe)
                    core.UiWidgets.ActionButton(row, "IngredientRecipe" + component.Id, "Рецепт", 801, 13, component.HasSource?145:307, 50,
                        () => IngredientRecipeRequested?.Invoke(component.Id));
                if (component.HasSource)
                    core.UiWidgets.ActionButton(row, "IngredientSource" + component.Id, "Добыть", component.HasRecipe?962:801, 13,
                        component.HasRecipe?146:307, 50, () => core.EquipmentSourcesView.EquipmentSourceRequested?.Invoke(component.Id));
            }
            core.UiWidgets.Label(panel, "Price", $"Золото   {gold:N0} / {price:N0}", 24, 521, 760, 52, 25, CampaignCanvas.Gold);
            core.UiWidgets.Label(panel, "Availability", string.IsNullOrEmpty(notice) ? reason : notice,
                24, 580, 750, 57, 19, CampaignCanvas.Muted);
            bool available = string.IsNullOrEmpty(reason);
            core.UiWidgets.ActionButton(panel, "CraftItem" + itemId, "Изготовить", 805, 563, 347, 69,
                () => CraftConfirmed?.Invoke(itemId, revision), available, available);
        }
    }
}
