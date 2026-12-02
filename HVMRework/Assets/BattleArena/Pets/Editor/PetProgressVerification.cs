using System;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEditor;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Pets.Editor
{
    public static class PetProgressVerification
    {
        [MenuItem("Tools/Battle Arena/Verify pet development")]
        public static void Run()
        {
            var catalog = PetCatalog.Load();
            Require(catalog.All.Count == 68 && catalog.OpenLevel == 23 && catalog.Spheres.Length == 3, "catalogue");
            foreach (var pet in catalog.All)
                Require(pet.InitialStars == 2 && pet.InitialRank == 1 && pet.GearIds.Length == 138
                    && pet.SkillIds.Length == 5 && pet.SkillUnlockRanks[4] == 12, "pet source " + pet.Id);
            var campaign = CampaignCatalog.Load();
            string folder = Path.Combine(Path.GetTempPath(), "ba-pets-" + Guid.NewGuid().ToString("N"));
            try
            {
                var game = ProfileStores.OpenProgress(campaign, folder);
                var other = ProfileStores.OpenProgress(campaign, folder);
                var store = ProfileStores.OpenJourney(folder, () => throw new InvalidOperationException("Missing profile"));
                store.Change(p => { p.teamLevel = 22; p.pets = null; });
                Reject(() => game.PetProgressComponent.OpenPets());
                Require(store.Load().pets == null || !store.Load().pets.initialized, "locked legacy profile");
                store.Change(p => { p.teamLevel = 23; p.pets = null; });
                var ledger = game.PetProgressComponent.OpenPets();
                Require(ledger.summonStones == 4 && ledger.powerScrolls == 20 && ledger.roster.Count == 0, "opening");
                Require(other.PetProgressComponent.OpenPets().summonStones == 4, "opening duplicate");
                Reject(() => game.PetProgressComponent.OpenPetSphere(1, 0, 0));
                Reject(() => game.PetProgressComponent.OpenPetSphere(2, 6, 0));
                var result = game.PetProgressComponent.OpenPetSphere(1, 1, 0);
                var repeat = other.PetProgressComponent.OpenPetSphere(1, 1, 0);
                var pool = catalog.All.Where(p => p.Arena <= 3).Select(p => p.StoneItemId).ToArray();
                Require(result.Sum(i => i.count) == 5 && result.All(i => pool.Contains(i.id)) &&
                    result.Select(x => (x.id, x.count)).SequenceEqual(repeat.Select(x => (x.id, x.count))) &&
                    pool.Sum(id => store.Load().GetItemCount(id)) == 5 && store.Load().pets.summonStones == 3, "sphere receipt");
                Reject(() => other.PetProgressComponent.OpenPetSphere(2, 7, 0));
                const int petId = 5113, stones = 3022;
                store.Change(p => { p.AddItem(stones, 100); p.items.Add(new ItemQuantity { id = stones, count = 79 }); });
                Reject(() => game.PetProgressComponent.RecruitPet(petId, 1));
                Require(store.Load().GetItemCount(stones) == 179, "short split stack");
                store.Change(p => p.AddItem(stones, 1));
                game.PetProgressComponent.RecruitPet(petId, 1);
                other.PetProgressComponent.RecruitPet(petId, 1);
                var petRecord = other.Profile.PlayerJourneyPetProgress.GetPet(petId);
                Require(petRecord.level == 1 && petRecord.rank == 1 && petRecord.stars == 2 &&
                    other.Profile.GetItemCount(stones) == 0, "summoned pet");
                Reject(() => game.PetProgressComponent.BindPetOwner(petId, 2, 2));
                Reject(() => game.PetDevelopmentComponent.EvolvePet(petId, 2));
                store.Change(p => { p.coins = 1800000; p.AddItem(stones, 450); });
                game.PetDevelopmentComponent.EvolvePet(petId, 2);
                other.PetDevelopmentComponent.EvolvePet(petId, 2);
                Require(other.Profile.PlayerJourneyPetProgress.GetPet(petId).stars == 3 && other.Profile.coins == 0 && other.Profile.GetItemCount(stones) == 0, "evolution");
                store.Change(p => p.attempt = new StageAttempt { stageId = 1, token = "pets-test", team = new[] { 1 } });
                Reject(() => game.PetProgressComponent.SelectActivePet(petId, 3));
                store.Change(p =>
                {
                    p.attempt = null;
                    p.teamLevel = 130;
                    p.coins = 10000000;
                    p.AddItem(440, 4000);
                    p.PlayerJourneyPetProgress.AddPetResources(0, 200000);
                    p.heroes.Add(new HeroProgress { unitId = 18, level = 1, rank = 1 });
                });
                game.PetProgressComponent.OpenPets();
                game.PetProgressComponent.SelectActivePet(petId, game.Profile.pets.revision);
                Require(game.Profile.pets.activePetId == petId, "selected");
                // No synthetic rank or XP changes. Every level, gear purchase and rank
                // transition uses the normal player commands, including XP held at a cap.
                int transitions = 0;
                while (game.Profile.PlayerJourneyPetProgress.GetPet(petId).rank < 12 && transitions++ < 400)
                {
                    var preview = game.PetProgressComponent.GetPetOptions(petId);
                    if (preview.TrainReason.Length == 0) game.PetDevelopmentComponent.TrainPet(petId, preview.Revision);
                    else
                    {
                        var slot = preview.Slots.FirstOrDefault(x => !x.Equipped);
                        if (slot != null)
                        {
                            Require(slot.Reason.Length == 0, "reachable equipment: " + slot.Reason);
                            game.PetDevelopmentComponent.EquipPet(petId, slot.Index, preview.Revision);
                        }
                        else game.PetDevelopmentComponent.PromotePet(petId, preview.Revision);
                    }
                }
                Require(game.Profile.PlayerJourneyPetProgress.GetPet(petId).rank == 12 && game.Profile.PlayerJourneyPetProgress.GetPet(petId).level == 130, "eleven actual promotions");
                Require(game.Profile.coins == 10000000 - 66 * 10000, "all 66 equipment purchases");
                long rev = game.Profile.pets.revision;
                Reject(() => game.PetProgressComponent.BindPetOwner(petId, 1, rev));  // light vs elf
                Reject(() => game.PetProgressComponent.BindPetOwner(petId, 22, rev)); // suitable but not owned
                game.PetProgressComponent.BindPetOwner(petId, 2, rev);
                game.PetDevelopmentComponent.TrainPetConnection(petId, rev + 1);
                game.PetProgressComponent.SelectActivePet(0, rev + 2);
                Require(game.Profile.PlayerJourneyPetProgress.TryGetPetBond(2, out var pet, out var definition)
                    && pet.connectionLevel == 2 && definition.ConnectionStat == "HP" && definition.ConnectionGrowth == 150,
                    "bond without active pet");
                store.Change(p =>
                {
                    p.pets.roster.Add(new PetProgress { id = 5111, rank = 12, level = 130, stars = 2, connectionLevel = 1 });
                });
                Reject(() => game.PetProgressComponent.BindPetOwner(5111, 2, rev + 3));
                game.PetProgressComponent.BindPetOwner(petId, 18, rev + 3);
                var restored = ProfileStores.OpenProgress(campaign, folder);
                Require(!restored.Profile.PlayerJourneyPetProgress.TryGetPetBond(2, out _, out _) &&
                    restored.Profile.PlayerJourneyPetProgress.TryGetPetBond(18, out var moved, out _) && moved.connectionLevel == 1 &&
                    restored.Profile.pets.activePetId == 0 && restored.Profile.pets.summonStones == 3,
                    "owner change, reset and restart");
                Debug.Log("Pet catalogue, original wallet migration, sphere receipts, split stones, "
                    + "66 gear cells, eleven promotions and persistent exclusive bonds passed.");
            }
            finally { if (Directory.Exists(folder)) Directory.Delete(folder, true); }
        }

        static void Reject(Action command)
        {
            try { command(); } catch (InvalidOperationException) { return; }
            throw new InvalidOperationException("Pet test accepted an unavailable action.");
        }

        static void Require(bool condition, string label)
        {
            if (!condition) throw new InvalidOperationException("Pet test failed: " + label);
        }
    }
}
