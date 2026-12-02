#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Linq;
using System.IO;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignBagSaleCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignBagSaleCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareBagSale()
        {
            if (File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var stages=CampaignCatalog.Load();
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(stages,100, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.coins=1000;
                p.introductoryBattleWon=true;
                p.Hero(1).equipment=new[]{102};
                p.AddItem(102,checked(4-(int)p.GetItemCount(102)));
                p.AddItem(4000,checked(1-(int)p.GetItemCount(4000)));
            });
        }

        internal IEnumerator BagSaleScenario(string mode)
        {
            yield return CampaignPlayerCheck.AwaitButton("Inventory");
            CampaignPlayerCheck.Click("Inventory");
            yield return null;
            if (!CampaignPlayerCheck.ButtonNamed("BagTabEquipment"))
            {
                yield return CampaignPlayerCheck.AwaitButton("OpenBag");
                CampaignPlayerCheck.Click("OpenBag");
            }
            yield return CampaignPlayerCheck.AwaitButton("BagStack102");
            var profile = core.Saved();
            CampaignPlayerCheck.Require(profile.Hero(1).equipment.Contains(102), "Fixture must contain a worn Rune of the Conqueror.");
            if (mode == "bag-sale")
            {
                CampaignPlayerCheck.Require(profile.coins == 1000 && profile.items.Single(i => i.id == 102).count == 4,
                    "Fixture must contain 1000 gold and four loose runes.");
                CampaignPlayerCheck.Click("BagTabItems"); yield return null;
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("BagStack102"), "Equipment appeared in the Items tab.");
                CampaignPlayerCheck.Click("BagStack4000");
                yield return null;
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("BagSell"), "A zero-price mining pick can be sold.");
                CampaignPlayerCheck.Click("BagTabEquipment"); yield return null;
                CampaignPlayerCheck.Click("BagStack102");
                yield return null;
                yield return new WaitForEndOfFrame();
                core.Capture("bag-equipment-tab.png");
                CampaignPlayerCheck.Click("BagSell");
                yield return CampaignPlayerCheck.AwaitButton("ConfirmSale");
                var slider = GameObject.Find("SaleSlider").GetComponent<Slider>();
                slider.value = 1;
                CampaignPlayerCheck.Require(GameObject.Find("SaleCount").GetComponent<Text>().text == "4", "Slider did not select the full stack.");
                CampaignPlayerCheck.Click("SaleMinus");
                CampaignPlayerCheck.Click("SaleMinus");
                CampaignPlayerCheck.Click("SalePlus");
                CampaignPlayerCheck.Require(GameObject.Find("SaleCount").GetComponent<Text>().text == "3" &&
                    GameObject.Find("SaleTotal").GetComponent<Text>().text.Contains("150"), "Selected count or quote is incorrect.");
                yield return new WaitForEndOfFrame();
                core.Capture("bag-sale-confirm.png");
                CampaignPlayerCheck.Click("ConfirmSale");
                yield return CampaignPlayerCheck.AwaitButton("BagStack102");
                CampaignPlayerCheck.Require(GameObject.Find("Notice").GetComponent<Text>().text.Contains("150"), "Sale receipt missing.");
            }
            var saved = core.Saved();
            CampaignPlayerCheck.Require(saved.coins == 1150 && saved.items.Single(i => i.id == 102).count == 1 &&
                saved.Hero(1).equipment.Contains(102) && saved.items.Single(i => i.id == 4000).count == 1 &&
                saved.bagSaleRevision == 1, "Sale, individual stocks, wallet or equipped copy failed to persist.");
            yield return new WaitForEndOfFrame();
            core.Capture(mode + ".png");
        }
    }
}
#endif
