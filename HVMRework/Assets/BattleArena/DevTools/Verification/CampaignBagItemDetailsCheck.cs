#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Items;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignBagItemDetailsCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignBagItemDetailsCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareBagItemDetails()
        {
            if (File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var stages = CampaignCatalog.Load();
            ProfileStores.OpenJourney(core.folder, () => PlayerJourney.Create(stages,100, BattleArena.Infrastructure.ProfileStores.Now)).Change(p =>
            {
                p.introductoryBattleWon = true;
                p.sideIntroductionLinesRead = 2;
                p.landingMap = core.checkMode == "bag-item-claw" ? LandingMap.Chapter : LandingMap.City;
                p.items.Clear();
                p.AddItem(101,1);
                p.AddItem(116,1);
                if (core.checkMode != "bag-item-selection") return;
                p.Hero(1).equipment = new[]{102};
                p.completedStages.AddRange(new[]{1,2,3});
                foreach (int id in new[]{169,218,3010,5001,5002}) p.AddItem(id,2);
                var catalog = ItemCatalog.Load();
                for (int id = 102; id < 300; id++)
                    if (catalog.TryGetItem(id,out var item) && InventoryCategories.Of(item) == InventoryCategory.Equipment)
                        p.AddItem(id,3);
            });
        }

        internal IEnumerator BagItemDetailsScenario()
        {
            string entry = core.checkMode == "bag-item-claw" ? "Inventory" : "CityBag";
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton(entry);
            yield return new WaitForSecondsRealtime(.42f);
            if (core.checkMode == "bag-item-claw")
            {
                var panel = GameObject.Find("BagDetail").transform;
                CampaignPlayerCheck.Require(panel.Find("Name").GetComponent<Text>().text=="Отравленный коготь" &&
                    !GameObject.Find("BagStack101").transform.Find("Count"), "Expected original single claw");
                var labels = new[]{"STRENGTH","INTELLIGENCE","AGILITY"};
                for (int i=0;i<labels.Length;i++)
                {
                    var label = GameObject.Find("Stat"+labels[i]).GetComponent<Text>();
                    var value = GameObject.Find("Value"+labels[i]).GetComponent<Text>();
                    CampaignPlayerCheck.Require(Mathf.Approximately(label.rectTransform.anchoredPosition.y,-4-18*i) &&
                        value.text=="+1" && value.color.g>value.color.r && value.rectTransform.anchoredPosition.x==150,
                        "Missing ordered, separate stat for "+labels[i]);
                }
                yield return new WaitForEndOfFrame(); core.Capture("backpack-claw.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagTabScrolls");
                CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("Description").Contains("Книга камня"),"Scroll must display its recipe");
                yield return new WaitForEndOfFrame(); core.Capture("backpack-scroll.png");
            }
            else
            {
                var list = GameObject.Find("Stacks").GetComponent<ScrollRect>();
                list.verticalNormalizedPosition = 0;
                Canvas.ForceUpdateCanvases();
                var last = list.content.GetChild(list.content.childCount-1).GetComponent<Button>();
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton(last.name);
                CampaignPlayerCheck.Require(list && list.verticalNormalizedPosition<.01f && last.transform.Find("Selection").gameObject.activeSelf,
                    "Selecting a stack rebuilt the list or lost its position");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagSell");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                list = GameObject.Find("Stacks").GetComponent<ScrollRect>();
                CampaignPlayerCheck.Require(list.verticalNormalizedPosition<.01f,"Closing sale reset scroll");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagTabItems");
                list = GameObject.Find("Stacks").GetComponent<ScrollRect>();
                CampaignPlayerCheck.Require(list.content.GetChild(0).name=="BagStack218" && list.content.GetChild(1).name=="BagStack169",
                    "Expected higher-quality potion before lower-quality potion");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagTabQuanta");
                foreach (var pair in new[]{(3010,"PetDragon"),(5001,"TitanChaosBeetle"),(5002,"")})
                {
                    yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagStack"+pair.Item1);
                    var detail = GameObject.Find("BagDetail").transform;
                    var portrait = detail.Find("QuantumMask/StonePortrait").GetComponent<RawImage>();
                    CampaignPlayerCheck.Require(portrait.enabled && portrait.texture && portrait.texture.name.StartsWith(pair.Item2) &&
                        (pair.Item1!=5002 || detail.Find("LegendQuantumFrame")), "Incorrect stone portrait or frame "+pair.Item1);
                }
                yield return new WaitForEndOfFrame(); core.Capture("backpack-companion-quanta.png");
            }
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            yield return CampaignPlayerCheck.AwaitButton(entry);
        }
    }
}
#endif
