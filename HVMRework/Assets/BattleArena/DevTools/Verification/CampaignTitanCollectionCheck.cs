#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Progression;
using BattleArena.Titans;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareTitanCollection()
        {
            var store = ProfileStores.OpenJourney(folder, ()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>{
                p.teamLevel = checkMode=="titan-collection-locked" ? 39 : 40;
                p.teamRewardEarnedThrough = p.teamRewardClaimedThrough = p.teamLevel;
                p.introductoryBattleWon = true;
                p.landingMap = LandingMap.City;
                // A saved inventory fixture, credited through the normal item ledger.
                if (checkMode!="titan-collection-locked" && p.GetItemCount(158)==0) p.AddItem(158,3);
            });
        }

        static string TitanLabel(string name) => GameObject.Find(name)?.GetComponent<Text>()?.text;

        static void PointReceivesPress(int id)
        {
            var target=ButtonNamed("TitanPoint"+id);
            var rect=(RectTransform)target.transform;
            Vector2 point=RectTransformUtility.WorldToScreenPoint(null,rect.TransformPoint(rect.rect.center));
            var hits=new List<RaycastResult>();
            EventSystem.current.RaycastAll(new PointerEventData(EventSystem.current){position=point},hits);
            Require(hits.Count>0 && hits[0].gameObject.GetComponentInParent<Button>()==target,
                "Point "+id+" is outside the map or covered by another marker.");
        }

        IEnumerator InspectTitanMap()
        {
            yield return AwaitButton("TitanHome3");
            Require(GameObject.Find("Титаны") && ButtonNamed("TitanHome1") && ButtonNamed("TitanHome4"),"Missing titan city links.");
            Capture("titan-home-v26.png");
            foreach(int id in new[]{2,5,7})
            {
                Click("TitanHome"+id); yield return null;
                Require(TitanLabel("TitanClosedTitle")==TitanMapCatalog.HomeName(id), "Wrong unavailable building.");
                Click("Back"); yield return null;
            }
            Click("TitanHome4"); yield return null;
            Require(!string.IsNullOrEmpty(TitanLabel("TitanStockEmpty")),"Zero quanta inventory is not visible.");
            Click("TitanStockAll"); yield return null;
            for (int id=5001;id<=5039;id++)
                Require(TitanLabel("TitanItemCount"+id)=="В наличии: 0","Wrong titan stone balance "+id);
            Click("TitanStockPotions"); yield return null;
            int[] potionIds={158,159,160,161,168,217};
            for (int i=0;i<potionIds.Length;i++)
                Require(TitanLabel("TitanItemXp"+potionIds[i])==(100<<i)+" опыта","Wrong titan potion XP.");
            Require(TitanLabel("TitanItemName158")=="Малое зелье опыта Титанов" && TitanLabel("TitanItemCount158")=="В наличии: 3",
                "Took a potion from the hero inventory or lost the player's stock.");
            Capture("titan-inventory-v26.png");
            Click("TitanStockHeld"); yield return null;
            Require(GameObject.Find("TitanItem158") && !GameObject.Find("TitanItem159"),"Inventory filter shows unowned items.");
            Click("Back"); yield return null;
            Click("TitanHome3"); yield return null;
            var data=TitanMapCatalog.Load();
            Require(data.Width==2901 && data.Height==1981 && data.Points.Length==96 && data.Home.Length==6,"Unexpected map inventory.");
            Canvas.ForceUpdateCanvases();
            foreach(var p in data.Points)
            {
                Require(p.Id==p.Opponent && GameObject.Find("TitanFlag"+p.Id).GetComponent<RawImage>().texture,
                    "Missing flag or wrong opponent "+p.Id);
                PointReceivesPress(p.Id);
            }
            Capture("titan-pve-v26.png");
            foreach(int id in new[]{1,21,23,24,25,96})
            {
                Click("TitanPoint"+id); yield return null;
                string type=TitanMapCatalog.TypeName(data.Points[id-1].Kind);
                Require(TitanLabel("TitanPointType")==type && TitanLabel("TitanOpponent")=="Противник №"+id, "Wrong encounter "+id);
                if (id<96) { Click("Back"); yield return null; }
            }
            Click("TitanMapZoomIn"); yield return null;
            var viewport=GameObject.Find("TitanViewport").GetComponent<ScrollRect>();
            Canvas.ForceUpdateCanvases();
            PointReceivesPress(96);
            Capture("titan-boss-96-v26.png");
            var drag=new PointerEventData(EventSystem.current) {button=PointerEventData.InputButton.Left,
                position=RectTransformUtility.WorldToScreenPoint(null,viewport.viewport.TransformPoint(viewport.viewport.rect.center))};
            ExecuteEvents.Execute(viewport.gameObject,drag,ExecuteEvents.beginDragHandler);
            drag.position+=new Vector2(112,76);
            ExecuteEvents.Execute(viewport.gameObject,drag,ExecuteEvents.dragHandler);
            ExecuteEvents.Execute(viewport.gameObject,drag,ExecuteEvents.endDragHandler);
            yield return null;
            Vector2 offset=viewport.content.anchoredPosition, norm=viewport.normalizedPosition;
            Require(Mathf.Abs(norm.x-.5f)>.05f && Mathf.Abs(norm.y-.5f)>.05f,"Drag did not pan the PvE map.");
            Click("Back"); yield return null;
            Require(!GameObject.Find("TitanOpponent") &&
                Vector2.Distance(GameObject.Find("TitanViewport").GetComponent<ScrollRect>().content.anchoredPosition,offset)<1,
                "Closing point details moved the map.");
            Click("Back"); yield return AwaitButton("TitanHome3"); Click("TitanHome3"); yield return null;
            Require(Vector2.Distance(GameObject.Find("TitanViewport").GetComponent<ScrollRect>().content.anchoredPosition,offset)<1,
                "Home lost the zoomed map position.");
            Click("Back"); yield return AwaitButton("TitanHome1");
            Click("TitanHome1"); yield return null;
        }

        IEnumerator TitanCollectionScenario()
        {
            yield return AwaitButton("CityBuilding28");
            bool gated = checkMode=="titan-collection-locked";
            var cityButton = ButtonNamed("CityBuilding28");
            Require(cityButton && cityButton.GetComponentInChildren<Text>().text==
                (gated?"Титаны · ур. 40":"Титаны"), "Incorrect titan gate label in the city.");
            Click("CityBuilding28");
            yield return null;
            if (gated)
            {
                Require(TitanLabel("TitanGate")=="Открывается на 40-м уровне команды" && !ButtonNamed("Titan6001"),
                    "Tier 39 opened the roster or failed to identify level 40.");
                Capture("titan-39-gate.png");
            }
            else
            {
                yield return InspectTitanMap();
                var catalog = new TitanCollectionCatalog(FighterCatalog.Load());
                Require(catalog.All.Length==39 && catalog.All.Sum(t=>t.Fighter.AssignedSkills.Count)==253,
                    "The published roster changed.");
                Capture("titan-40-collection.png");
                int[] expected = {7,8,9,7,8};
                for (int i=0; i<expected.Length; i++)
                {
                    string element = TitanCollectionCatalog.Elements[i];
                    Click("TitanFilter"+element);
                    yield return null;
                    Require(catalog.Filter(element).Length==expected[i] &&
                        catalog.All.All(t=>(ButtonNamed("Titan"+t.Id)!=null)==(t.Element==element)),
                        "A faction filter leaked or omitted titans: "+element);
                    var first = catalog.Filter(element)[0];
                    Click("Titan"+first.Id);
                    yield return null;
                    Require(TitanLabel("TitanTitle")==first.Name && TitanLabel("TitanElement")==TitanCollectionCatalog.ElementName(element),
                        "Wrong titan in the filtered card.");
                    Click("Back");
                    yield return null;
                    Require(TitanLabel("TitanPage")==expected[i]+" титанов  ·  1 / 1", "Back lost an elemental filter.");
                }
                Click("TitanFilterall");
                yield return null;
                int renderedSkills=0;
                for (int i=0; i<catalog.All.Length; i++)
                {
                    if (i>0 && i%12==0) { Click("TitanNext"); yield return null; }
                    var titan = catalog.All[i];
                    var portrait = ButtonNamed("Titan"+titan.Id)?.GetComponentsInChildren<RawImage>()
                        .FirstOrDefault(x=>x.name=="Portrait");
                    Require(portrait && portrait.texture==titan.Fighter.LoadPortrait(), "Missing or incorrect roster portrait "+titan.Id);
                    Click("Titan"+titan.Id);
                    yield return null;
                    Require(TitanLabel("TitanTitle")==titan.Name && !string.IsNullOrEmpty(TitanLabel("TitanStatHP")), "Empty titan card.");
                    if (titan.Id==6001)
                    {
                        Require(titan.Name=="Титан Апокалипсис" && TitanLabel("TitanStatHP")=="247,5", "Wrong baseline health.");
                        Capture("titan-40-info.png");
                    }
                    Click("TitanSkills");
                    yield return null;
                    foreach (var slot in titan.Fighter.AssignedSkills)
                    {
                        Click("TitanSkill"+slot.SkillId);
                        yield return null;
                        Require(catalog.Fighters.TryGetSkill(slot.SkillId,out var skill), "Missing source skill.");
                        bool canPreview=skill.Fields.Flag("manual") || slot.SkillId==titan.Fighter.BasicSkillId;
                        Require((ButtonNamed("PreviewAction")!=null)==canPreview,"Wrong animation button for "+slot.SkillId);
                        if (slot.SkillId==60010) yield return InspectCastPreview(60010,"preview-apocalypse-ultimate.png");
                        string name = TitanLabel("TitanSkillName"), description = TitanLabel("TitanSkillDescription");
                        var icon = GameObject.Find("TitanSkillIcon")?.GetComponent<RawImage>();
                        Require(icon && icon.texture && name==Collection.HeroSkillDetails.ReadName(titan.Fighter,skill) &&
                            description==Collection.HeroSkillDetails.ReadDescription(skill), "Incorrect skill card "+slot.SkillId);
                        string values = TitanLabel("TitanSkillValues");
                        if (slot.SkillId==60010)
                        {
                            Require(name=="Поток смерти" && description.Contains("максимального здоровья") &&
                                values.Contains("8 %  (+0,04 п. п./ур.)") && values.Contains("1000 ед.") &&
                                !values.Contains("Коэффициент"), "Missing or ambiguous Apocalypse percentage.");
                            Capture("titan-40-skill.png");
                        }
                        if (slot.SkillId==60011 || slot.SkillId==60021)
                        {
                            string expectedPower = slot.SkillId==60011 ? "1000 HP  (+15 HP/ур.)" : "1600 HP  (+17,5 HP/ур.)";
                            Require(values.Contains(expectedPower) && values.Contains("0,5 × физической атаки") &&
                                values.Contains("3 с"), "Incorrect basic attack formula "+slot.SkillId);
                            if (slot.SkillId==60021) Capture("titan-40-basic.png");
                        }
                        if (slot.SkillId==60110)
                            Require(values.Contains("Время действия   5 с  (+0,025 с/ур.)"), "Missing published duration growth.");
                        if (slot.SkillId==60140)
                        {
                            Require(values.Contains("400 HP  (+100 HP/ур.)") && values.Contains("0,75 × физической атаки") &&
                                values.Contains("250 HP  (+250 HP/ур.)") && values.Contains("+750 HP/ур. (×3)"),
                                "Avalanche combined unrelated damage and healing channels.");
                            var body = GameObject.Find("TitanSkillBody").GetComponent<ScrollRect>();
                            Canvas.ForceUpdateCanvases();
                            Require(body.verticalScrollbar && body.content.rect.height>body.viewport.rect.height &&
                                body.verticalNormalizedPosition>.99f,"Long titan card lacks a usable scroll range.");
                            Capture("titan-40-avalanche.png");
                            var wheel = new PointerEventData(EventSystem.current) { scrollDelta=new Vector2(0,-120) };
                            ExecuteEvents.Execute(body.gameObject,wheel,ExecuteEvents.scrollHandler);
                            yield return null;
                            Canvas.ForceUpdateCanvases();
                            Require(body.verticalNormalizedPosition<.01f &&
                                Mathf.Abs(body.content.rect.height-body.viewport.rect.height-body.content.anchoredPosition.y)<2,
                                "Could not reach the last line of Avalanche at 16:9.");
                            Capture("titan-40-avalanche-scroll.png");
                        }
                        renderedSkills++;
                    }
                    Click("Back");
                    yield return null;
                    Require(ButtonNamed("Titan"+titan.Id) && TitanLabel("TitanPage")==$"39 титанов  ·  {i/12+1} / 4",
                        "Back returned to the wrong roster page.");
                }
                Require(renderedSkills==253 && !ButtonNamed("TitanNext"), "Last roster page or skill count was wrong.");
                Click("TitanPrev");
                yield return null;
                Require(ButtonNamed("Titan6025"), "Backward pagination failed.");
                Click("Back"); yield return AwaitButton("TitanHome1");
                Click("TitanHome1"); yield return null;
                Require(ButtonNamed("Titan6025"),"Returning to the collection reset its page.");
                Click("Back"); yield return AwaitButton("TitanHome1");
            }
            Click("Back");
            yield return AwaitButton("CityBuilding28");
            Require(ButtonNamed("CityBuilding28") && Saved().teamLevel==(gated?39:40), "Return to city changed profile progress.");
        }
    }
}
#endif
