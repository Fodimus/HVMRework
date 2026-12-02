using System;
using System.Net.Http;
using System.Threading.Tasks;
namespace BattleArena.Online
{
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
}
