using System;
using System.Net.Http;
using System.Threading.Tasks;

namespace BattleArena.Online
{
    [Serializable] public sealed class HydraAttempt
    {
        public string id, eventId, status;
        public int[] heroIds;
        public NetworkArenaHero[] heroes;
        public int bossId, bossLevel, seed, battleSeconds, damageCap, creditedDamage, souls, reachedLevel;
        public long startingHealth;
    }
    [Serializable] public sealed class HydraMember
    {
        public string guestId, displayName;
        public int souls, attempts;
        public long damage;
        public int teamLevel;
        public bool isSelf;
        public string role;
    }
    [Serializable] public sealed class HydraPrize
    {
        public string eventId;
        public int chestLevel, coins;
        public long claimedAtUnixSeconds;
    }
    [Serializable] public sealed class HydraStanding
    {
        public int place, souls;
        public int badgeBackground, badgeEmblem;
        public string guildId, guildName;
    }
    [Serializable] public sealed class HydraState
    {
        public string eventId, guildId, status;
        public int bossId, bossLevel, requiredTeamLevel, maxAttempts, attemptsLeft, minHeroes, maxHeroes, battleSeconds;
        public long maxHealth, health, totalDamage, closesAtUnixSeconds;
        public int[] usedHeroIds, rosterHeroIds;
        public NetworkArenaHero[] roster;
        public HydraAttempt active, last;
        public HydraMember[] members;
        public bool leader, eligible, canClaim, chestClaimed;
        public int souls, chestLevel, prizeCoins;
        public string[] arenaChestMatchIds, unclaimedEventIds;
        public HydraPrize[] prizes;
        public HydraStanding[] rankings;
        public long nextRoundAtUnixSeconds;
        public long serverTime;
        public int[] chestStages;
    }

    public sealed partial class LocalGuildClient
    {
        [Serializable] sealed class HydraRosterBody { public int teamLevel; public NetworkArenaHero[] heroes; }
        [Serializable] sealed class HydraStartBody { public string previousEventId; }
        [Serializable] sealed class HydraArenaChestBody { public string eventId, matchId; }
        [Serializable] sealed class HydraBeginBody { public string eventId, requestId; public int[] heroIds; }
        [Serializable] sealed class HydraFinishBody { public string eventId, attemptId; public int damage; }
        [Serializable] sealed class HydraClaimBody { public string eventId; }

        public Task<HydraState> Hydra(string eventId = null) => Send<HydraState>(HttpMethod.Get,
            eventId == null ? "hydra" : "hydra?eventId=" + Uri.EscapeDataString(eventId));
        public Task<HydraState> PublishHydraRoster(int teamLevel, NetworkArenaHero[] heroes) =>
            Send<HydraState>(HttpMethod.Put, "hydra/roster", new HydraRosterBody { teamLevel = teamLevel, heroes = heroes });
        public Task<HydraState> StartHydra(string previousEventId = null) =>
            Send<HydraState>(HttpMethod.Post, "hydra/start", new HydraStartBody { previousEventId = previousEventId });
        public Task<HydraState> OpenHydraArenaChest(string eventId, string matchId) =>
            Send<HydraState>(HttpMethod.Post, "hydra/arena-chests/open", new HydraArenaChestBody { eventId = eventId, matchId = matchId });
        public Task<HydraState> BeginHydra(string eventId, string requestId, int[] heroIds) =>
            Send<HydraState>(HttpMethod.Post, "hydra/attempts", new HydraBeginBody { eventId = eventId, requestId = requestId, heroIds = heroIds });
        public Task<HydraState> FinishHydra(string eventId, string attemptId, int damage) =>
            Send<HydraState>(HttpMethod.Post, "hydra/attempts/result", new HydraFinishBody { eventId = eventId, attemptId = attemptId, damage = damage });
        public Task<HydraState> ClaimHydraChest(string eventId) =>
            Send<HydraState>(HttpMethod.Post, "hydra/claim", new HydraClaimBody { eventId = eventId });
    }
}
