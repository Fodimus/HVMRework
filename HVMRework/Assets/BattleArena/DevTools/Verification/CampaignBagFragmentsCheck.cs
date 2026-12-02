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
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareFragmentStacks()
        {
            if (File.Exists(Path.Combine(folder, "campaign-v1.json"))) return;
            var catalog = CampaignCatalog.Load();
            ProfileStores.OpenJourney(folder, () => PlayerJourney.Create(catalog, 100, BattleArena.Infrastructure.ProfileStores.Now)).Change(player =>
            {
                player.introductoryBattleWon = true;
                player.landingMap = LandingMap.City;
                player.coins = 1800;
                player.AddItem(282, 4);
                player.items.Add(new ItemQuantity { id = 282, count = 12 });
            });
        }

        IEnumerator BagFragmentsScenario()
        {
            yield return PressVisibleWindowButton("CityBag");
            yield return PressVisibleWindowButton("BagTabRunes");
            Require(SkillDetailText("Empty") == "Руны отсутствуют", "Wrong empty rune tab");
            yield return PressVisibleWindowButton("BagTabFragments");
            yield return PressVisibleWindowButton("BagStack282");
            yield return PressVisibleWindowButton("BagCraft");
            if (checkMode == "bag-fragments")
            {
                Require(SkillDetailText("MaterialStock") == "16 / 5", "Split stacks were not combined");
                var panel = GameObject.Find("BagFragments").transform.Find("Window").GetComponent<CanvasGroup>();
                Require(panel && panel.alpha < 1, "Fragment modal did not start revealing");
                yield return new WaitForSecondsRealtime(.4f);
                Require(Mathf.Approximately(panel.alpha, 1), "Fragment modal never reached full opacity");
                yield return PressVisibleWindowButton("CraftPlus");
                yield return PressVisibleWindowButton("CraftPlus");
                Require(!ButtonNamed("AssembleFragments") && Saved().coins == 1800, "Unaffordable quantity was enabled");
                yield return PressVisibleWindowButton("CraftMinus");
                yield return new WaitForEndOfFrame(); Capture("backpack-fragments.png");
                yield return PressVisibleWindowButton("AssembleFragments");
                Require(Saved().GetItemCount(282) == 6 && Saved().GetItemCount(223) == 2 && Saved().coins == 0,
                    "Fragment assembly did not settle two copies at the published price");
                var progress = ProfileStores.OpenProgress(CampaignCatalog.Load(), folder);
                progress.CraftEquipmentItem(223, 0, 2);
                bool rejected = false;
                try { progress.CraftEquipmentItem(223, 0, 1); }
                catch (InvalidOperationException) { rejected = true; }
                Require(rejected && Saved().equipmentCraftRevision == 1 && Saved().GetItemCount(223) == 2,
                    "A replayed receipt paid again or accepted a different quantity");
            }
            else
            {
                Require(SkillDetailText("MaterialStock") == "6 / 5" && !ButtonNamed("AssembleFragments"),
                    "Cold profile did not restore the material balance and gold gate");
                yield return PressVisibleWindowButton("Back");
            }
            yield return PressVisibleWindowButton("BagTabEquipment");
            yield return PressVisibleWindowButton("BagStack223");
            Require(Saved().equipmentCraftRevision == 1 && Saved().GetItemCount(223) == 2, "Missing crafted equipment after return");
            yield return PressVisibleWindowButton("Back");
            yield return AwaitButton("CityBag");
        }
    }
}
#endif
