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
}
