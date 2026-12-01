using System;
using System.Linq;
using System.Net.Http;
using System.Threading.Tasks;
using BattleArena.Combat;
using BattleArena.Progression;

namespace BattleArena.Online
{
    [Serializable] public sealed class NetworkArenaSkill { public int skillId, level; }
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
            enchantments = hero.GetEnchantmentLevels(),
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
    [Serializable] public sealed class NetworkArenaCompanion
    {
        public int unitId, level, rank, stars, equippedMask, primaryLevel, supportLevel, thirdLevel, auraLevel;
        public static NetworkArenaCompanion FromLoadout(CampaignPetLoadout pet) =>
            pet == null || !CampaignPetLoadout.SupportsActivePet(pet.Id,BattleSession.CurrentRulesVersion) ? null : new NetworkArenaCompanion {
                unitId=pet.Id, level=pet.Level, rank=pet.Rank, stars=pet.Stars, equippedMask=pet.EquippedMask,
                primaryLevel=pet.PrimaryLevel, supportLevel=pet.SupportLevel, thirdLevel=pet.ThirdLevel, auraLevel=pet.AuraLevel
            };
        public CampaignPetLoadout ToLoadout() => unitId == 0 ? null :
            new CampaignPetLoadout(unitId,rank,level,stars,equippedMask,primaryLevel,supportLevel,thirdLevel,auraLevel);
    }
    [Serializable] public sealed class NetworkArenaSquad { public NetworkArenaHero[] heroes; public int rulesVersion,portPower,teamLevel; public NetworkArenaCompanion companion; }
    [Serializable] public sealed class NetworkArenaPlayerBadge { public int teamLevel, rating; public string guildName; }
    [Serializable] public sealed class NetworkArenaPlayer
    {
        public string guestId, displayName;
        public NetworkArenaPlayerBadge badge;
        public int rulesVersion;
        public NetworkArenaHero[] heroes;
        public NetworkArenaCompanion companion;
        public ArenaParty ToParty() => new ArenaParty { Members = heroes.Select(h => h.ToMember()).ToArray(), Companion=companion?.ToLoadout() };
    }
    [Serializable] public sealed class ArenaQueueState { public string status, matchId, mode; }
    [Serializable] public sealed class NetworkArenaChest
    {
        public string id;
        public int slot, typeId, level;
        public long awardedAtUnixSeconds, startedAtUnixSeconds, readyAtUnixSeconds;
    }
    [Serializable] public sealed class NetworkArenaChestReward { public int type, itemId, amount; }
    [Serializable] public sealed class NetworkArenaChestClaim
    {
        public string id, guestId, chestId;
        public string rushOrder;
        public int gemsSpent;
        public long claimedAtUnixSeconds;
        public NetworkArenaChestReward[] rewards;
    }
    [Serializable] public sealed class ArenaChestRushRequest { public string order; public int maxGems; }
    [Serializable] public sealed class NetworkArenaChestState
    {
        public int capacity;
        public long serverNowUnixSeconds;
        public bool autoAvailable, autoEnabled;
        public NetworkArenaChest[] chests;
        public NetworkArenaChestClaim[] claims;
        public NetworkArenaSoulState souls;
    }
    [Serializable] public sealed class NetworkArenaSoulState
    {
        public bool unlocked;
        public int progress, required, available;
        public long nextAtUnixSeconds;
        public ReservedArenaSoulChest[] reserved;
    }
    [Serializable] public sealed class ReservedArenaSoulChest
    {
        public int sequence, chestType, level;
        public long reservedAtUnixSeconds;
    }
    [Serializable] public sealed class NetworkArenaEvent { public int seq, turn, seat, unitId; public string action; }
    [Serializable] public sealed class NetworkArenaReceipt
    {
        public string id, guestId, matchId;
        public int ratingBefore, ratingAfter, leagueBefore, leagueAfter, arenaCoins, teamExp, openingCoins, paidWinNumber;
        public long issuedAtUnixSeconds;
    }
    [Serializable] public sealed class NetworkArenaStanding
    {
        public int place, rating, league;
        public string displayName, leagueName;
    }
    [Serializable] public sealed class NetworkArenaHistory
    {
        public NetworkArenaReceipt[] receipts;
        public NetworkArenaStanding self;
        public NetworkArenaStanding[] leaders;
        public int paidWinsToday, paidWinLimit, nextLeagueRating;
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

    public sealed partial class LocalGuildClient
    {
        [Serializable] sealed class ArenaOrder { public int turn, unitId; public string action; }
        [Serializable] sealed class ArenaReport { public int turn, winnerSeat; public string stateHash; }
        [Serializable] sealed class ArenaChestAuto { public bool enabled; }
        [Serializable] sealed class SoulReservation { public int utcOffsetMinutes; }
        static string MatchPath(string id, bool tournament) => (tournament ? "tournament/matches/" : "arena/matches/") + Uri.EscapeDataString(id);
        public Task<NetworkArenaSquad> PublishSquad(NetworkArenaHero[] heroes, CampaignPetLoadout pet = null,int portPower=0,int teamLevel=0) =>
            Send<NetworkArenaSquad>(HttpMethod.Put, "arena/squad", new NetworkArenaSquad
                { heroes = heroes, rulesVersion = BattleSession.CurrentRulesVersion, companion=NetworkArenaCompanion.FromLoadout(pet),
                    portPower=portPower,teamLevel=teamLevel });
        public Task<ArenaQueueState> ArenaQueue() => Send<ArenaQueueState>(HttpMethod.Get, "arena/queue");
        public Task<ArenaQueueState> JoinArenaQueue(bool rated = true) =>
            Send<ArenaQueueState>(HttpMethod.Post, rated ? "arena/chest-queue" : "arena/unrated-queue");
        public Task<NetworkArenaChestState> ArenaChests() => Send<NetworkArenaChestState>(HttpMethod.Get,"arena/chests");
        public Task<NetworkArenaChestState> ReserveSoulChest(int sequence) => Send<NetworkArenaChestState>(HttpMethod.Post,
            "arena/soul-chests/"+sequence+"/reserve",new SoulReservation { utcOffsetMinutes=(int)DateTimeOffset.Now.Offset.TotalMinutes });
        public Task<NetworkArenaChestState> StartArenaChest(string id) => Send<NetworkArenaChestState>(HttpMethod.Post,"arena/chests/"+Uri.EscapeDataString(id)+"/start");
        public Task<NetworkArenaChestState> ClaimArenaChest(string id) => Send<NetworkArenaChestState>(HttpMethod.Post,"arena/chests/"+Uri.EscapeDataString(id)+"/claim");
        public Task<NetworkArenaChestState> RushArenaChest(string id,ArenaChestRushRequest order) =>
            Send<NetworkArenaChestState>(HttpMethod.Post,"arena/chests/"+Uri.EscapeDataString(id)+"/rush",order);
        public Task<NetworkArenaChestState> SetArenaChestAuto(bool enabled) => Send<NetworkArenaChestState>(HttpMethod.Put,"arena/chests/auto",new ArenaChestAuto { enabled=enabled });
        public Task<NetworkArenaHistory> ArenaHistory() => Send<NetworkArenaHistory>(HttpMethod.Get, "arena/history");
        public Task<ArenaQueueState> CancelArenaQueue() => Send<ArenaQueueState>(HttpMethod.Delete, "arena/queue");
        public Task<NetworkArenaMatch> ArenaMatch(string id, int after, bool tournament = false) =>
            Send<NetworkArenaMatch>(HttpMethod.Get, MatchPath(id, tournament) + "?after=" + after);
        public Task<NetworkArenaMatch> Order(string id, int turn, int unit, bool tournament = false) =>
            Send<NetworkArenaMatch>(HttpMethod.Post, MatchPath(id, tournament) + "/commands",
                new ArenaOrder { turn = turn, unitId = unit, action = unit == 0 ? "advance" : "ultimate" });
        public Task<NetworkArenaMatch> Report(string id, int turn, int seat, string hash, bool tournament = false) =>
            Send<NetworkArenaMatch>(HttpMethod.Post, MatchPath(id, tournament) + "/result",
                new ArenaReport { turn = turn, winnerSeat = seat, stateHash = hash });
        public Task<NetworkArenaMatch> Forfeit(string id, bool tournament = false) =>
            Send<NetworkArenaMatch>(HttpMethod.Post, MatchPath(id, tournament) + "/forfeit");
    }
}
