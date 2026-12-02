using System;
using System.Net.Http;
using System.Threading.Tasks;
namespace BattleArena.Online
{
    [Serializable] public sealed class CampaignMercenaryReward
    {
        public string requestId,renterName;
        public int unitId,gold;
        public long createdAt,expiresAt,claimedAt;
    }
    [Serializable] public sealed class CampaignMercenaryRewards { public CampaignMercenaryReward[] rewards; }
}
