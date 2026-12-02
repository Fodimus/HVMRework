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
    internal sealed class CampaignPetOwnerCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignPetOwnerCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PreparePetOwnerCheck()
        {
            var catalog=CampaignCatalog.Load();
            var store=ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>{
                p.teamLevel=core.checkMode=="pet-building-locked" ? 22 : 130;
                p.landingMap=LandingMap.City;
                if (core.checkMode=="pet-building-locked") return;
                var pets=p.PlayerJourneyPetProgress.EnsurePetSystem();
                // The independent acquisition scenario covers earning the pet. This profile isolates the rank-12 UI.
                pets.roster.Add(new PetProgress {id=CampaignPlayerCheck.ownerCheckPet,level=130,rank=12,stars=2,connectionLevel=1});
                p.heroes.Add(new HeroProgress {unitId=18,level=1,stars=1,rank=1});
            });
        }

        internal IEnumerator PetOwnerScenario()
        {
            yield return CampaignPlayerCheck.AwaitButton("CityBuilding22");
            CampaignPlayerCheck.Click("CityBuilding22");
            if (core.checkMode=="pet-building-locked")
            {
                yield return null;
                CampaignPlayerCheck.Require(GameObject.Find("PetLevelGate") && !CampaignPlayerCheck.ButtonNamed("PetMapTab"),"Level 22 entered pet assignments");
                CampaignPlayerCheck.Require(core.Saved().pets?.initialized!=true,"A locked visit awarded the starter wallet");
                core.Capture("pet-building-locked.png"); CampaignPlayerCheck.Click("Back");
                yield return CampaignPlayerCheck.AwaitButton("CityBuilding22"); CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("CityBuilding22"),"Locked room failed to return to city");
                yield break;
            }
            yield return CampaignPlayerCheck.AwaitButton("PetCollectionTab"); CampaignPlayerCheck.Click("PetCollectionTab");
            yield return CampaignPlayerCheck.AwaitButton("PetRoster5113"); CampaignPlayerCheck.Click("PetRoster5113");
            yield return CampaignPlayerCheck.AwaitButton("PetOwners");
            if (core.checkMode=="pet-building-owner-restore")
            {
                var p=core.Saved();
                CampaignPlayerCheck.Require(p.PlayerJourneyPetProgress.TryGetPetBond(18,out var restored,out _) && restored.connectionLevel==1 &&
                    !p.PlayerJourneyPetProgress.TryGetPetBond(2,out _,out _) && p.pets.activePetId==0,"Owner transfer lost on restart");
                core.Capture("pet-owner-restored.png");
                CampaignPlayerCheck.Click("PetOwners"); yield return CampaignPlayerCheck.AwaitButton("PetUnbind"); CampaignPlayerCheck.Click("PetUnbind");
                yield return CampaignPlayerCheck.AwaitButton("PetConfirm"); CampaignPlayerCheck.Click("PetConfirm"); yield return null;
                CampaignPlayerCheck.Require(core.Saved().PlayerJourneyPetProgress.GetPet(CampaignPlayerCheck.ownerCheckPet).ownerHeroId==0,"Removing a bond did not persist");
                yield break;
            }
            CampaignPlayerCheck.Click("PetSkills"); yield return null;
            var panel=GameObject.Find("PetSkillsPanel");
            CampaignPlayerCheck.Require(panel && Enumerable.Range(0,5).All(i=>panel.GetComponentsInChildren<Text>(true)
                .Any(t=>t.transform.parent.name=="PetSkill"+i && t.name=="Title" && t.text.Contains("ранг"))),"Missing one of the five skill rows");
            core.Capture("pet-skills.png");
            long skillFunds=core.Saved().pets.powerScrolls;
            CampaignPlayerCheck.Click("PetSkillTrain0"); yield return null;
            var trainedPet=core.Saved();
            CampaignPlayerCheck.Require(trainedPet.PlayerJourneyPetProgress.GetPet(CampaignPlayerCheck.ownerCheckPet).SkillLevel(PetCatalog.Load().Get(CampaignPlayerCheck.ownerCheckPet),0)==2 &&
                trainedPet.pets.powerScrolls==skillFunds-1,"Pet skill button did not charge one scroll for the second level");
            CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("PetOwners"); CampaignPlayerCheck.Click("PetOwners");
            yield return CampaignPlayerCheck.AwaitButton("PetOwner2");
            CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("PetOwner1") && CampaignPlayerCheck.ButtonNamed("PetOwner18"),"Wrong compatible owners");
            core.Capture("pet-compatible-owners.png"); CampaignPlayerCheck.Click("PetOwner2"); yield return CampaignPlayerCheck.AwaitButton("PetTrainBond");
            long before=core.Saved().pets.powerScrolls;
            CampaignPlayerCheck.Click("PetTrainBond"); yield return null;
            CampaignPlayerCheck.Require(core.Saved().PlayerJourneyPetProgress.TryGetPetBond(2,out var trained,out _) && trained.connectionLevel==2 &&
                core.Saved().pets.powerScrolls<before && core.Saved().pets.activePetId==0,"Training a passive owner bond");
            core.Capture("pet-trained-bond.png");
            CampaignPlayerCheck.Click("PetCollectionTab"); yield return null; CampaignPlayerCheck.Click("Back");
            yield return CampaignPlayerCheck.AwaitButton("CityHeroes"); CampaignPlayerCheck.Click("CityHeroes");
            yield return CampaignPlayerCheck.AwaitButton("CollectionHero2"); CampaignPlayerCheck.Click("CollectionHero2");
            yield return CampaignPlayerCheck.AwaitButton("HeroStats"); CampaignPlayerCheck.Click("HeroStats"); yield return null;
            var bondLabel=GameObject.Find("PetBond")?.GetComponent<Text>();
            CampaignPlayerCheck.Require(bondLabel && bondLabel.text.Contains("Пикси") && bondLabel.text.Contains("здоровье +151"),"The owner sheet did not explain the live health bonus");
            core.Capture("pet-owner-health.png");
            CampaignPlayerCheck.Click("HeroSheetClose"); yield return null; CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("CityBuilding22");
            CampaignPlayerCheck.Click("CityBuilding22"); yield return CampaignPlayerCheck.AwaitButton("PetCollectionTab"); CampaignPlayerCheck.Click("PetCollectionTab");
            yield return CampaignPlayerCheck.AwaitButton("PetRoster5113"); CampaignPlayerCheck.Click("PetRoster5113"); yield return CampaignPlayerCheck.AwaitButton("PetOwners");
            CampaignPlayerCheck.Click("PetOwners"); yield return CampaignPlayerCheck.AwaitButton("PetOwner18"); CampaignPlayerCheck.Click("PetOwner18");
            yield return CampaignPlayerCheck.AwaitButton("PetCancel"); CampaignPlayerCheck.Click("PetCancel"); yield return CampaignPlayerCheck.AwaitButton("PetOwner18");
            CampaignPlayerCheck.Require(core.Saved().PlayerJourneyPetProgress.GetPet(CampaignPlayerCheck.ownerCheckPet).ownerHeroId==2 && core.Saved().PlayerJourneyPetProgress.GetPet(CampaignPlayerCheck.ownerCheckPet).connectionLevel==2,"Cancelled transfer modified bond");
            CampaignPlayerCheck.Click("PetOwner18"); yield return CampaignPlayerCheck.AwaitButton("PetConfirm"); CampaignPlayerCheck.Click("PetConfirm");
            yield return null;
            CampaignPlayerCheck.Require(core.Saved().PlayerJourneyPetProgress.TryGetPetBond(18,out var moved,out _) && moved.connectionLevel==1 &&
                !core.Saved().PlayerJourneyPetProgress.TryGetPetBond(2,out _,out _),"Transfer did not clear the old owner and reset the bond");
        }
    }
}
#endif
