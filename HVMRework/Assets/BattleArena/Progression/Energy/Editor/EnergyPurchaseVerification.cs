using System;
using System.IO;
using BattleArena.Campaign;
using UnityEditor;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Progression.Editor
{
    public static class EnergyPurchaseVerification
    {
        [MenuItem("Tools/Battle Arena/Verify campaign energy purchases")]
        public static void Run()
        {
            string folder = Path.Combine(Path.GetTempPath(), "battle-arena-energy-purchase-" + Guid.NewGuid().ToString("N"));
            try
            {
                var campaign = CampaignCatalog.Load();
                var one = ProfileStores.OpenProgress(campaign, folder);
                var stale = ProfileStores.OpenProgress(campaign, folder);
                var store = ProfileStores.OpenJourney(folder, () => throw new InvalidOperationException("Missing fixture"));
                var offer = one.EnergyPurchase.GetEnergyPurchase();
                Check(offer.Energy == 30 && offer.MaximumEnergy == 30 && offer.Gems == 10 && !offer.CanBuy, "Guest wallet");
                Reject(() => one.EnergyPurchase.PurchaseEnergy(offer.UtcDay));
                store.Change(p => {p.gems = 60; p.attempt = new StageAttempt { stageId = 1, token = "pending" };});
                Reject(() => one.EnergyPurchase.PurchaseEnergy(offer.UtcDay));
                Check(store.Load().energy == 30 && store.Load().gems == 60, "Failed attempt charged profile");
                store.Change(p => p.attempt = null);
                offer = one.EnergyPurchase.GetEnergyPurchase();
                Check(offer.CanBuy && offer.Purchased == 0 && stale.EnergyPurchase.GetEnergyPurchase().CanBuy, "Full energy offer");
                Check(one.EnergyPurchase.PurchaseEnergy(offer.UtcDay) && !stale.EnergyPurchase.PurchaseEnergy(offer.UtcDay), "Payment or stale repeat");
                var restored = ProfileStores.OpenProgress(campaign, folder);
                var receipt = restored.EnergyPurchase.GetEnergyPurchase();
                Check(receipt.Energy == 150 && receipt.Gems == 0 && receipt.Purchased == 1 && !receipt.CanBuy && receipt.NextEnergyAt == 0,
                    "Daily limit, wallet or overflow energy after reopening");
                store.Change(p =>
                {
                    p.lastEnergyPurchaseUtcDay = offer.UtcDay - 1;
                    p.energy = 20;
                    p.energyUpdatedAt = DateTimeOffset.UtcNow.ToUnixTimeSeconds() - 1442;
                    p.gems = 60;
                });
                Reject(() => restored.EnergyPurchase.PurchaseEnergy(offer.UtcDay - 1));
                var today = restored.EnergyPurchase.GetEnergyPurchase();
                Check(today.CanBuy && today.Purchased == 0 && today.Energy == 22 && today.NextEnergyAt > 0, "Next UTC day or natural energy");
                Check(restored.EnergyPurchase.PurchaseEnergy(today.UtcDay) && restored.Profile.energy == 142 && restored.Profile.gems == 0,
                    "Fresh-day purchase failed to preserve earned natural energy");
                // Observed guest after the third episode and quest 3001; next-point/full timers differed by 24 min.
                store.Change(p =>
                {
                    p.lastEnergyPurchaseUtcDay = 0;
                    p.teamLevel = 2;
                    p.coins = 748;
                    p.gems = 70;
                    p.energy = 28;
                    p.energyUpdatedAt = DateTimeOffset.UtcNow.ToUnixTimeSeconds() - (720 - 343);
                });
                var original = restored.EnergyPurchase.GetEnergyPurchase();
                Check(original.Energy == 28 && original.MaximumEnergy == 31 && original.Gems == 70 &&
                    original.FullEnergyAt - original.NextEnergyAt == 1440, "Published guest before purchase");
                Check(restored.EnergyPurchase.PurchaseEnergy(original.UtcDay), "Published guest could not purchase");
                var seen = ProfileStores.OpenProgress(campaign, folder).EnergyPurchase.GetEnergyPurchase();
                Check(seen.Energy == 148 && seen.MaximumEnergy == 31 && seen.Gems == 10 && store.Load().coins == 748 &&
                    seen.Purchased == 1 && !seen.CanBuy && seen.NextEnergyAt == 0, "Published guest receipt after reloading");
                Debug.Log("Energy purchase passed: original 70→10 gems and 28→148 energy, 748 gold, full 30→150 stock, repeats, recovery and UTC reset.");
            }
            finally { if (Directory.Exists(folder)) Directory.Delete(folder, true); }
        }

        static void Reject(Action action)
        {
            try { action(); } catch (InvalidOperationException) { return; }
            throw new InvalidOperationException("An unavailable energy purchase was accepted.");
        }

        static void Check(bool passed, string reason)
        {
            if (!passed) throw new InvalidOperationException("Energy purchase: " + reason);
        }
    }
}
