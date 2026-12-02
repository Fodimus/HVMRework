#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.IO;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignBagFragmentsCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignBagFragmentsCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareFragmentStacks()
        {
            if (File.Exists(Path.Combine(core.folder, "campaign-v1.json"))) return;
            var catalog = CampaignCatalog.Load();
            ProfileStores.OpenJourney(core.folder, () => PlayerJourney.Create(catalog, 100, BattleArena.Infrastructure.ProfileStores.Now)).Change(player =>
            {
                player.introductoryBattleWon = true;
                player.landingMap = LandingMap.City;
                player.coins = 1800;
                player.AddItem(282, 4);
                player.items.Add(new ItemQuantity { id = 282, count = 12 });
            });
        }

        internal IEnumerator BagFragmentsScenario()
        {
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CityBag");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagTabRunes");
            CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("Empty") == "Руны отсутствуют", "Wrong empty rune tab");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagTabFragments");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagStack282");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagCraft");
            if (core.checkMode == "bag-fragments")
            {
                CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("MaterialStock") == "16 / 5", "Split stacks were not combined");
                var panel = GameObject.Find("BagFragments").transform.Find("Window").GetComponent<CanvasGroup>();
                CampaignPlayerCheck.Require(panel && panel.alpha < 1, "Fragment modal did not start revealing");
                yield return new WaitForSecondsRealtime(.4f);
                CampaignPlayerCheck.Require(Mathf.Approximately(panel.alpha, 1), "Fragment modal never reached full opacity");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CraftPlus");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CraftPlus");
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("AssembleFragments") && core.Saved().coins == 1800, "Unaffordable quantity was enabled");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CraftMinus");
                yield return new WaitForEndOfFrame(); core.Capture("backpack-fragments.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("AssembleFragments");
                CampaignPlayerCheck.Require(core.Saved().GetItemCount(282) == 6 && core.Saved().GetItemCount(223) == 2 && core.Saved().coins == 0,
                    "Fragment assembly did not settle two copies at the published price");
                var progress = ProfileStores.OpenProgress(CampaignCatalog.Load(), core.folder);
                progress.EquipmentCraftingProgress.CraftEquipmentItem(223, 0, 2);
                bool rejected = false;
                try { progress.EquipmentCraftingProgress.CraftEquipmentItem(223, 0, 1); }
                catch (InvalidOperationException) { rejected = true; }
                CampaignPlayerCheck.Require(rejected && core.Saved().equipmentCraftRevision == 1 && core.Saved().GetItemCount(223) == 2,
                    "A replayed receipt paid again or accepted a different quantity");
            }
            else
            {
                CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("MaterialStock") == "6 / 5" && !CampaignPlayerCheck.ButtonNamed("AssembleFragments"),
                    "Cold profile did not restore the material balance and gold gate");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            }
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagTabEquipment");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagStack223");
            CampaignPlayerCheck.Require(core.Saved().equipmentCraftRevision == 1 && core.Saved().GetItemCount(223) == 2, "Missing crafted equipment after return");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            yield return CampaignPlayerCheck.AwaitButton("CityBag");
        }
    }
}
#endif
