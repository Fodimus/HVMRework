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
    internal sealed class CampaignEnergyPurchaseCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignEnergyPurchaseCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareEnergyPurchaseCheck()
        {
            if (File.Exists(Path.Combine(core.folder, "campaign-v1.json"))) return;
            var campaign = CampaignCatalog.Load();
            CampaignPlayerCheck.Require(campaign.TryGetTeamLevel(1, out var first), "First profile level missing.");
            var store = ProfileStores.OpenJourney(core.folder, () => PlayerJourney.Create(campaign, first.MaxEnergy, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p => p.gems = 60);
        }

        internal IEnumerator EnergyPurchaseScenario()
        {
            yield return CampaignPlayerCheck.AwaitButton("OpenEnergyPurchase");
            CampaignPlayerCheck.Click("OpenEnergyPurchase"); yield return null;
            if (core.checkMode == "energy-purchase")
            {
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("ConfirmEnergyPurchase") && core.Saved().gems == 60 && core.Saved().energy == 30, "Full-stock offer missing.");
                yield return new WaitForEndOfFrame();
                core.Capture("energy-purchase-offer.png");
                CampaignPlayerCheck.Click("ConfirmEnergyPurchase"); yield return null;
                CampaignPlayerCheck.Require(GameObject.Find("Receipt").GetComponent<Text>().text.Contains("120"), "Energy receipt missing.");
            }
            var saved = core.Saved();
            CampaignPlayerCheck.Require(saved.energy == 150 && saved.gems == 0 && saved.lastEnergyPurchaseUtcDay > 0 &&
                GameObject.Find("Capacity").GetComponent<Text>().text.Contains("150 / 30") &&
                GameObject.Find("DailyLimit").GetComponent<Text>().text.Contains("1 / 1") &&
                !CampaignPlayerCheck.ButtonNamed("ConfirmEnergyPurchase"), "Wallet, daily limit, paid stock, or reload.");
            yield return new WaitForEndOfFrame();
            core.Capture(core.checkMode + "-wallet.png");
            CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("OpenEnergyPurchase");
        }
    }
}
#endif
