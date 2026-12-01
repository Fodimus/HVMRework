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
    [Serializable] public sealed class CampaignMercenaryReward
    {
        public string requestId,renterName;
        public int unitId,gold;
        public long createdAt,expiresAt,claimedAt;
    }
    [Serializable] public sealed class CampaignMercenaryRewards { public CampaignMercenaryReward[] rewards; }

    public sealed partial class LocalGuildClient
    {
        [Serializable] sealed class CampaignHireInput { public string requestId; public int teamLevel,expectedPrice; }
        public Task<CampaignMercenaryOffers> CampaignMercenaryOffers(string guildId,int teamLevel)
            => Send<CampaignMercenaryOffers>(HttpMethod.Get,CampPath(guildId)+"/campaign?teamLevel="+teamLevel);
        public Task<CampaignMercenaryHire> HireCampaignMercenary(string guildId,string postingId,string requestId,int teamLevel,int expectedPrice)
            => Send<CampaignMercenaryHire>(HttpMethod.Post,CampPath(guildId)+"/"+Uri.EscapeDataString(postingId)+"/campaign",
                new CampaignHireInput { requestId=requestId,teamLevel=teamLevel,expectedPrice=expectedPrice });
        public Task<CampaignMercenaryRewards> CampaignMercenaryRewards()
            => Send<CampaignMercenaryRewards>(HttpMethod.Get,"me/mercenary-rewards");
        public Task<CampaignMercenaryReward> ClaimCampaignMercenaryReward(string requestId)
            => Send<CampaignMercenaryReward>(HttpMethod.Post,"me/mercenary-rewards/"+Uri.EscapeDataString(requestId)+"/claim");
    }
}
