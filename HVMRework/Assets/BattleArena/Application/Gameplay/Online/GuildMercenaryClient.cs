using System;
using System.Net.Http;
using System.Threading.Tasks;
namespace BattleArena.Online
{
    [Serializable] public sealed class GuildMercenaryPosting
    {
        public string id,guildId,ownerId,ownerName;
        public int slot,earnedHours;
        public long sentAt;
        public NetworkArenaHero hero;
    }
    [Serializable] public sealed class GuildMercenaryCamp
    {
        public long serverTime;
        public int positions,recallAfter,servicePeriod;
        public GuildMercenaryPosting[] posts,ownHistory;
        public CampaignMercenaryOffer[] offers;
    }
}
