using System;
using System.Linq;
using System.Net.Http;
using System.Threading.Tasks;
using BattleArena.Combat;
using BattleArena.Progression;
namespace BattleArena.Online
{
    [Serializable] public sealed class NetworkArenaSkill { public int skillId, level; }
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
    [Serializable] public sealed class NetworkArenaPlayerBadge { public int teamLevel, rating; public string guildName; }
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
}
