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
        void PrepareQuantumStacks()
        {
            if (File.Exists(Path.Combine(folder, "campaign-v1.json"))) return;
            var catalog = CampaignCatalog.Load();
            ProfileStores.OpenJourney(folder, () => PlayerJourney.Create(catalog, 100, BattleArena.Infrastructure.ProfileStores.Now)).Change(player =>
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

        IEnumerator BagQuantumScenario()
        {
            yield return PressVisibleWindowButton("CityBag");
            yield return PressVisibleWindowButton("BagTabQuanta");
            if (checkMode == "bag-quantum")
            {
                var other = ProfileStores.OpenProgress(CampaignCatalog.Load(), folder);
                foreach (int invalid in new[] { 2, 567, 691, 4 })
                {
                    bool rejectedHero = false;
                    try { other.ExchangeQuantum(100002, invalid, 1, 5, 0); }
                    catch (InvalidOperationException) { rejectedHero = true; }
                    Require(rejectedHero && Saved().GetItemCount(100002) == 5 && Saved().quantumExchangeRevision == 0,
                        "Domain accepted a wrong faction, class or locked hero");
                }
                yield return PressVisibleWindowButton("BagStack100011");
                yield return PressVisibleWindowButton("BagQuantum");
                Require(GameObject.Find("QuantumEmpty"), "Empty faction accepted another hero");
                yield return PressVisibleWindowButton("Back");
                yield return PressVisibleWindowButton("BagStack100002");
                Require(!ButtonNamed("BagSell") && other.GetBagSale(100002).Maximum == 0 &&
                    SkillDetailText("QuantumTagLabel") == "Особенность:" && SkillDetailText("QuantumTag") == "силы света",
                    "Quantum bag tag or action differs from the Russian client");
                bool rejectedSale = false;
                try { other.SellBagItem(100002, 1, 5, 0); }
                catch (InvalidOperationException) { rejectedSale = true; }
                Require(rejectedSale && Saved().GetItemCount(100002) == 5, "Bag sold an exchange-only quantum");
                yield return PressVisibleWindowButton("BagQuantum");
                Require(ButtonNamed("QuantumHero1") && !ButtonNamed("QuantumHero567") && !ButtonNamed("QuantumHero691") &&
                    !ButtonNamed("QuantumHero2"), "Wrong class or faction in common exchange");
                yield return new WaitForSecondsRealtime(.4f);
                yield return new WaitForEndOfFrame(); Capture("backpack-quantum-heroes.png");
                yield return PressVisibleWindowButton("QuantumHero1");
                yield return PressVisibleWindowButton("Back");
                yield return PressVisibleWindowButton("QuantumHero1");
                yield return PressVisibleWindowButton("ExchangePlus");
                yield return PressVisibleWindowButton("ExchangePlus");
                Require(SkillDetailText("QuantumSpent") == "×3" && SkillDetailText("QuantumReceived") == "×3",
                    "Incorrect exchange ratio");
                yield return new WaitForSecondsRealtime(.42f);
                yield return new WaitForEndOfFrame(); Capture("backpack-quantum-exchange.png");
                var foreign = ProfileStores.OpenProgress(CampaignCatalog.Load(), folder);
                var gold = Saved().coins;
                yield return PressVisibleWindowButton("ConfirmQuantumExchange");
                var reward = GameObject.Find("ReceivedQuantum");
                Require(reward && !reward.GetComponent<CanvasGroup>().blocksRaycasts, "Missing quantum reward animation");
                var origin = reward.transform.position;
                yield return new WaitForSecondsRealtime(.18f);
                Require(reward && Vector3.Distance(origin, reward.transform.position) > 1, "Received quantum did not move");
                yield return new WaitForSecondsRealtime(.85f);
                Require(!reward, "Quantum reward animation did not finish");
                Require(Saved().GetItemCount(100002) == 2 && Saved().GetItemCount(124) == 3 && Saved().coins == gold,
                    "Paid incorrect amount or exchanged a different hero");
                bool rejected = false;
                try { foreign.ExchangeQuantum(100002, 1, 3, 5, 0); }
                catch (InvalidOperationException) { rejected = true; }
                Require(rejected, "Accepted a repeated exchange");
                yield return PressVisibleWindowButton("BagStack100023");
                yield return PressVisibleWindowButton("BagQuantum");
                Require(ButtonNamed("QuantumHero567") && !ButtonNamed("QuantumHero1") && !ButtonNamed("QuantumHero691"),
                    "Legendary exchange admitted the wrong class");
                yield return PressVisibleWindowButton("QuantumHero567");
                yield return PressVisibleWindowButton("ConfirmQuantumExchange");
            }
            yield return PressVisibleWindowButton("BagStack124");
            var shot = GameObject.Find("BagDetail").transform.Find("QuantumMask/StonePortrait").GetComponent<RawImage>();
            Require(shot.texture && Saved().GetItemCount(124) == 3 && Saved().GetItemCount(1066) == 1 &&
                Saved().GetItemCount(100023) == 0 && Saved().GetItemCount(100011) == 1 &&
                Saved().GetItemCount(100002) == 2 && Saved().quantumExchangeRevision == 2,
                "Personal quantum portrait, balance or revision lost on reopen");
            yield return PressVisibleWindowButton("Back");
            yield return AwaitButton("CityBag");
        }
    }
}
#endif
