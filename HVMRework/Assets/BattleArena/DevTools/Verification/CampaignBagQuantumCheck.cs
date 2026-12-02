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
    internal sealed class CampaignBagQuantumCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignBagQuantumCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareQuantumStacks()
        {
            if (File.Exists(Path.Combine(core.folder, "campaign-v1.json"))) return;
            var catalog = CampaignCatalog.Load();
            ProfileStores.OpenJourney(core.folder, () => PlayerJourney.Create(catalog, 100, BattleArena.Infrastructure.ProfileStores.Now)).Change(player =>
            {
                player.landingMap = LandingMap.City;
                player.introductoryBattleWon = true;
                player.heroes.Add(new HeroProgress { unitId = 567, level = 4, stars = 7 });
                player.heroes.Add(new HeroProgress { unitId = 691, level = 4, stars = 7 });
                player.AddItem(100002, 2);
                player.items.Add(new ItemQuantity { id = 100002, count = 3 });
                player.AddItem(100023, 1);
                player.AddItem(100011, 1);
            });
        }

        internal IEnumerator BagQuantumScenario()
        {
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CityBag");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagTabQuanta");
            if (core.checkMode == "bag-quantum")
            {
                var other = ProfileStores.OpenProgress(CampaignCatalog.Load(), core.folder);
                foreach (int invalid in new[] { 2, 567, 691, 4 })
                {
                    bool rejectedHero = false;
                    try { other.QuantumExchange.ExchangeQuantum(100002, invalid, 1, 5, 0); }
                    catch (InvalidOperationException) { rejectedHero = true; }
                    CampaignPlayerCheck.Require(rejectedHero && core.Saved().GetItemCount(100002) == 5 && core.Saved().quantumExchangeRevision == 0,
                        "Domain accepted a wrong faction, class or locked hero");
                }
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagStack100011");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagQuantum");
                CampaignPlayerCheck.Require(GameObject.Find("QuantumEmpty"), "Empty faction accepted another hero");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagStack100002");
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("BagSell") && other.BagSales.GetBagSale(100002).Maximum == 0 &&
                    CampaignCollectionSkillCheck.SkillDetailText("QuantumTagLabel") == "Особенность:" && CampaignCollectionSkillCheck.SkillDetailText("QuantumTag") == "силы света",
                    "Quantum bag tag or action differs from the Russian client");
                bool rejectedSale = false;
                try { other.BagSales.SellBagItem(100002, 1, 5, 0); }
                catch (InvalidOperationException) { rejectedSale = true; }
                CampaignPlayerCheck.Require(rejectedSale && core.Saved().GetItemCount(100002) == 5, "Bag sold an exchange-only quantum");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagQuantum");
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("QuantumHero1") && !CampaignPlayerCheck.ButtonNamed("QuantumHero567") && !CampaignPlayerCheck.ButtonNamed("QuantumHero691") &&
                    !CampaignPlayerCheck.ButtonNamed("QuantumHero2"), "Wrong class or faction in common exchange");
                yield return new WaitForSecondsRealtime(.4f);
                yield return new WaitForEndOfFrame(); core.Capture("backpack-quantum-heroes.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("QuantumHero1");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("QuantumHero1");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ExchangePlus");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ExchangePlus");
                CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("QuantumSpent") == "×3" && CampaignCollectionSkillCheck.SkillDetailText("QuantumReceived") == "×3",
                    "Incorrect exchange ratio");
                yield return new WaitForSecondsRealtime(.42f);
                yield return new WaitForEndOfFrame(); core.Capture("backpack-quantum-exchange.png");
                var foreign = ProfileStores.OpenProgress(CampaignCatalog.Load(), core.folder);
                var gold = core.Saved().coins;
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ConfirmQuantumExchange");
                var reward = GameObject.Find("ReceivedQuantum");
                CampaignPlayerCheck.Require(reward && !reward.GetComponent<CanvasGroup>().blocksRaycasts, "Missing quantum reward animation");
                var origin = reward.transform.position;
                yield return new WaitForSecondsRealtime(.18f);
                CampaignPlayerCheck.Require(reward && Vector3.Distance(origin, reward.transform.position) > 1, "Received quantum did not move");
                yield return new WaitForSecondsRealtime(.85f);
                CampaignPlayerCheck.Require(!reward, "Quantum reward animation did not finish");
                CampaignPlayerCheck.Require(core.Saved().GetItemCount(100002) == 2 && core.Saved().GetItemCount(124) == 3 && core.Saved().coins == gold,
                    "Paid incorrect amount or exchanged a different hero");
                bool rejected = false;
                try { foreign.QuantumExchange.ExchangeQuantum(100002, 1, 3, 5, 0); }
                catch (InvalidOperationException) { rejected = true; }
                CampaignPlayerCheck.Require(rejected, "Accepted a repeated exchange");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagStack100023");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagQuantum");
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("QuantumHero567") && !CampaignPlayerCheck.ButtonNamed("QuantumHero1") && !CampaignPlayerCheck.ButtonNamed("QuantumHero691"),
                    "Legendary exchange admitted the wrong class");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("QuantumHero567");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ConfirmQuantumExchange");
            }
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagStack124");
            var shot = GameObject.Find("BagDetail").transform.Find("QuantumMask/StonePortrait").GetComponent<RawImage>();
            CampaignPlayerCheck.Require(shot.texture && core.Saved().GetItemCount(124) == 3 && core.Saved().GetItemCount(1066) == 1 &&
                core.Saved().GetItemCount(100023) == 0 && core.Saved().GetItemCount(100011) == 1 &&
                core.Saved().GetItemCount(100002) == 2 && core.Saved().quantumExchangeRevision == 2,
                "Personal quantum portrait, balance or revision lost on reopen");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            yield return CampaignPlayerCheck.AwaitButton("CityBag");
        }
    }
}
#endif
