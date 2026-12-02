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
    internal sealed class CampaignTitanCollectionCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignTitanCollectionCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareTitanCollection()
        {
            var store = ProfileStores.OpenJourney(core.folder, ()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>{
                p.teamLevel = core.checkMode=="titan-collection-locked" ? 39 : 40;
                p.teamRewardEarnedThrough = p.teamRewardClaimedThrough = p.teamLevel;
                p.introductoryBattleWon = true;
                p.landingMap = LandingMap.City;
                // A saved inventory fixture, credited through the normal item ledger.
                if (core.checkMode!="titan-collection-locked" && p.GetItemCount(158)==0) p.AddItem(158,3);
            });
        }

        internal 
        static string TitanLabel(string name) => GameObject.Find(name)?.GetComponent<Text>()?.text;

        internal 
        static void PointReceivesPress(int id)
        {
            var target=CampaignPlayerCheck.ButtonNamed("TitanPoint"+id);
            var rect=(RectTransform)target.transform;
            Vector2 point=RectTransformUtility.WorldToScreenPoint(null,rect.TransformPoint(rect.rect.center));
            var hits=new List<RaycastResult>();
            EventSystem.current.RaycastAll(new PointerEventData(EventSystem.current){position=point},hits);
            CampaignPlayerCheck.Require(hits.Count>0 && hits[0].gameObject.GetComponentInParent<Button>()==target,
                "Point "+id+" is outside the map or covered by another marker.");
        }

        internal IEnumerator InspectTitanMap()
        {
            yield return CampaignPlayerCheck.AwaitButton("TitanHome3");
            CampaignPlayerCheck.Require(GameObject.Find("Титаны") && CampaignPlayerCheck.ButtonNamed("TitanHome1") && CampaignPlayerCheck.ButtonNamed("TitanHome4"),"Missing titan city links.");
            core.Capture("titan-home-v26.png");
            foreach(int id in new[]{2,5,7})
            {
                CampaignPlayerCheck.Click("TitanHome"+id); yield return null;
                CampaignPlayerCheck.Require(TitanLabel("TitanClosedTitle")==TitanMapCatalog.HomeName(id), "Wrong unavailable building.");
                CampaignPlayerCheck.Click("Back"); yield return null;
            }
            CampaignPlayerCheck.Click("TitanHome4"); yield return null;
            CampaignPlayerCheck.Require(!string.IsNullOrEmpty(TitanLabel("TitanStockEmpty")),"Zero quanta inventory is not visible.");
            CampaignPlayerCheck.Click("TitanStockAll"); yield return null;
            for (int id=5001;id<=5039;id++)
                CampaignPlayerCheck.Require(TitanLabel("TitanItemCount"+id)=="В наличии: 0","Wrong titan stone balance "+id);
            CampaignPlayerCheck.Click("TitanStockPotions"); yield return null;
            int[] potionIds={158,159,160,161,168,217};
            for (int i=0;i<potionIds.Length;i++)
                CampaignPlayerCheck.Require(TitanLabel("TitanItemXp"+potionIds[i])==(100<<i)+" опыта","Wrong titan potion XP.");
            CampaignPlayerCheck.Require(TitanLabel("TitanItemName158")=="Малое зелье опыта Титанов" && TitanLabel("TitanItemCount158")=="В наличии: 3",
                "Took a potion from the hero inventory or lost the player's stock.");
            core.Capture("titan-inventory-v26.png");
            CampaignPlayerCheck.Click("TitanStockHeld"); yield return null;
            CampaignPlayerCheck.Require(GameObject.Find("TitanItem158") && !GameObject.Find("TitanItem159"),"Inventory filter shows unowned items.");
            CampaignPlayerCheck.Click("Back"); yield return null;
            CampaignPlayerCheck.Click("TitanHome3"); yield return null;
            var data=TitanMapCatalog.Load();
            CampaignPlayerCheck.Require(data.Width==2901 && data.Height==1981 && data.Points.Length==96 && data.Home.Length==6,"Unexpected map inventory.");
            Canvas.ForceUpdateCanvases();
            foreach(var p in data.Points)
            {
                CampaignPlayerCheck.Require(p.Id==p.Opponent && GameObject.Find("TitanFlag"+p.Id).GetComponent<RawImage>().texture,
                    "Missing flag or wrong opponent "+p.Id);
                PointReceivesPress(p.Id);
            }
            core.Capture("titan-pve-v26.png");
            foreach(int id in new[]{1,21,23,24,25,96})
            {
                CampaignPlayerCheck.Click("TitanPoint"+id); yield return null;
                string type=TitanMapCatalog.TypeName(data.Points[id-1].Kind);
                CampaignPlayerCheck.Require(TitanLabel("TitanPointType")==type && TitanLabel("TitanOpponent")=="Противник №"+id, "Wrong encounter "+id);
                if (id<96) { CampaignPlayerCheck.Click("Back"); yield return null; }
            }
            CampaignPlayerCheck.Click("TitanMapZoomIn"); yield return null;
            var viewport=GameObject.Find("TitanViewport").GetComponent<ScrollRect>();
            Canvas.ForceUpdateCanvases();
            PointReceivesPress(96);
            core.Capture("titan-boss-96-v26.png");
            var drag=new PointerEventData(EventSystem.current) {button=PointerEventData.InputButton.Left,
                position=RectTransformUtility.WorldToScreenPoint(null,viewport.viewport.TransformPoint(viewport.viewport.rect.center))};
            ExecuteEvents.Execute(viewport.gameObject,drag,ExecuteEvents.beginDragHandler);
            drag.position+=new Vector2(112,76);
            ExecuteEvents.Execute(viewport.gameObject,drag,ExecuteEvents.dragHandler);
            ExecuteEvents.Execute(viewport.gameObject,drag,ExecuteEvents.endDragHandler);
            yield return null;
            Vector2 offset=viewport.content.anchoredPosition, norm=viewport.normalizedPosition;
            CampaignPlayerCheck.Require(Mathf.Abs(norm.x-.5f)>.05f && Mathf.Abs(norm.y-.5f)>.05f,"Drag did not pan the PvE map.");
            CampaignPlayerCheck.Click("Back"); yield return null;
            CampaignPlayerCheck.Require(!GameObject.Find("TitanOpponent") &&
                Vector2.Distance(GameObject.Find("TitanViewport").GetComponent<ScrollRect>().content.anchoredPosition,offset)<1,
                "Closing point details moved the map.");
            CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("TitanHome3"); CampaignPlayerCheck.Click("TitanHome3"); yield return null;
            CampaignPlayerCheck.Require(Vector2.Distance(GameObject.Find("TitanViewport").GetComponent<ScrollRect>().content.anchoredPosition,offset)<1,
                "Home lost the zoomed map position.");
            CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("TitanHome1");
            CampaignPlayerCheck.Click("TitanHome1"); yield return null;
        }

        internal IEnumerator TitanCollectionScenario()
        {
            yield return CampaignPlayerCheck.AwaitButton("CityBuilding28");
            bool gated = core.checkMode=="titan-collection-locked";
            var cityButton = CampaignPlayerCheck.ButtonNamed("CityBuilding28");
            CampaignPlayerCheck.Require(cityButton && cityButton.GetComponentInChildren<Text>().text==
                (gated?"Титаны · ур. 40":"Титаны"), "Incorrect titan gate label in the city.");
            CampaignPlayerCheck.Click("CityBuilding28");
            yield return null;
            if (gated)
            {
                CampaignPlayerCheck.Require(TitanLabel("TitanGate")=="Открывается на 40-м уровне команды" && !CampaignPlayerCheck.ButtonNamed("Titan6001"),
                    "Tier 39 opened the roster or failed to identify level 40.");
                core.Capture("titan-39-gate.png");
            }
            else
            {
                yield return InspectTitanMap();
                var catalog = new TitanCollectionCatalog(FighterCatalog.Load());
                CampaignPlayerCheck.Require(catalog.All.Length==39 && catalog.All.Sum(t=>t.Fighter.AssignedSkills.Count)==253,
                    "The published roster changed.");
                core.Capture("titan-40-collection.png");
                int[] expected = {7,8,9,7,8};
                for (int i=0; i<expected.Length; i++)
                {
                    string element = TitanCollectionCatalog.Elements[i];
                    CampaignPlayerCheck.Click("TitanFilter"+element);
                    yield return null;
                    CampaignPlayerCheck.Require(catalog.Filter(element).Length==expected[i] &&
                        catalog.All.All(t=>(CampaignPlayerCheck.ButtonNamed("Titan"+t.Id)!=null)==(t.Element==element)),
                        "A faction filter leaked or omitted titans: "+element);
                    var first = catalog.Filter(element)[0];
                    CampaignPlayerCheck.Click("Titan"+first.Id);
                    yield return null;
                    CampaignPlayerCheck.Require(TitanLabel("TitanTitle")==first.Name && TitanLabel("TitanElement")==TitanCollectionCatalog.ElementName(element),
                        "Wrong titan in the filtered card.");
                    CampaignPlayerCheck.Click("Back");
                    yield return null;
                    CampaignPlayerCheck.Require(TitanLabel("TitanPage")==expected[i]+" титанов  ·  1 / 1", "Back lost an elemental filter.");
                }
                CampaignPlayerCheck.Click("TitanFilterall");
                yield return null;
                int renderedSkills=0;
                for (int i=0; i<catalog.All.Length; i++)
                {
                    if (i>0 && i%12==0) { CampaignPlayerCheck.Click("TitanNext"); yield return null; }
                    var titan = catalog.All[i];
                    var portrait = CampaignPlayerCheck.ButtonNamed("Titan"+titan.Id)?.GetComponentsInChildren<RawImage>()
                        .FirstOrDefault(x=>x.name=="Portrait");
                    CampaignPlayerCheck.Require(portrait && portrait.texture==titan.Fighter.LoadPortrait(), "Missing or incorrect roster portrait "+titan.Id);
                    CampaignPlayerCheck.Click("Titan"+titan.Id);
                    yield return null;
                    CampaignPlayerCheck.Require(TitanLabel("TitanTitle")==titan.Name && !string.IsNullOrEmpty(TitanLabel("TitanStatHP")), "Empty titan card.");
                    if (titan.Id==6001)
                    {
                        CampaignPlayerCheck.Require(titan.Name=="Титан Апокалипсис" && TitanLabel("TitanStatHP")=="247,5", "Wrong baseline health.");
                        core.Capture("titan-40-info.png");
                    }
                    CampaignPlayerCheck.Click("TitanSkills");
                    yield return null;
                    foreach (var slot in titan.Fighter.AssignedSkills)
                    {
                        CampaignPlayerCheck.Click("TitanSkill"+slot.SkillId);
                        yield return null;
                        CampaignPlayerCheck.Require(catalog.Fighters.TryGetSkill(slot.SkillId,out var skill), "Missing source skill.");
                        bool canPreview=skill.Fields.Flag("manual") || slot.SkillId==titan.Fighter.BasicSkillId;
                        CampaignPlayerCheck.Require((CampaignPlayerCheck.ButtonNamed("PreviewAction")!=null)==canPreview,"Wrong animation button for "+slot.SkillId);
                        if (slot.SkillId==60010) yield return core.CampaignCollectionSkillCheck.InspectCastPreview(60010,"preview-apocalypse-ultimate.png");
                        string name = TitanLabel("TitanSkillName"), description = TitanLabel("TitanSkillDescription");
                        var icon = GameObject.Find("TitanSkillIcon")?.GetComponent<RawImage>();
                        CampaignPlayerCheck.Require(icon && icon.texture && name==Collection.HeroSkillDetails.ReadName(titan.Fighter,skill) &&
                            description==Collection.HeroSkillDetails.ReadDescription(skill), "Incorrect skill card "+slot.SkillId);
                        string values = TitanLabel("TitanSkillValues");
                        if (slot.SkillId==60010)
                        {
                            CampaignPlayerCheck.Require(name=="Поток смерти" && description.Contains("максимального здоровья") &&
                                values.Contains("8 %  (+0,04 п. п./ур.)") && values.Contains("1000 ед.") &&
                                !values.Contains("Коэффициент"), "Missing or ambiguous Apocalypse percentage.");
                            core.Capture("titan-40-skill.png");
                        }
                        if (slot.SkillId==60011 || slot.SkillId==60021)
                        {
                            string expectedPower = slot.SkillId==60011 ? "1000 HP  (+15 HP/ур.)" : "1600 HP  (+17,5 HP/ур.)";
                            CampaignPlayerCheck.Require(values.Contains(expectedPower) && values.Contains("0,5 × физической атаки") &&
                                values.Contains("3 с"), "Incorrect basic attack formula "+slot.SkillId);
                            if (slot.SkillId==60021) core.Capture("titan-40-basic.png");
                        }
                        if (slot.SkillId==60110)
                            CampaignPlayerCheck.Require(values.Contains("Время действия   5 с  (+0,025 с/ур.)"), "Missing published duration growth.");
                        if (slot.SkillId==60140)
                        {
                            CampaignPlayerCheck.Require(values.Contains("400 HP  (+100 HP/ур.)") && values.Contains("0,75 × физической атаки") &&
                                values.Contains("250 HP  (+250 HP/ур.)") && values.Contains("+750 HP/ур. (×3)"),
                                "Avalanche combined unrelated damage and healing channels.");
                            var body = GameObject.Find("TitanSkillBody").GetComponent<ScrollRect>();
                            Canvas.ForceUpdateCanvases();
                            CampaignPlayerCheck.Require(body.verticalScrollbar && body.content.rect.height>body.viewport.rect.height &&
                                body.verticalNormalizedPosition>.99f,"Long titan card lacks a usable scroll range.");
                            core.Capture("titan-40-avalanche.png");
                            var wheel = new PointerEventData(EventSystem.current) { scrollDelta=new Vector2(0,-120) };
                            ExecuteEvents.Execute(body.gameObject,wheel,ExecuteEvents.scrollHandler);
                            yield return null;
                            Canvas.ForceUpdateCanvases();
                            CampaignPlayerCheck.Require(body.verticalNormalizedPosition<.01f &&
                                Mathf.Abs(body.content.rect.height-body.viewport.rect.height-body.content.anchoredPosition.y)<2,
                                "Could not reach the last line of Avalanche at 16:9.");
                            core.Capture("titan-40-avalanche-scroll.png");
                        }
                        renderedSkills++;
                    }
                    CampaignPlayerCheck.Click("Back");
                    yield return null;
                    CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Titan"+titan.Id) && TitanLabel("TitanPage")==$"39 титанов  ·  {i/12+1} / 4",
                        "Back returned to the wrong roster page.");
                }
                CampaignPlayerCheck.Require(renderedSkills==253 && !CampaignPlayerCheck.ButtonNamed("TitanNext"), "Last roster page or skill count was wrong.");
                CampaignPlayerCheck.Click("TitanPrev");
                yield return null;
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Titan6025"), "Backward pagination failed.");
                CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("TitanHome1");
                CampaignPlayerCheck.Click("TitanHome1"); yield return null;
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Titan6025"),"Returning to the collection reset its page.");
                CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("TitanHome1");
            }
            CampaignPlayerCheck.Click("Back");
            yield return CampaignPlayerCheck.AwaitButton("CityBuilding28");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("CityBuilding28") && core.Saved().teamLevel==(gated?39:40), "Return to city changed profile progress.");
        }
    }
}
#endif
