#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    internal sealed class CampaignFeatureWindowCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignFeatureWindowCheck(CampaignPlayerCheck core) => this.core = core;
        // Verify input at the on-screen location, including modal stack and clipping.
        internal IEnumerator PressVisibleWindowButton(string id)
        {
            yield return CampaignPlayerCheck.AwaitButton(id);
            var button = CampaignPlayerCheck.ButtonNamed(id);
            CampaignPlayerCheck.Require(button, "No active button "+id);
            var rect=(RectTransform)button.transform;
            var position=RectTransformUtility.WorldToScreenPoint(null, rect.TransformPoint(rect.rect.center));
            var pointer=new PointerEventData(EventSystem.current) { position=position, button=PointerEventData.InputButton.Left };
            var hits=new List<RaycastResult>();
            EventSystem.current.RaycastAll(pointer,hits);
            var target=hits.Count>0 ? ExecuteEvents.GetEventHandler<IPointerClickHandler>(hits[0].gameObject) : null;
            CampaignPlayerCheck.Require(target==button.gameObject, "Hit "+(target?target.name:"nothing")+" over "+id);
            ExecuteEvents.Execute(target,pointer,ExecuteEvents.pointerDownHandler);
            yield return null;
            ExecuteEvents.Execute(target,pointer,ExecuteEvents.pointerUpHandler);
            ExecuteEvents.Execute(target,pointer,ExecuteEvents.pointerClickHandler);
            yield return null;
        }

        internal IEnumerator FeatureWindowScenario()
        {
            var initial=core.Saved();
            yield return PressVisibleWindowButton("CityHeroes");
            yield return PressVisibleWindowButton("RosterFilter10");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("CollectionHero1") && !CampaignPlayerCheck.ButtonNamed("CityBag"), "Roster filter or modal input is incorrect.");
            yield return PressVisibleWindowButton("RosterFilter0");
            yield return new WaitForEndOfFrame(); core.Capture("heroes-roster.png");
            yield return PressVisibleWindowButton("CollectionHero1");
            yield return new WaitForEndOfFrame(); core.Capture("hero-detail.png");
            var figure=GameObject.Find("AnimatedFigure")?.GetComponent<RawImage>();
            CampaignPlayerCheck.Require(figure,"Selected hero has no animated model.");
            var uv=figure.uvRect;
            yield return new WaitForSecondsRealtime(.33f);
            CampaignPlayerCheck.Require(uv!=figure.uvRect,"The selected hero remains still.");
            yield return PressVisibleWindowButton("InspectSkill10");
            CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("SkillName")=="Шаровая молния", "The hero's skill card did not open.");
            yield return PressVisibleWindowButton("Back");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("HeroEquipment"),"The skill card did not restore the selected hero.");
            yield return PressVisibleWindowButton("HeroEquipment");
            yield return new WaitForEndOfFrame(); core.Capture("hero-equipment.png");
            yield return PressVisibleWindowButton("OpenBag");
            yield return PressVisibleWindowButton("BagTabItems");
            yield return PressVisibleWindowButton("BagStack218");
            yield return new WaitForEndOfFrame(); core.Capture("backpack-items.png");
            yield return PressVisibleWindowButton("BagUse");
            yield return PressVisibleWindowButton("Dose1");
            CampaignPlayerCheck.Require(core.Saved().GetItemCount(218)==initial.GetItemCount(218)-1, "Dose did not consume exactly one potion.");
            yield return new WaitForEndOfFrame(); core.Capture("backpack-use.png");
            yield return PressVisibleWindowButton("Back");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("BagUse"),"Returning from recipients lost the selected item.");
            yield return PressVisibleWindowButton("Back");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("OpenBag"),"Bag did not return to equipment.");
            yield return PressVisibleWindowButton("Back");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("HeroStats"),"Equipment did not return to the selected hero.");
            yield return PressVisibleWindowButton("Back");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("CollectionHero1"),"Closing hero details did not restore the roster.");
            yield return PressVisibleWindowButton("Back");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("CityBag"),"Closing the roster did not restore the city.");
        }
    }
}
#endif
