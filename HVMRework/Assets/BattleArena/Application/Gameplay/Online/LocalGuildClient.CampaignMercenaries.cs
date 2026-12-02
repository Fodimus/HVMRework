using System;
using System.Net.Http;
using System.Threading.Tasks;
namespace BattleArena.Online
{
    [Serializable] public sealed class CampaignMercenaryOffer
    {
        public string guildId,postingId,ownerId,ownerName,unavailableReason;
        public int power,originalPower,price,ownerGold;
        public bool available;
        public NetworkArenaHero hero;
    }
    [Serializable] public sealed class CampaignMercenaryOffers
    {
        public long serverTime,nextResetAt;
        public CampaignMercenaryOffer[] offers;
    }
    [Serializable] public sealed class CampaignMercenaryHire
    {
        public string requestId,guildId,renterId,postingId,ownerId,ownerName;
        public int price,ownerGold,power;
        public long hiredAt;
        public NetworkArenaHero hero;
    }
}
