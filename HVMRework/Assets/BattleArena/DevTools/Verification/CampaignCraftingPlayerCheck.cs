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
    internal sealed class CampaignCraftingPlayerCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignCraftingPlayerCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareEquipmentCraftingCheck()
        {
            if (File.Exists(Path.Combine(core.folder, "campaign-v1.json"))) return;
            var campaign = CampaignCatalog.Load();
            CampaignPlayerCheck.Require(campaign.TryGetTeamLevel(1, out var first), "Missing first team level");
            var store = ProfileStores.OpenJourney(core.folder, () => PlayerJourney.Create(campaign, first.MaxEnergy, BattleArena.Infrastructure.ProfileStores.Now));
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

        internal IEnumerator EquipmentCraftingScenario()
        {
            yield return CampaignPlayerCheck.AwaitButton("Inventory");
            CampaignPlayerCheck.Click("Inventory");
            yield return CampaignPlayerCheck.AwaitButton("Recipe0");
            CampaignPlayerCheck.Click("Recipe0");
            yield return CampaignPlayerCheck.AwaitButton("IngredientRecipe223");
            CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("CraftItem254"), "A staff could be made from unassembled fragments.");
            yield return new WaitForEndOfFrame();
            core.Capture("craft-staff-recipe.png");
            CampaignPlayerCheck.Click("IngredientRecipe223");
            yield return CampaignPlayerCheck.AwaitButton("CraftItem223");
            CampaignPlayerCheck.Click("CraftItem223");
            yield return CampaignPlayerCheck.AwaitButton("IngredientRecipe227");
            CampaignPlayerCheck.Require(core.Saved().coins == 3900 && CraftStock(223) == 1 && CraftStock(282) == 0, "Axe recipe");
            CampaignPlayerCheck.Click("IngredientRecipe227");
            yield return CampaignPlayerCheck.AwaitButton("CraftItem227");
            CampaignPlayerCheck.Click("CraftItem227");
            yield return CampaignPlayerCheck.AwaitButton("CraftItem254");
            CampaignPlayerCheck.Require(core.Saved().coins == 3000 && CraftStock(227) == 1 && CraftStock(286) == 0, "Sphere recipe");
            yield return new WaitForEndOfFrame();
            core.Capture("craft-staff-ready.png");
            CampaignPlayerCheck.Click("CraftItem254");
            yield return CampaignPlayerCheck.AwaitButton("Equip0");
            CampaignPlayerCheck.Require(core.Saved().coins == 0 && CraftStock(254) == 1 && CraftStock(223) == 0 && CraftStock(227) == 0,
                "Final craft did not consume the two exact components and 3000 gold.");
            CampaignPlayerCheck.Click("Equip0");
            yield return null;
            CampaignPlayerCheck.Require(core.Saved().Hero(1).equipment[0] == 254 && CraftStock(254) == 0, "The crafted staff was not usable in its real slot.");
            yield return new WaitForEndOfFrame();
            core.Capture("craft-staff-equipped.png");
        }

        internal long CraftStock(int itemId) => core.Saved().items.Find(stack => stack.id == itemId)?.count ?? 0;
    }
}
#endif
