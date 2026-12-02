using System;
using System.Linq;
using System.Net.Http;
using System.Threading.Tasks;
using BattleArena.Combat;
using BattleArena.Progression;
namespace BattleArena.Online
{
    [Serializable] public sealed class NetworkArenaHero
    {
        public int unitId, level, stars, rank;
        public int bondPetId, bondPetLevel, bondPetRank, bondLevel;
        public int[] equipment;
        public int[] enchantments;
        public NetworkArenaSkill[] skills;

        public static NetworkArenaHero FromProfile(HeroProgress hero, ArenaPetBond bond = null) => new NetworkArenaHero
        {
            unitId = hero.unitId, level = hero.level, stars = hero.stars, rank = hero.rank,
            bondPetId = bond?.PetId ?? 0, bondPetLevel = bond?.PetLevel ?? 0,
            bondPetRank = bond?.PetRank ?? 0, bondLevel = bond?.Level ?? 0,
            equipment = hero.equipment ?? Array.Empty<int>(),
            enchantments = hero.EquipmentEnchantingComponent.GetEnchantmentLevels(),
            skills = hero.trainedSkills?.Select(s => new NetworkArenaSkill { skillId = s.skillId, level = s.level }).ToArray()
                ?? Array.Empty<NetworkArenaSkill>()
        };

        public ArenaMember ToMember() => new ArenaMember
        {
            UnitId = unitId, Level = level, Stars = stars, Rank = rank, Equipment = equipment, Enchantments = enchantments,
            PetBond = ToPetBond(),
            Skills = skills?.Select(s => new ArenaSkillLevel { SkillId = s.skillId, Level = s.level }).ToArray()
        };

        public ArenaPetBond ToPetBond() => bondPetId == 0 && bondPetLevel == 0 && bondPetRank == 0 && bondLevel == 0
            ? null : new ArenaPetBond { PetId = bondPetId, PetLevel = bondPetLevel, PetRank = bondPetRank, Level = bondLevel };
    }
    [Serializable] public sealed class NetworkArenaSquad { public NetworkArenaHero[] heroes; public int rulesVersion,portPower,teamLevel; public NetworkArenaCompanion companion; }
    [Serializable] public sealed class NetworkArenaPlayer
    {
        public string guestId, displayName;
        public NetworkArenaPlayerBadge badge;
        public int rulesVersion;
        public NetworkArenaHero[] heroes;
        public NetworkArenaCompanion companion;
        public ArenaParty ToParty() => new ArenaParty { Members = heroes.Select(h => h.ToMember()).ToArray(), Companion=companion?.ToLoadout() };
    }
    [Serializable] public sealed class NetworkArenaMatch
    {
        public string id, status, mode, reason;
        public int seed, completedTurn, winnerSeat;
        public long finishedAtUnixSeconds;
        public bool prizeChestAwarded;
        public NetworkArenaPlayer[] players;
        public NetworkArenaEvent[] events;
        public NetworkArenaReceipt[] receipts;
        public bool[] submitted, reported;
        public bool Terminal => status == "finished" || status == "disputed";
        // Older services and saved matches omit the negotiated capabilities of both squads.
        public int RulesVersion => Math.Min(players[0].rulesVersion, players[1].rulesVersion);
    }
}
