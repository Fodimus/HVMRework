using System.Text.Json;

namespace BattleArena.Guilds;

internal static class PetBondCatalog
{
    private sealed record Pet(int Id, int[] HeroIds, int[] SkillUnlockRanks, int[] SkillInitialLevels,
        int InitialRank, int InitialStars, int[] GearIds);
    private sealed record Gear(int Id, int RequiredLevel);
    private sealed record Evolution(int Stars);
    private sealed record Data(Pet[] Pets, int[] ExperienceByLevel, int[] LevelForRank, int[] MaxLevelByTeam,
        Gear[] Equipment, Evolution[] Evolution);
    private static readonly Data data = JsonSerializer.Deserialize<Data>(
        File.ReadAllBytes(Path.Combine(AppContext.BaseDirectory, "Pets.json"))) ?? throw new InvalidDataException("Empty pet catalog.");
    private static readonly Dictionary<int, Pet> pets = data.Pets.ToDictionary(pet => pet.Id);
    private static readonly Dictionary<int, Gear> gear = data.Equipment.ToDictionary(item => item.Id);

    public static int MaxLevel(int teamLevel) => data.MaxLevelByTeam[Math.Min(teamLevel, data.MaxLevelByTeam.Length) - 1];

    public static bool ValidCompanion(ArenaCompanion c, ArenaHero[] heroes, int rulesVersion)
    {
        if ((c.UnitId != 5110 && !(rulesVersion >= 12 && c.UnitId is 5104 or 5105) &&
             !Combat.TaggedCompanionAuras.Supports(c.UnitId, rulesVersion)) ||
            !pets.TryGetValue(c.UnitId,out var pet) || c.Rank < pet.InitialRank ||
            c.Rank > data.LevelForRank.Length || c.Level < 1 || c.Level > data.ExperienceByLevel.Length ||
            c.Stars < pet.InitialStars || c.Stars > data.Evolution.Length || c.EquippedMask is < 0 or > 63 ||
            c.PrimaryLevel < pet.SkillInitialLevels[0] || c.PrimaryLevel > c.Level ||
            data.LevelForRank.Take(c.Rank).Any(level => level > c.Level)) return false;
        if (c.Rank < pet.SkillUnlockRanks[1] ? c.SupportLevel != 0 : c.SupportLevel < pet.SkillInitialLevels[1] || c.SupportLevel > c.Level)
            return false;
        bool ValidLevel(int slot, int level) => rulesVersion < 12 || c.Rank < pet.SkillUnlockRanks[slot]
            ? level == 0 : level >= pet.SkillInitialLevels[slot] && level <= c.Level;
        if (!ValidLevel(2,c.ThirdLevel) || !ValidLevel(3,c.AuraLevel)) return false;
        for (int rank=1; rank<=c.Rank; rank++)
            for (int slot=0; slot<6; slot++)
                if ((rank<c.Rank || (c.EquippedMask & (1<<slot))!=0) && gear[pet.GearIds[(rank-1)*6+slot]].RequiredLevel>c.Level)
                    return false;
        return heroes.All(hero => hero.BondPetId != c.UnitId || (hero.BondPetLevel == c.Level && hero.BondPetRank == c.Rank));
    }

    public static bool ValidRoster(ArenaHero[] heroes, int teamLevel)
    {
        var bonded = heroes.Where(hero => hero.BondPetId != 0).ToArray();
        if (bonded.Length == 0) return true;
        int maxLevel = MaxLevel(teamLevel);
        return bonded.All(hero => hero.BondPetLevel <= maxLevel) &&
            bonded.Select(hero => hero.BondPetId).Distinct().Count() == bonded.Length;
    }

    public static bool Valid(ArenaHero hero) =>
        pets.TryGetValue(hero.BondPetId, out var pet) && pet.HeroIds.Contains(hero.UnitId) &&
        hero.BondPetRank >= pet.SkillUnlockRanks[4] && hero.BondPetRank <= data.LevelForRank.Length &&
        hero.BondPetLevel >= 1 && hero.BondPetLevel <= data.ExperienceByLevel.Length &&
        data.LevelForRank.Take(hero.BondPetRank).All(level => level <= hero.BondPetLevel) &&
        hero.BondLevel >= pet.SkillInitialLevels[4] && hero.BondLevel <= hero.BondPetLevel;
}
