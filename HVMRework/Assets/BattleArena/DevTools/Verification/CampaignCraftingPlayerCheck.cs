#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.IO;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        private void PrepareEquipmentCraftingCheck()
        {
            if (File.Exists(Path.Combine(folder, "campaign-v1.json"))) return;
            var campaign = CampaignCatalog.Load();
            Require(campaign.TryGetTeamLevel(1, out var first), "Missing first team level");
            var store = ProfileStores.OpenJourney(folder, () => PlayerJourney.Create(campaign, first.MaxEnergy, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p =>
            {
                p.completedStages.Add(1);
                p.introductoryBattleWon = true;
                p.teamLevel = 40;
                p.Hero(1).level = 34;
                p.Hero(1).rank = 4;
                p.coins = 4800;
                p.AddItem(282, 5);
                p.AddItem(286, 5);
            });
        }

        private IEnumerator EquipmentCraftingScenario()
        {
            yield return AwaitButton("Inventory");
            Click("Inventory");
            yield return AwaitButton("Recipe0");
            Click("Recipe0");
            yield return AwaitButton("IngredientRecipe223");
            Require(!ButtonNamed("CraftItem254"), "A staff could be made from unassembled fragments.");
            yield return new WaitForEndOfFrame();
            Capture("craft-staff-recipe.png");
            Click("IngredientRecipe223");
            yield return AwaitButton("CraftItem223");
            Click("CraftItem223");
            yield return AwaitButton("IngredientRecipe227");
            Require(Saved().coins == 3900 && CraftStock(223) == 1 && CraftStock(282) == 0, "Axe recipe");
            Click("IngredientRecipe227");
            yield return AwaitButton("CraftItem227");
            Click("CraftItem227");
            yield return AwaitButton("CraftItem254");
            Require(Saved().coins == 3000 && CraftStock(227) == 1 && CraftStock(286) == 0, "Sphere recipe");
            yield return new WaitForEndOfFrame();
            Capture("craft-staff-ready.png");
            Click("CraftItem254");
            yield return AwaitButton("Equip0");
            Require(Saved().coins == 0 && CraftStock(254) == 1 && CraftStock(223) == 0 && CraftStock(227) == 0,
                "Final craft did not consume the two exact components and 3000 gold.");
            Click("Equip0");
            yield return null;
            Require(Saved().Hero(1).equipment[0] == 254 && CraftStock(254) == 0, "The crafted staff was not usable in its real slot.");
            yield return new WaitForEndOfFrame();
            Capture("craft-staff-equipped.png");
        }

        private long CraftStock(int itemId) => Saved().items.Find(stack => stack.id == itemId)?.count ?? 0;
    }
}
#endif
