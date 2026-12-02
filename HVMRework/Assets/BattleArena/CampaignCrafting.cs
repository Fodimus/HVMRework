using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Items;
using BattleArena.Items.Crafting;
using BattleArena.Presentation;

namespace BattleArena
{
    internal sealed class CampaignCrafting
    {

        readonly CampaignScene core;
        internal CampaignCrafting(CampaignScene core) => this.core = core;
        internal readonly List<int> craftingPath = new List<int>();

        internal void BindCrafting()
        {
            core.view.EquipmentCraftingView.SlotRecipeRequested += id =>
            {
                if (core.current != CampaignScreen.Equipment) return;
                craftingPath.Clear();
                ShowRecipe(id);
            };
            core.view.EquipmentCraftingView.IngredientRecipeRequested += id =>
            {
                if (core.current != CampaignScreen.Crafting || craftingPath.Count == 0) return;
                var root = core.progress.EquipmentCraftingProgress.GetCraftingQuote(craftingPath[craftingPath.Count - 1]);
                if (root.Ingredients.Any(c => c.ItemId == id && c.HasRecipe)) ShowRecipe(id);
            };
            core.view.EquipmentCraftingView.CraftConfirmed += ConfirmCraft;
        }

        internal void ShowRecipe(int id)
        {
            if (!EquipmentCraftingCatalog.Load().TryGetRecipe(id, out _) || craftingPath.Contains(id)) return;
            craftingPath.Add(id);
            core.current = CampaignScreen.Crafting;
            DrawRecipe(string.Empty);
        }

        internal void DrawRecipe(string notice)
        {
            var quote = core.progress.EquipmentCraftingProgress.GetCraftingQuote(craftingPath[craftingPath.Count - 1]);
            var catalog = ItemCatalog.Load();
            if (!catalog.TryGetItem(quote.ItemId, out var item)) throw new InvalidOperationException("Предмет рецепта не найден.");
            var ingredients = quote.Ingredients.Select(balance =>
            {
                if (!catalog.TryGetItem(balance.ItemId, out var component)) throw new InvalidOperationException("Ингредиент рецепта не найден.");
                return new CraftingIngredientCard { Id = component.Id, Name = component.Name,
                    Icon = core.HeroCards.ItemIcon(component), Required = balance.Required, Owned = balance.Owned, HasRecipe = balance.HasRecipe,
                    HasSource = core.CampaignItemSourceScreen.ItemSources.HasItem(component.Id) };
            }).ToArray();
            core.view.EquipmentCraftingView.ShowCrafting(core.CampaignFlow.ProfileText(), item.Id, item.Name, core.HeroCards.ItemIcon(item), quote.Owned, quote.GoldOwned,
                quote.GoldCost, quote.Revision, quote.UnavailableReason, notice, ingredients);
        }

        internal void ConfirmCraft(int id, long revision)
        {
            if (core.current != CampaignScreen.Crafting || craftingPath.Count == 0 || craftingPath[craftingPath.Count - 1] != id) return;
            try
            {
                core.progress.EquipmentCraftingProgress.CraftEquipmentItem(id, revision);
                if (!ItemCatalog.Load().TryGetItem(id, out var item)) throw new InvalidOperationException("Предмет не найден.");
                LeaveCrafting($"Изготовлено: {item.Name}");
            }
            catch (InvalidOperationException e) { DrawRecipe(e.Message); }
            catch (Exception e) { core.CampaignFlow.ShowError(e); }
        }

        internal void LeaveCrafting(string notice = null)
        {
            if (craftingPath.Count > 0) craftingPath.RemoveAt(craftingPath.Count - 1);
            if (craftingPath.Count == 0) core.HeroEquipmentScreen.ShowEquipment(core.inspectingHero, notice);
            else DrawRecipe(notice);
        }
    }
}
