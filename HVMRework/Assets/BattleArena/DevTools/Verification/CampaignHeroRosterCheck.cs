#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignHeroRosterCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignHeroRosterCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareHeroRosterCheck()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.landingMap=LandingMap.City;
                p.introductoryBattleWon=true;
                p.sideIntroductionLinesRead=2;
                p.completedStages.AddRange(new[]{1,2,3});
                p.chapterAnnouncementsThrough=1;
                p.Hero(1).equipment=new[]{102};
                p.teamLevel=p.teamRewardClaimedThrough=p.teamRewardEarnedThrough=core.checkMode=="hero-roster-low"?14:15;
                if(core.checkMode!="hero-roster-empty") p.AddItem(127,10);
                if(core.checkMode=="hero-roster-low")
                {
                    p.Hero(2).level=4;
                    p.Hero(1).level=p.Hero(45).level=3;
                    p.AddItem(101,2);
                }
            });
        }

        internal IEnumerator HeroRosterScenario()
        {
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CityHeroes");
            var scroll=GameObject.Find("Roster").GetComponent<ScrollRect>();
            CampaignPlayerCheck.Require(scroll.content.Find("Plate1/Quanta") && !scroll.content.Find("Separator1") &&
                !scroll.content.Find("Separator0") && scroll.content.Find("Separator2"),"Incorrect recruitment sections.");
            if(core.checkMode=="hero-roster-low")
            {
                CampaignPlayerCheck.Require(GameObject.Find("RosterTitle") && !CampaignPlayerCheck.ButtonNamed("RosterFilter0"),"Level 14 exposed faction filters.");
                CampaignPlayerCheck.Require(scroll.content.Find("Plate4/RosterNotice") && scroll.content.Find("Plate4/Quanta").GetComponent<Text>().text=="10/10","Summon progress is missing.");
                CampaignPlayerCheck.Require(scroll.content.Find("Plate4/Portrait4").GetComponent<RawImage>().texture.name=="HeroRaven_rare_1","Raven has the wrong recruitment portrait.");
                CampaignPlayerCheck.Require(scroll.content.Find("Plate1/Quanta").GetComponent<Text>().text=="0/50","Owned progress differs from the next tier.");
                yield return new WaitForSecondsRealtime(.45f); core.Capture("hero-roster-early.png");
                var wheel=new PointerEventData(EventSystem.current){scrollDelta=new Vector2(0,-8)};
                ExecuteEvents.Execute(scroll.gameObject,wheel,ExecuteEvents.scrollHandler);
                yield return null;
                float saved=scroll.verticalNormalizedPosition;
                CampaignPlayerCheck.Require(saved<.999f,"Scrolling the roster did not move.");
                var button=scroll.content.GetComponentsInChildren<Button>().First(b=>
                {
                    var rect=(RectTransform)b.transform;
                    var p=scroll.viewport.InverseTransformPoint(rect.TransformPoint(rect.rect.center));
                    return scroll.viewport.rect.Contains(p) && b.name.StartsWith("CollectionHero",StringComparison.Ordinal);
                });
                yield return new WaitForEndOfFrame(); core.Capture("hero-roster-events.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton(button.name);
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                scroll=GameObject.Find("Roster").GetComponent<ScrollRect>();
                CampaignPlayerCheck.Require(Mathf.Abs(scroll.verticalNormalizedPosition-saved)<.001f,"Hero details lost the roster scroll position.");
                var bar=GameObject.Find("RosterScrollbar").GetComponent<Scrollbar>();
                var handle=bar.handleRect;
                var start=RectTransformUtility.WorldToScreenPoint(null,handle.TransformPoint(handle.rect.center));
                var drag=new PointerEventData(EventSystem.current){position=start,pressPosition=start,button=PointerEventData.InputButton.Left};
                var hits=new System.Collections.Generic.List<RaycastResult>();
                EventSystem.current.RaycastAll(drag,hits);
                CampaignPlayerCheck.Require(hits.Count>0 && ExecuteEvents.GetEventHandler<IDragHandler>(hits[0].gameObject)==bar.gameObject,
                    "The scrollbar thumb is not reachable by pointer.");
                ExecuteEvents.Execute(bar.gameObject,drag,ExecuteEvents.pointerDownHandler);
                ExecuteEvents.Execute(bar.gameObject,drag,ExecuteEvents.beginDragHandler);
                drag.position=start+Vector2.down*35;
                ExecuteEvents.Execute(bar.gameObject,drag,ExecuteEvents.dragHandler);
                ExecuteEvents.Execute(bar.gameObject,drag,ExecuteEvents.pointerUpHandler);
                yield return null;
                CampaignPlayerCheck.Require(scroll.verticalNormalizedPosition<saved-.01f,"Dragging the thumb did not scroll the list.");
            }
            else
            {
                bool available=core.checkMode=="hero-roster-filters";
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("RosterFilter0") && !GameObject.Find("RosterTitle") &&
                    (CampaignPlayerCheck.ButtonNamed("RosterFilter1")!=null)==available,"Notification tab is out of sync.");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RosterFilter10");
                CampaignPlayerCheck.Require(GameObject.Find("FilterName").GetComponent<Text>().text=="Силы света" &&
                    CampaignPlayerCheck.ButtonNamed("CollectionHero1") && !CampaignPlayerCheck.ButtonNamed("CollectionHero4"),"Faction filtering leaked heroes or omitted the heading.");
                yield return new WaitForSecondsRealtime(.4f); core.Capture("hero-roster-light.png");
                if(available)
                {
                    yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RosterFilter1");
                    scroll=GameObject.Find("Roster").GetComponent<ScrollRect>();
                    CampaignPlayerCheck.Require(scroll.content.Find("Plate4") && !scroll.content.Find("Plate1") &&
                        !GameObject.Find("FilterName"),"Notification filter contains unrelated heroes.");
                    yield return new WaitForEndOfFrame(); core.Capture("hero-roster-notices.png");
                    yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CollectionHero4");
                    yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HeroSheetClose");
                    if(!CampaignPlayerCheck.ButtonNamed("RosterFilter0")) yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                    CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("RosterFilter1") && CampaignPlayerCheck.ButtonNamed("CollectionHero1") && core.Saved().Hero(4)!=null,
                        "Claiming the last notification failed to restore All.");
                }
            }
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            yield return CampaignPlayerCheck.AwaitButton("CityHeroes");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CityHeroes");
            scroll=GameObject.Find("Roster").GetComponent<ScrollRect>();
            CampaignPlayerCheck.Require(scroll.verticalNormalizedPosition>.999f && !GameObject.Find("FilterName"),"Fresh city entry retained a stale filter or scroll.");
        }
    }
}
#endif
