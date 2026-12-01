using System;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;

namespace BattleArena.Pets
{
    [Serializable]
    public sealed class PetDefinition
    {
        public int Id, StoneItemId, InitialRank, InitialStars, Arena, ConnectionSkillId;
        public string Name, Tag, SourceKey, ConnectionStat;
        public float ConnectionBase, ConnectionGrowth;
        public int[] HeroIds, GearIds, SkillIds, SkillUnlockRanks, SkillInitialLevels;
        public bool CanHaveOwner(int heroId) => Array.IndexOf(HeroIds, heroId) >= 0;
        public string BonusLabel => ConnectionStat switch
        {
            "HP"=>"здоровье", "HP_RECOVERY"=>"восстановление здоровья", "ENERGY_SUPPLY"=>"восстановление энергии",
            "INTELLIGENCE"=>"интеллект", "STRENGTH"=>"сила", "AGILITY"=>"ловкость",
            "PHYSICAL_DAMAGE"=>"физическая атака", "MAGIC_STRENGTH"=>"магическая сила",
            "PHYSICAL_ARMOR"=>"броня", "MAGIC_RESISTANCE"=>"сопротивление магии",
            "IGNORE_MAGIC_RESISTANCE"=>"пробивание сопротивления магии", "HEAL_MOD"=>"получаемое исцеление",
            "PHYSICAL_CRIT"=>"физический крит", "MAGICAL_CRIT"=>"магический крит", "HIT"=>"точность",
            "VAMPIREV"=>"вампиризм", _=>ConnectionStat
        };
    }

    [Serializable] public sealed class PetSphereDefinition
    {
        public int Id, StoneCost, RequiredLeague, PoolArena;
        public string Name;
    }
    [Serializable] public sealed class PetEquipmentDefinition
    {
        public int Id, RequiredLevel, GoldCost, MaterialValue;
        public string Name;
        public int Spirit, Ingenuity, Quickness;
    }
    [Serializable] public sealed class PetEvolutionDefinition
    {
        public int Stars, RecruitStones, Stones;
        public long Gold;
    }
    [Serializable] public sealed class PetExperienceItem
    {
        public int ItemId, Experience;
    }

    public sealed class PetCatalog
    {
        [Serializable] sealed class Data
        {
            public int OpenLevel, StartStones, StartScrolls, ScrollGearValue, SphereDrops;
            public PetDefinition[] Pets;
            public PetSphereDefinition[] Spheres;
            public PetEvolutionDefinition[] Evolution;
            public PetEquipmentDefinition[] Equipment;
            public PetExperienceItem[] Potions;
            public int[] MaxLevelByTeam, ExperienceByLevel, LevelForRank, SkillPrices;
        }

        private readonly Data data;
        private readonly Dictionary<int, PetDefinition> pets;
        private readonly Dictionary<int, PetEquipmentDefinition> gear;
        private static PetCatalog cached;

        PetCatalog(Data data)
        {
            this.data = data;
            pets = data.Pets.ToDictionary(row => row.Id);
            gear = data.Equipment.ToDictionary(row => row.Id);
        }

        public static PetCatalog Load()
        {
            if (cached != null) return cached;
            var source = Resources.Load<TextAsset>("BattleArena/Pets");
            if (source == null) throw new InvalidOperationException("Не найден каталог питомцев.");
            return cached = new PetCatalog(JsonUtility.FromJson<Data>(source.text));
        }

        public int OpenLevel => data.OpenLevel;
        public int StartStones => data.StartStones;
        public int StartScrolls => data.StartScrolls;
        public int SphereDrops => data.SphereDrops;
        public int ScrollGearValue => data.ScrollGearValue;
        public IReadOnlyList<PetDefinition> All => data.Pets;
        public PetSphereDefinition[] Spheres => data.Spheres;
        public IReadOnlyList<PetExperienceItem> Potions => data.Potions;
        public int MaxRank => data.LevelForRank.Length;
        public bool TryGet(int id, out PetDefinition pet) => pets.TryGetValue(id, out pet);
        public PetDefinition Get(int id) => TryGet(id, out var pet) ? pet : throw new InvalidOperationException("Неизвестный питомец.");
        public int MaxLevel(int teamLevel) => teamLevel < 1 ? 0 : data.MaxLevelByTeam[Math.Min(teamLevel, data.MaxLevelByTeam.Length) - 1];
        public int ExperienceRequired(int level) => level < 1 || level >= data.ExperienceByLevel.Length ? 0 : data.ExperienceByLevel[level - 1];
        public int SkillPrice(int currentLevel) => currentLevel < 1 || currentLevel > data.SkillPrices.Length ? 0 : data.SkillPrices[currentLevel - 1];
        public PetEvolutionDefinition Star(int stars) => stars > 0 && stars <= data.Evolution.Length ? data.Evolution[stars - 1] : null;
        public int MinimumLevelForRank(int rank) => rank > 0 && rank <= MaxRank ? data.LevelForRank[rank - 1] : 0;

        public PetEquipmentDefinition Equipment(PetDefinition pet, int rank, int slotIndex)
        {
            if (rank < 1 || rank > MaxRank || slotIndex < 0 || slotIndex > 5) return null;
            return gear[pet.GearIds[(rank - 1) * 6 + slotIndex]];
        }
    }
}
