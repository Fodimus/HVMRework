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
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareBagSale()
        {
            if (File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            var stages=CampaignCatalog.Load();
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(stages,100, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.coins=1000;
                p.introductoryBattleWon=true;
                p.Hero(1).equipment=new[]{102};
                p.AddItem(102,checked(4-(int)p.GetItemCount(102)));
                p.AddItem(4000,checked(1-(int)p.GetItemCount(4000)));
            });
        }

        IEnumerator BagSaleScenario(string mode)
        {
            yield return AwaitButton("Inventory");
            Click("Inventory");
            yield return null;
            if (!ButtonNamed("BagTabEquipment"))
            {
                yield return AwaitButton("OpenBag");
                Click("OpenBag");
            }
            yield return AwaitButton("BagStack102");
            var profile = Saved();
            Require(profile.Hero(1).equipment.Contains(102), "Fixture must contain a worn Rune of the Conqueror.");
            if (mode == "bag-sale")
            {
                Require(profile.coins == 1000 && profile.items.Single(i => i.id == 102).count == 4,
                    "Fixture must contain 1000 gold and four loose runes.");
                Click("BagTabItems"); yield return null;
                Require(!ButtonNamed("BagStack102"), "Equipment appeared in the Items tab.");
                Click("BagStack4000");
                yield return null;
                Require(!ButtonNamed("BagSell"), "A zero-price mining pick can be sold.");
                Click("BagTabEquipment"); yield return null;
                Click("BagStack102");
                yield return null;
                yield return new WaitForEndOfFrame();
                Capture("bag-equipment-tab.png");
                Click("BagSell");
                yield return AwaitButton("ConfirmSale");
                var slider = GameObject.Find("SaleSlider").GetComponent<Slider>();
                slider.value = 1;
                Require(GameObject.Find("SaleCount").GetComponent<Text>().text == "4", "Slider did not select the full stack.");
                Click("SaleMinus");
                Click("SaleMinus");
                Click("SalePlus");
                Require(GameObject.Find("SaleCount").GetComponent<Text>().text == "3" &&
                    GameObject.Find("SaleTotal").GetComponent<Text>().text.Contains("150"), "Selected count or quote is incorrect.");
                yield return new WaitForEndOfFrame();
                Capture("bag-sale-confirm.png");
                Click("ConfirmSale");
                yield return AwaitButton("BagStack102");
                Require(GameObject.Find("Notice").GetComponent<Text>().text.Contains("150"), "Sale receipt missing.");
            }
            var saved = Saved();
            Require(saved.coins == 1150 && saved.items.Single(i => i.id == 102).count == 1 &&
                saved.Hero(1).equipment.Contains(102) && saved.items.Single(i => i.id == 4000).count == 1 &&
                saved.bagSaleRevision == 1, "Sale, individual stocks, wallet or equipped copy failed to persist.");
            yield return new WaitForEndOfFrame();
            Capture(mode + ".png");
        }
    }
}
#endif
