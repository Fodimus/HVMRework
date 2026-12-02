#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.IO;
using System.Collections;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        private void PrepareEnergyPurchaseCheck()
        {
            if (File.Exists(Path.Combine(folder, "campaign-v1.json"))) return;
            var campaign = CampaignCatalog.Load();
            Require(campaign.TryGetTeamLevel(1, out var first), "First profile level missing.");
            var store = ProfileStores.OpenJourney(folder, () => PlayerJourney.Create(campaign, first.MaxEnergy, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p => p.gems = 60);
        }

        private IEnumerator EnergyPurchaseScenario()
        {
            yield return AwaitButton("OpenEnergyPurchase");
            Click("OpenEnergyPurchase"); yield return null;
            if (checkMode == "energy-purchase")
            {
                Require(ButtonNamed("ConfirmEnergyPurchase") && Saved().gems == 60 && Saved().energy == 30, "Full-stock offer missing.");
                yield return new WaitForEndOfFrame();
                Capture("energy-purchase-offer.png");
                Click("ConfirmEnergyPurchase"); yield return null;
                Require(GameObject.Find("Receipt").GetComponent<Text>().text.Contains("120"), "Energy receipt missing.");
            }
            var saved = Saved();
            Require(saved.energy == 150 && saved.gems == 0 && saved.lastEnergyPurchaseUtcDay > 0 &&
                GameObject.Find("Capacity").GetComponent<Text>().text.Contains("150 / 30") &&
                GameObject.Find("DailyLimit").GetComponent<Text>().text.Contains("1 / 1") &&
                !ButtonNamed("ConfirmEnergyPurchase"), "Wallet, daily limit, paid stock, or reload.");
            yield return new WaitForEndOfFrame();
            Capture(checkMode + "-wallet.png");
            Click("Back"); yield return AwaitButton("OpenEnergyPurchase");
        }
    }
}
#endif
