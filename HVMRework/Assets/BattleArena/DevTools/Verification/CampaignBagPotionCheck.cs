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
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareBagDose()
        {
            if (File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            var stages=CampaignCatalog.Load();
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(stages,100, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=checkMode switch {
                    "bag-dose-pet"=>65,"feature-windows"=>global::BattleArena.Presentation.CollectionRosterView.CollectionFilterLevel,_=>14
                };
                p.introductoryBattleWon=true;
                p.landingMap=LandingMap.City;
                p.Hero(1).level=16; p.Hero(1).experience=44;
                p.AddItem(218,4);
                p.AddItem(169,9);
                if (checkMode=="bag-dose-pet") p.EnsurePetSystem().roster.Add(new PetProgress {
                    id=5113,level=1,stars=2,rank=2,connectionLevel=1 });
            });
        }

        IEnumerator BagDoseScenario()
        {
            yield return AwaitButton("CityBag"); Click("CityBag");
            yield return AwaitButton("BagTabItems"); Click("BagTabItems"); yield return null;
            yield return AwaitButton("BagStack218"); Click("BagStack218");
            yield return AwaitButton("BagUse"); yield return new WaitForEndOfFrame(); Capture("bag-potion-tab.png"); Click("BagUse");
            yield return AwaitButton("BagPotionPets"); Click("BagPotionPets"); yield return null;
            if (checkMode=="bag-dose-pet")
            {
                yield return AwaitButton("Dose5113");
                long initial=Saved().pets.revision;
                Click("Dose5113"); yield return null;
                var after=Saved();
                var pet=after.GetPet(5113);
                long gained=pet.experience;
                var catalog=PetCatalog.Load();
                for (int l=1;l<pet.level;l++) gained+=catalog.ExperienceRequired(l);
                Require(after.GetItemCount(218)==3 && after.GetItemCount(169)==9 && gained==120 &&
                    after.pets.revision==initial+1 && after.Hero(1).level==16,"Wrong pet potion, XP or recipient");
                Capture("bag-dose-pet.png");
                yield break;
            }
            Require(GameObject.Find("Empty"),"Early guest should have an empty pet tab");
            Click("BagPotionHeroes"); yield return null;
            if (checkMode=="bag-dose-restore")
            {
                Require(Saved().Hero(1).level==17 && Saved().Hero(1).experience==110 && Saved().GetItemCount(218)==2 &&
                    !ButtonNamed("Dose1") && GameObject.Find("PotionRecipient1").transform.Find("Level")
                        .GetComponent<Text>().text.Contains("Максимум"),"Capped hero, bar or stock not restored");
                Click("Back"); yield return AwaitButton("BagUse"); Click("Back"); yield return AwaitButton("CityBag");
                yield break;
            }
            yield return AwaitButton("Dose1"); Click("Dose1"); yield return null;
            var capped=Saved();
            Require(capped.Hero(1).level==17 && capped.Hero(1).experience==54 && capped.GetItemCount(218)==3 &&
                ButtonNamed("Dose1") && GameObject.Find("PotionRecipient1").transform.Find("Level")
                    .GetComponent<Text>().text.Contains("54 / 110"),"Overflow dose crossed the wrong cap");
            Capture("bag-dose-cap.png");
            Click("Dose1"); yield return null;
            Require(Saved().Hero(1).experience==110 && Saved().GetItemCount(218)==2 && !ButtonNamed("Dose1"),
                "Second dose should fill the bar and disable further consumption");
            Capture("bag-dose-full.png");
            Click("Back"); yield return AwaitButton("BagStack169"); Click("BagStack169");
            yield return AwaitButton("BagUse"); Click("BagUse"); yield return AwaitButton("Dose2");
            var target=ButtonNamed("Dose2").gameObject;
            var pointer=new PointerEventData(EventSystem.current){button=PointerEventData.InputButton.Left};
            ExecuteEvents.Execute(target,pointer,ExecuteEvents.pointerDownHandler);
            float deadline=Time.realtimeSinceStartup+3f;
            while (Saved().GetItemCount(169)>7 && Time.realtimeSinceStartup<deadline) yield return null;
            ExecuteEvents.Execute(target,pointer,ExecuteEvents.pointerUpHandler);
            long held=Saved().GetItemCount(169);
            ExecuteEvents.Execute(target,pointer,ExecuteEvents.pointerClickHandler);
            yield return null;
            Require(held<=7 && held>=1 && Saved().GetItemCount(169)==held && Saved().GetItemCount(218)==2,
                "A held dose did not repeat or released an extra dose");
            Debug.Log("BAG_DOSE_OK medium 4 to 2; 16(44/110) to 17(54/110) to 17(110/110); small used by hold "+(9-held));
        }
    }
}
#endif
