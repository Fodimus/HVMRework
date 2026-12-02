using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Online;
namespace BattleArena.Progression
{
    [Serializable] public sealed class CampaignHireOrder
    {
        public string requestId, guildId, renterId, postingId, ownerId;
        public int unitId, price, teamLevel;
    }
}
