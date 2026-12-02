#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.IO;
using BattleArena.Campaign;
using BattleArena.Pets;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignBagPotionCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignBagPotionCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareBagDose()
        {
            if (File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var stages=CampaignCatalog.Load();
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(stages,100, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=core.checkMode switch {
                    "bag-dose-pet"=>65,"feature-windows"=>global::BattleArena.Presentation.CollectionRosterView.CollectionFilterLevel,_=>14
                };
                p.introductoryBattleWon=true;
                p.landingMap=LandingMap.City;
                p.Hero(1).level=16; p.Hero(1).experience=44;
                p.AddItem(218,4);
                p.AddItem(169,9);
                if (core.checkMode=="bag-dose-pet") p.PlayerJourneyPetProgress.EnsurePetSystem().roster.Add(new PetProgress {
                    id=5113,level=1,stars=2,rank=2,connectionLevel=1 });
            });
        }

        internal IEnumerator BagDoseScenario()
        {
            yield return CampaignPlayerCheck.AwaitButton("CityBag"); CampaignPlayerCheck.Click("CityBag");
            yield return CampaignPlayerCheck.AwaitButton("BagTabItems"); CampaignPlayerCheck.Click("BagTabItems"); yield return null;
            yield return CampaignPlayerCheck.AwaitButton("BagStack218"); CampaignPlayerCheck.Click("BagStack218");
            yield return CampaignPlayerCheck.AwaitButton("BagUse"); yield return new WaitForEndOfFrame(); core.Capture("bag-potion-tab.png"); CampaignPlayerCheck.Click("BagUse");
            yield return CampaignPlayerCheck.AwaitButton("BagPotionPets"); CampaignPlayerCheck.Click("BagPotionPets"); yield return null;
            if (core.checkMode=="bag-dose-pet")
            {
                yield return CampaignPlayerCheck.AwaitButton("Dose5113");
                long initial=core.Saved().pets.revision;
                CampaignPlayerCheck.Click("Dose5113"); yield return null;
                var after=core.Saved();
                var pet=after.PlayerJourneyPetProgress.GetPet(5113);
                long gained=pet.experience;
                var catalog=PetCatalog.Load();
                for (int l=1;l<pet.level;l++) gained+=catalog.ExperienceRequired(l);
                CampaignPlayerCheck.Require(after.GetItemCount(218)==3 && after.GetItemCount(169)==9 && gained==120 &&
                    after.pets.revision==initial+1 && after.Hero(1).level==16,"Wrong pet potion, XP or recipient");
                core.Capture("bag-dose-pet.png");
                yield break;
            }
            CampaignPlayerCheck.Require(GameObject.Find("Empty"),"Early guest should have an empty pet tab");
            CampaignPlayerCheck.Click("BagPotionHeroes"); yield return null;
            if (core.checkMode=="bag-dose-restore")
            {
                CampaignPlayerCheck.Require(core.Saved().Hero(1).level==17 && core.Saved().Hero(1).experience==110 && core.Saved().GetItemCount(218)==2 &&
                    !CampaignPlayerCheck.ButtonNamed("Dose1") && GameObject.Find("PotionRecipient1").transform.Find("Level")
                        .GetComponent<Text>().text.Contains("Максимум"),"Capped hero, bar or stock not restored");
                CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("BagUse"); CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("CityBag");
                yield break;
            }
            yield return CampaignPlayerCheck.AwaitButton("Dose1"); CampaignPlayerCheck.Click("Dose1"); yield return null;
            var capped=core.Saved();
            CampaignPlayerCheck.Require(capped.Hero(1).level==17 && capped.Hero(1).experience==54 && capped.GetItemCount(218)==3 &&
                CampaignPlayerCheck.ButtonNamed("Dose1") && GameObject.Find("PotionRecipient1").transform.Find("Level")
                    .GetComponent<Text>().text.Contains("54 / 110"),"Overflow dose crossed the wrong cap");
            core.Capture("bag-dose-cap.png");
            CampaignPlayerCheck.Click("Dose1"); yield return null;
            CampaignPlayerCheck.Require(core.Saved().Hero(1).experience==110 && core.Saved().GetItemCount(218)==2 && !CampaignPlayerCheck.ButtonNamed("Dose1"),
                "Second dose should fill the bar and disable further consumption");
            core.Capture("bag-dose-full.png");
            CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("BagStack169"); CampaignPlayerCheck.Click("BagStack169");
            yield return CampaignPlayerCheck.AwaitButton("BagUse"); CampaignPlayerCheck.Click("BagUse"); yield return CampaignPlayerCheck.AwaitButton("Dose2");
            var target=CampaignPlayerCheck.ButtonNamed("Dose2").gameObject;
            var pointer=new PointerEventData(EventSystem.current){button=PointerEventData.InputButton.Left};
            ExecuteEvents.Execute(target,pointer,ExecuteEvents.pointerDownHandler);
            float deadline=Time.realtimeSinceStartup+3f;
            while (core.Saved().GetItemCount(169)>7 && Time.realtimeSinceStartup<deadline) yield return null;
            ExecuteEvents.Execute(target,pointer,ExecuteEvents.pointerUpHandler);
            long held=core.Saved().GetItemCount(169);
            ExecuteEvents.Execute(target,pointer,ExecuteEvents.pointerClickHandler);
            yield return null;
            CampaignPlayerCheck.Require(held<=7 && held>=1 && core.Saved().GetItemCount(169)==held && core.Saved().GetItemCount(218)==2,
                "A held dose did not repeat or released an extra dose");
            Debug.Log("BAG_DOSE_OK medium 4 to 2; 16(44/110) to 17(54/110) to 17(110/110); small used by hold "+(9-held));
        }
    }
}
#endif
