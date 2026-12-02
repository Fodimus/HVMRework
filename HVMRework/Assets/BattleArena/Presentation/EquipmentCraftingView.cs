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

        readonly CampaignView core;
        internal EquipmentCraftingView(CampaignView core) => this.core = core;
        public  Action<int> SlotRecipeRequested, IngredientRecipeRequested;
        public event Action<int, long> CraftConfirmed;

        public void ShowCrafting(string profile, int itemId, string name, Texture2D icon, long owned,
            long gold, int price, long revision, string reason, string notice, CraftingIngredientCard[] ingredients)
        {
            core.Open("Crafting");
            CampaignView.Picture(core.screen, "Hall", 0, 0, CampaignView.Width, CampaignView.Height, core.Art("Interface/SquadHall"), true);
            CampaignView.Box(core.screen, "Shade", 0, 0, CampaignView.Width, CampaignView.Height, new Color32(9, 18, 27, 188));
            core.TopBar("Рецепт снаряжения", profile, true);
            var panel = CampaignView.Box(core.screen, "Recipe", 132, 108, 1176, 662, CampaignView.Navy).rectTransform;
            CampaignView.Picture(panel, "Icon", 24, 19, 92, 92, icon);
            core.Label(panel, "Target", name, 137, 16, 750, 55, 33, CampaignView.Paper, bold:true);
            core.Label(panel, "Stock", $"В рюкзаке {owned}", 139, 72, 750, 36, 22, CampaignView.Muted);
            core.Label(panel, "Ingredients", "Ингредиенты", 24, 123, 1100, 45, 26, CampaignView.Paper, bold:true);
            for (int i = 0; i < ingredients.Length; i++)
            {
                var component = ingredients[i];
                var row = CampaignView.Box(panel, "Ingredient" + component.Id, 24, 175 + i * 83, 1128, 75, CampaignView.PanelLight).rectTransform;
                CampaignView.Picture(row, "Icon", 12, 7, 60, 60, component.Icon);
                core.Label(row, "Name", component.Name, 88, 6, 450, 60, 22, CampaignView.Paper);
                core.Label(row, "Count", $"В рюкзаке {component.Owned} / {component.Required}",
                    548, 8, 232, 56, 21, component.Owned >= component.Required ? CampaignView.Paper : CampaignView.Gold, TextAnchor.MiddleRight);
                if (component.HasRecipe)
                    core.ActionButton(row, "IngredientRecipe" + component.Id, "Рецепт", 801, 13, component.HasSource?145:307, 50,
                        () => IngredientRecipeRequested?.Invoke(component.Id));
                if (component.HasSource)
                    core.ActionButton(row, "IngredientSource" + component.Id, "Добыть", component.HasRecipe?962:801, 13,
                        component.HasRecipe?146:307, 50, () => core.EquipmentSourcesView.EquipmentSourceRequested?.Invoke(component.Id));
            }
            core.Label(panel, "Price", $"Золото   {gold:N0} / {price:N0}", 24, 521, 760, 52, 25, CampaignView.Gold);
            core.Label(panel, "Availability", string.IsNullOrEmpty(notice) ? reason : notice,
                24, 580, 750, 57, 19, CampaignView.Muted);
            bool available = string.IsNullOrEmpty(reason);
            core.ActionButton(panel, "CraftItem" + itemId, "Изготовить", 805, 563, 347, 69,
                () => CraftConfirmed?.Invoke(itemId, revision), available, available);
        }
    }
}
