#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Pets;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        const int ownerCheckPet = 5113;
        void PreparePetOwnerCheck()
        {
            var catalog=CampaignCatalog.Load();
            var store=ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>{
                p.teamLevel=checkMode=="pet-building-locked" ? 22 : 130;
                p.landingMap=LandingMap.City;
                if (checkMode=="pet-building-locked") return;
                var pets=p.EnsurePetSystem();
                // The independent acquisition scenario covers earning the pet. This profile isolates the rank-12 UI.
                pets.roster.Add(new PetProgress {id=ownerCheckPet,level=130,rank=12,stars=2,connectionLevel=1});
                p.heroes.Add(new HeroProgress {unitId=18,level=1,stars=1,rank=1});
            });
        }

        IEnumerator PetOwnerScenario()
        {
            yield return AwaitButton("CityBuilding22");
            Click("CityBuilding22");
            if (checkMode=="pet-building-locked")
            {
                yield return null;
                Require(GameObject.Find("PetLevelGate") && !ButtonNamed("PetMapTab"),"Level 22 entered pet assignments");
                Require(Saved().pets?.initialized!=true,"A locked visit awarded the starter wallet");
                Capture("pet-building-locked.png"); Click("Back");
                yield return AwaitButton("CityBuilding22"); Require(ButtonNamed("CityBuilding22"),"Locked room failed to return to city");
                yield break;
            }
            yield return AwaitButton("PetCollectionTab"); Click("PetCollectionTab");
            yield return AwaitButton("PetRoster5113"); Click("PetRoster5113");
            yield return AwaitButton("PetOwners");
            if (checkMode=="pet-building-owner-restore")
            {
                var p=Saved();
                Require(p.TryGetPetBond(18,out var restored,out _) && restored.connectionLevel==1 &&
                    !p.TryGetPetBond(2,out _,out _) && p.pets.activePetId==0,"Owner transfer lost on restart");
                Capture("pet-owner-restored.png");
                Click("PetOwners"); yield return AwaitButton("PetUnbind"); Click("PetUnbind");
                yield return AwaitButton("PetConfirm"); Click("PetConfirm"); yield return null;
                Require(Saved().GetPet(ownerCheckPet).ownerHeroId==0,"Removing a bond did not persist");
                yield break;
            }
            Click("PetSkills"); yield return null;
            var panel=GameObject.Find("PetSkillsPanel");
            Require(panel && Enumerable.Range(0,5).All(i=>panel.GetComponentsInChildren<Text>(true)
                .Any(t=>t.transform.parent.name=="PetSkill"+i && t.name=="Title" && t.text.Contains("ранг"))),"Missing one of the five skill rows");
            Capture("pet-skills.png");
            long skillFunds=Saved().pets.powerScrolls;
            Click("PetSkillTrain0"); yield return null;
            var trainedPet=Saved();
            Require(trainedPet.GetPet(ownerCheckPet).SkillLevel(PetCatalog.Load().Get(ownerCheckPet),0)==2 &&
                trainedPet.pets.powerScrolls==skillFunds-1,"Pet skill button did not charge one scroll for the second level");
            Click("Back"); yield return AwaitButton("PetOwners"); Click("PetOwners");
            yield return AwaitButton("PetOwner2");
            Require(!ButtonNamed("PetOwner1") && ButtonNamed("PetOwner18"),"Wrong compatible owners");
            Capture("pet-compatible-owners.png"); Click("PetOwner2"); yield return AwaitButton("PetTrainBond");
            long before=Saved().pets.powerScrolls;
            Click("PetTrainBond"); yield return null;
            Require(Saved().TryGetPetBond(2,out var trained,out _) && trained.connectionLevel==2 &&
                Saved().pets.powerScrolls<before && Saved().pets.activePetId==0,"Training a passive owner bond");
            Capture("pet-trained-bond.png");
            Click("PetCollectionTab"); yield return null; Click("Back");
            yield return AwaitButton("CityHeroes"); Click("CityHeroes");
            yield return AwaitButton("CollectionHero2"); Click("CollectionHero2");
            yield return AwaitButton("HeroStats"); Click("HeroStats"); yield return null;
            var bondLabel=GameObject.Find("PetBond")?.GetComponent<Text>();
            Require(bondLabel && bondLabel.text.Contains("Пикси") && bondLabel.text.Contains("здоровье +151"),"The owner sheet did not explain the live health bonus");
            Capture("pet-owner-health.png");
            Click("HeroSheetClose"); yield return null; Click("Back"); yield return AwaitButton("CityBuilding22");
            Click("CityBuilding22"); yield return AwaitButton("PetCollectionTab"); Click("PetCollectionTab");
            yield return AwaitButton("PetRoster5113"); Click("PetRoster5113"); yield return AwaitButton("PetOwners");
            Click("PetOwners"); yield return AwaitButton("PetOwner18"); Click("PetOwner18");
            yield return AwaitButton("PetCancel"); Click("PetCancel"); yield return AwaitButton("PetOwner18");
            Require(Saved().GetPet(ownerCheckPet).ownerHeroId==2 && Saved().GetPet(ownerCheckPet).connectionLevel==2,"Cancelled transfer modified bond");
            Click("PetOwner18"); yield return AwaitButton("PetConfirm"); Click("PetConfirm");
            yield return null;
            Require(Saved().TryGetPetBond(18,out var moved,out _) && moved.connectionLevel==1 &&
                !Saved().TryGetPetBond(2,out _,out _),"Transfer did not clear the old owner and reset the bond");
        }
    }
}
#endif
