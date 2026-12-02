using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Items;
using BattleArena.Items.Crafting;
using BattleArena.Presentation;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        private readonly List<int> craftingPath = new List<int>();

        private void BindCrafting()
        {
            view.EquipmentCraftingView.SlotRecipeRequested += id =>
            {
                if (current != Screen.Equipment) return;
                craftingPath.Clear();
                ShowRecipe(id);
            };
            view.EquipmentCraftingView.IngredientRecipeRequested += id =>
            {
                if (current != Screen.Crafting || craftingPath.Count == 0) return;
                var root = progress.GetCraftingQuote(craftingPath[craftingPath.Count - 1]);
                if (root.Ingredients.Any(c => c.ItemId == id && c.HasRecipe)) ShowRecipe(id);
            };
            view.EquipmentCraftingView.CraftConfirmed += ConfirmCraft;
        }

        private void ShowRecipe(int id)
        {
            if (!EquipmentCraftingCatalog.Load().TryGetRecipe(id, out _) || craftingPath.Contains(id)) return;
            craftingPath.Add(id);
            current = Screen.Crafting;
            DrawRecipe(string.Empty);
        }

        private void DrawRecipe(string notice)
        {
            var quote = progress.GetCraftingQuote(craftingPath[craftingPath.Count - 1]);
            var catalog = ItemCatalog.Load();
            if (!catalog.TryGetItem(quote.ItemId, out var item)) throw new InvalidOperationException("Предмет рецепта не найден.");
            var ingredients = quote.Ingredients.Select(balance =>
            {
                if (!catalog.TryGetItem(balance.ItemId, out var component)) throw new InvalidOperationException("Ингредиент рецепта не найден.");
                return new CraftingIngredientCard { Id = component.Id, Name = component.Name,
                    Icon = ItemIcon(component), Required = balance.Required, Owned = balance.Owned, HasRecipe = balance.HasRecipe,
                    HasSource = ItemSources.HasItem(component.Id) };
            }).ToArray();
            view.EquipmentCraftingView.ShowCrafting(ProfileText(), item.Id, item.Name, ItemIcon(item), quote.Owned, quote.GoldOwned,
                quote.GoldCost, quote.Revision, quote.UnavailableReason, notice, ingredients);
        }

        private void ConfirmCraft(int id, long revision)
        {
            if (current != Screen.Crafting || craftingPath.Count == 0 || craftingPath[craftingPath.Count - 1] != id) return;
            try
            {
                progress.CraftEquipmentItem(id, revision);
                if (!ItemCatalog.Load().TryGetItem(id, out var item)) throw new InvalidOperationException("Предмет не найден.");
                LeaveCrafting($"Изготовлено: {item.Name}");
            }
            catch (InvalidOperationException e) { DrawRecipe(e.Message); }
            catch (Exception e) { ShowError(e); }
        }

        private void LeaveCrafting(string notice = null)
        {
            if (craftingPath.Count > 0) craftingPath.RemoveAt(craftingPath.Count - 1);
            if (craftingPath.Count == 0) ShowEquipment(inspectingHero, notice);
            else DrawRecipe(notice);
        }
    }
}
