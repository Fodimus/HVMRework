using System;
using System.Net.Http;
using System.Threading.Tasks;
namespace BattleArena.Online
{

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
