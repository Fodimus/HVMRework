using System;
using System.Net.Http;
using System.Threading.Tasks;
namespace BattleArena.Online
{

    internal sealed class CampaignMercenariesPart
    {

        readonly LocalGuildClient core;
        internal CampaignMercenariesPart(LocalGuildClient core) => this.core = core;
        public Task<CampaignMercenaryOffers> CampaignMercenaryOffers(string guildId,int teamLevel)
            => core.Send<CampaignMercenaryOffers>(HttpMethod.Get,GuildMercenaryClient.CampPath(guildId)+"/campaign?teamLevel="+teamLevel);
        public Task<CampaignMercenaryHire> HireCampaignMercenary(string guildId,string postingId,string requestId,int teamLevel,int expectedPrice)
            => core.Send<CampaignMercenaryHire>(HttpMethod.Post,GuildMercenaryClient.CampPath(guildId)+"/"+Uri.EscapeDataString(postingId)+"/campaign",
                new CampaignHireInput { requestId=requestId,teamLevel=teamLevel,expectedPrice=expectedPrice });
        public Task<CampaignMercenaryRewards> CampaignMercenaryRewards()
            => core.Send<CampaignMercenaryRewards>(HttpMethod.Get,"me/mercenary-rewards");
        public Task<CampaignMercenaryReward> ClaimCampaignMercenaryReward(string requestId)
            => core.Send<CampaignMercenaryReward>(HttpMethod.Post,"me/mercenary-rewards/"+Uri.EscapeDataString(requestId)+"/claim");
    }

    [Serializable] internal sealed class CampaignHireInput { public string requestId; public int teamLevel,expectedPrice; }
}
