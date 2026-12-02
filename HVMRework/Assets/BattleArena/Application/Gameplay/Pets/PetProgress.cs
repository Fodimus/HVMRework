using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Combat;
using BattleArena.Pets;
using BattleArena.Progression;
namespace BattleArena.Progression
{
    internal sealed class PlayerJourneyPetProgress
    {

        readonly PlayerJourney core;
        internal PlayerJourneyPetProgress(PlayerJourney core) => this.core = core;
        public PetProgress GetPet(int id) => core.pets?.roster?.Find(pet => pet.id == id);

        // Called only in the caller's JourneyStore.Change transaction. Existing saves gain
        // these fields on first entry without replacing unrelated wallets or inventory.
        public PetLedger EnsurePetSystem()
        {
            var catalog = PetCatalog.Load();
            if (core.teamLevel < catalog.OpenLevel)
                throw new InvalidOperationException($"Питомцы открываются на уровне команды {catalog.OpenLevel}.");
            core.pets ??= new PetLedger();
            core.pets.roster ??= new List<PetProgress>();
            if (!core.pets.initialized)
            {
                if (CampaignProgress.Pending(core)) throw new InvalidOperationException("Завершите текущий бой.");
                core.pets.summonStones = checked(core.pets.summonStones + catalog.StartStones);
                core.pets.powerScrolls = checked(core.pets.powerScrolls + catalog.StartScrolls);
                core.pets.rollSeed = Guid.NewGuid().ToString("N");
                core.pets.initialized = true;
            }
            return core.pets;
        }

        public void AddPetResources(long summonStones, long powerScrolls)
        {
            if (summonStones < 0 || powerScrolls < 0) throw new ArgumentOutOfRangeException();
            var ledger = EnsurePetSystem();
            ledger.summonStones = checked(ledger.summonStones + summonStones);
            ledger.powerScrolls = checked(ledger.powerScrolls + powerScrolls);
            ledger.revision = checked(ledger.revision + 1);
        }

        public bool TryGetPetBond(int heroId, out PetProgress pet, out PetDefinition definition)
        {
            pet = null;
            definition = null;
            if (heroId < 1 || core.pets?.initialized != true || core.Hero(heroId) == null) return false;
            var record = core.pets.roster?.Find(p => p.ownerHeroId == heroId);
            if (record == null || !PetCatalog.Load().TryGet(record.id, out var entry) ||
                record.rank < entry.SkillUnlockRanks[4] || record.connectionLevel < 1 ||
                record.connectionLevel > record.level || !entry.CanHaveOwner(heroId)) return false;
            pet = record;
            definition = entry;
            return true;
        }

        public ArenaPetBond BattlePetBond(int heroId) => TryGetPetBond(heroId,out var pet,out _)
            ? new ArenaPetBond { PetId=pet.id, PetLevel=pet.level, PetRank=pet.rank, Level=pet.connectionLevel }
            : null;

        public CampaignPetLoadout SelectedCampaignPet()
        {
            var pet=GetPet(core.pets?.activePetId ?? 0);
            if (pet==null || !PetCatalog.Load().TryGet(pet.id,out var def)) return null;
            return pet.BattleLoadout(def);
        }
    }

    internal sealed class PetProgressComponent
    {

        readonly CampaignProgress core;
        internal PetProgressComponent(CampaignProgress core) => this.core = core;
        public PetLedger OpenPets()
        {
            core.Profile = core.store.Change(player => player.PlayerJourneyPetProgress.EnsurePetSystem());
            return core.Profile.pets;
        }

        public PetOptions GetPetOptions(int id)
            => PetDevelopment.Preview(core.Profile, PetCatalog.Load().Get(id));

        internal void CommitPetCommand(string command, long revision, Action<PlayerJourney, PetLedger> change, bool allowOwnedBelowLevel=false)
        {
            core.Profile = core.store.Change(player =>
            {
                var ledger = allowOwnedBelowLevel && player.teamLevel < PetCatalog.Load().OpenLevel && player.pets?.roster?.Count > 0
                    ? player.pets : player.PlayerJourneyPetProgress.EnsurePetSystem();
                if (ledger.lastCommandRevision == revision && ledger.lastCommand == command) return;
                if (revision != ledger.revision)
                    throw new InvalidOperationException("Питомцы или ресурсы изменились. Обновите карточку.");
                if (CampaignProgress.Pending(player)) throw new InvalidOperationException("Завершите текущий бой.");
                change(player, ledger);
                ledger.lastCommand = command;
                ledger.lastCommandRevision = revision;
                ledger.revision = checked(ledger.revision + 1);
            });
        }

        public ItemQuantity[] OpenPetSphere(int sphereId, int verifiedArenaLeague, long expectedRevision)
        {
            var catalog = PetCatalog.Load();
            var sphere = Array.Find(catalog.Spheres, row => row.Id == sphereId);
            if (sphere == null) throw new InvalidOperationException("Неизвестная сфера призыва.");
            CommitPetCommand("sphere/" + sphereId, expectedRevision, (player, ledger) =>
            {
                if (verifiedArenaLeague < sphere.RequiredLeague)
                    throw new InvalidOperationException($"Требуется подтверждённая лига Арены {sphere.RequiredLeague}.");
                if (ledger.summonStones < sphere.StoneCost) throw new InvalidOperationException("Недостаточно камней призыва.");
                var pool = catalog.All.Where(p => p.Arena >= 1 && p.Arena <= sphere.PoolArena).ToArray();
                if (pool.Length == 0) throw new InvalidOperationException("Сфера не содержит доступных квантов.");
                var random = new System.Random(PetRollSeed(ledger.rollSeed, ledger.revision, sphere.Id));
                var drops = new List<ItemQuantity>();
                for (int i = 0; i < catalog.SphereDrops; i++)
                {
                    int itemId = pool[random.Next(pool.Length)].StoneItemId;
                    var item = drops.Find(x => x.id == itemId);
                    if (item == null) drops.Add(new ItemQuantity { id = itemId, count = 1 });
                    else item.count++;
                }
                ledger.summonStones -= sphere.StoneCost;
                foreach (var item in drops) player.AddItem(item.id, checked((int)item.count));
                ledger.lastSphereDrops = drops.ToArray();
            });
            return core.Profile.pets.lastSphereDrops;
        }

        internal 
        static int PetRollSeed(string seed, long revision, int sphere)
        {
            unchecked
            {
                uint hash = 2166136261;
                foreach (char c in seed ?? "") hash = (hash ^ c) * 16777619;
                return (int)(hash ^ (uint)revision ^ (uint)(revision >> 32) ^ ((uint)sphere * 2654435761u));
            }
        }

        internal 
        static void RequirePetAction(string reason)
        {
            if (!string.IsNullOrEmpty(reason)) throw new InvalidOperationException(reason);
        }

        public void RecruitPet(int id, long revision)
        {
            var definition = PetCatalog.Load().Get(id);
            CommitPetCommand("recruit/" + id, revision, (p, ledger) =>
            {
                var option = PetDevelopment.Preview(p, definition);
                RequirePetAction(option.RecruitReason);
                if (!p.TrySpendItem(definition.StoneItemId, option.RecruitStones))
                    throw new InvalidOperationException("Недостаточно личных квантов.");
                ledger.roster.Add(new PetProgress { id = id, level = 1, rank = definition.InitialRank,
                    stars = definition.InitialStars, connectionLevel = definition.SkillInitialLevels[4] });
            });
        }

        public void SelectActivePet(int id, long revision)
        {
            CommitPetCommand("select/" + id, revision, (p, ledger) =>
            {
                if (id != 0 && p.PlayerJourneyPetProgress.GetPet(id) == null) throw new InvalidOperationException("Сначала призовите питомца.");
                ledger.activePetId = id;
            },allowOwnedBelowLevel:true);
        }

        public void BindPetOwner(int id, int heroId, long revision)
        {
            var definition = PetCatalog.Load().Get(id);
            CommitPetCommand($"owner/{id}/{heroId}", revision, (p, ledger) =>
            {
                var pet = p.PlayerJourneyPetProgress.GetPet(id);
                if (pet == null || pet.rank < definition.SkillUnlockRanks[4])
                    throw new InvalidOperationException("Для связи с хозяином требуется ранг питомца " + definition.SkillUnlockRanks[4] + ".");
                if (pet.ownerHeroId == heroId) return;
                if (heroId != 0)
                {
                    if (!definition.CanHaveOwner(heroId) || p.Hero(heroId) == null)
                        throw new InvalidOperationException("Выберите открытого героя с общей особенностью.");
                    if (ledger.roster.Any(other => other.id != id && other.ownerHeroId == heroId))
                        throw new InvalidOperationException("У этого героя уже есть питомец.");
                }
                pet.ownerHeroId = heroId;
                pet.connectionLevel = definition.SkillInitialLevels[4];
            });
        }
    }
}
