using System;
using System.IO;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEditor;
using BattleArena.Infrastructure;

namespace BattleArena.Pets.Editor
{
    public static class PetSkillTrainingVerification
    {
        [MenuItem("Tools/Battle Arena/Verify pet skill training")]
        public static void Run()
        {
            var catalog=CampaignCatalog.Load();
            string dir=Path.Combine(Path.GetTempPath(),"ba-pet-skill-"+Guid.NewGuid().ToString("N"));
            try
            {
                var progress=ProfileStores.OpenProgress(catalog,dir);
                var store=ProfileStores.OpenJourney(dir,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now));
                store.Change(p=>{
                    p.teamLevel=23;
                    var ledger=p.PlayerJourneyPetProgress.EnsurePetSystem();
                    ledger.activePetId=5110;
                    ledger.roster.Add(new PetProgress {id=5110,level=2,rank=1,stars=2,connectionLevel=1});
                });
                var ledger=progress.PetProgressComponent.OpenPets();
                long rev=ledger.revision;
                void Reject(Action action)
                {
                    try { action(); } catch (InvalidOperationException) { return; }
                    throw new InvalidOperationException("Unavailable pet skill training accepted.");
                }
                Reject(()=>progress.PetDevelopmentComponent.TrainPetSkill(5110,1,rev));
                progress.PetDevelopmentComponent.TrainPetSkill(5110,0,rev);
                progress.PetDevelopmentComponent.TrainPetSkill(5110,0,rev);
                Reject(()=>progress.PetDevelopmentComponent.TrainPetSkill(5110,0,rev+1));
                var restored=ProfileStores.OpenProgress(catalog,dir);
                var pet=restored.Profile.PlayerJourneyPetProgress.SelectedCampaignPet();
                if (pet.PrimaryLevel!=2 || pet.SupportLevel!=0 || restored.Profile.pets.powerScrolls!=19 ||
                    restored.Profile.pets.revision!=rev+1) throw new InvalidOperationException("Pet skill receipt or saved levels.");
                store.Change(p=>{
                    p.PlayerJourneyPetProgress.GetPet(5110).rank=2; p.PlayerJourneyPetProgress.GetPet(5110).level=10;
                    p.pets.powerScrolls=1;
                });
                Reject(()=>progress.PetDevelopmentComponent.TrainPetSkill(5110,0,rev+1));
                progress.PetDevelopmentComponent.TrainPetSkill(5110,1,rev+1);
                var selected=progress.Profile.PlayerJourneyPetProgress.SelectedCampaignPet();
                if (selected.PrimaryLevel!=2 || selected.SupportLevel!=2 || progress.Profile.pets.powerScrolls!=0)
                    throw new InvalidOperationException("Wrong slot, price, or trained battle snapshot.");
                Reject(()=>progress.PetDevelopmentComponent.TrainPetSkill(5110,1,rev+2));
            }
            finally { if (Directory.Exists(dir)) Directory.Delete(dir,true); }
        }
    }
}
