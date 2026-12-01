using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Combat;
using BattleArena.Pets;
using BattleArena.Progression;

namespace BattleArena.Pets
{
    [Serializable] public sealed class PetProgress
    {
        public int id, level, rank, stars, ownerHeroId, connectionLevel, equippedMask;
        public long experience;
        public int[] skillLevels;

        public int SkillLevel(PetDefinition definition,int slot)
        {
            if (slot==4) return connectionLevel;
            return Math.Max(definition.SkillInitialLevels[slot],
                skillLevels!=null && slot<skillLevels.Length ? skillLevels[slot] : 0);
        }

        public CampaignPetLoadout BattleLoadout(PetDefinition definition)
        {
            int UnlockedLevel(int slot) => rank >= definition.SkillUnlockRanks[slot] ? SkillLevel(definition,slot) : 0;
            return new CampaignPetLoadout(id,rank,level,stars,equippedMask,UnlockedLevel(0),
                UnlockedLevel(1),UnlockedLevel(2),UnlockedLevel(3));
        }
    }

    [Serializable] public sealed class PetLedger
    {
        public bool initialized;
        public long summonStones, powerScrolls, revision;
        public int activePetId;
        public List<PetProgress> roster = new List<PetProgress>();
        public string rollSeed, lastCommand;
        public long lastCommandRevision = -1;
        public ItemQuantity[] lastSphereDrops;
    }

    public sealed class PetGearOption
    {
        public int Index, EquipmentId, RequiredLevel, GoldCost, ScrollCost;
        public string Name, Reason;
        public bool Equipped;
    }

    public sealed class PetOptions
    {
        public PetDefinition Definition;
        public PetProgress Record;
        public long StonesOwned, EvolutionGold;
        public int RecruitStones, EvolutionStones, ExperienceRequired, TrainItemId, TrainItemCount, TrainExperience;
        public int RankLevelNeeded, ConnectionScrolls;
        public long Revision;
        public string RecruitReason, EvolveReason, TrainReason, PromoteReason, ConnectionReason;
        public PetGearOption[] Slots;
    }
}

namespace BattleArena.Progression
{
    public sealed partial class PlayerJourney
    {
        public PetLedger pets;
        public PetProgress GetPet(int id) => pets?.roster?.Find(pet => pet.id == id);

        // Called only in the caller's JourneyStore.Change transaction. Existing saves gain
        // these fields on first entry without replacing unrelated wallets or inventory.
        public PetLedger EnsurePetSystem()
        {
            var catalog = PetCatalog.Load();
            if (teamLevel < catalog.OpenLevel)
                throw new InvalidOperationException($"Питомцы открываются на уровне команды {catalog.OpenLevel}.");
            pets ??= new PetLedger();
            pets.roster ??= new List<PetProgress>();
            if (!pets.initialized)
            {
                if (CampaignProgress.Pending(this)) throw new InvalidOperationException("Завершите текущий бой.");
                pets.summonStones = checked(pets.summonStones + catalog.StartStones);
                pets.powerScrolls = checked(pets.powerScrolls + catalog.StartScrolls);
                pets.rollSeed = Guid.NewGuid().ToString("N");
                pets.initialized = true;
            }
            return pets;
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
            if (heroId < 1 || pets?.initialized != true || Hero(heroId) == null) return false;
            var record = pets.roster?.Find(p => p.ownerHeroId == heroId);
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
            var pet=GetPet(pets?.activePetId ?? 0);
            if (pet==null || !PetCatalog.Load().TryGet(pet.id,out var def)) return null;
            return pet.BattleLoadout(def);
        }
    }

    public sealed partial class CampaignProgress
    {
        public PetLedger OpenPets()
        {
            Profile = store.Change(player => player.EnsurePetSystem());
            return Profile.pets;
        }

        public PetOptions GetPetOptions(int id)
            => PetDevelopment.Preview(Profile, PetCatalog.Load().Get(id));

        private void CommitPetCommand(string command, long revision, Action<PlayerJourney, PetLedger> change, bool allowOwnedBelowLevel=false)
        {
            Profile = store.Change(player =>
            {
                var ledger = allowOwnedBelowLevel && player.teamLevel < PetCatalog.Load().OpenLevel && player.pets?.roster?.Count > 0
                    ? player.pets : player.EnsurePetSystem();
                if (ledger.lastCommandRevision == revision && ledger.lastCommand == command) return;
                if (revision != ledger.revision)
                    throw new InvalidOperationException("Питомцы или ресурсы изменились. Обновите карточку.");
                if (Pending(player)) throw new InvalidOperationException("Завершите текущий бой.");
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
            return Profile.pets.lastSphereDrops;
        }

        static int PetRollSeed(string seed, long revision, int sphere)
        {
            unchecked
            {
                uint hash = 2166136261;
                foreach (char c in seed ?? "") hash = (hash ^ c) * 16777619;
                return (int)(hash ^ (uint)revision ^ (uint)(revision >> 32) ^ ((uint)sphere * 2654435761u));
            }
        }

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
                if (id != 0 && p.GetPet(id) == null) throw new InvalidOperationException("Сначала призовите питомца.");
                ledger.activePetId = id;
            },allowOwnedBelowLevel:true);
        }

        public void BindPetOwner(int id, int heroId, long revision)
        {
            var definition = PetCatalog.Load().Get(id);
            CommitPetCommand($"owner/{id}/{heroId}", revision, (p, ledger) =>
            {
                var pet = p.GetPet(id);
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
