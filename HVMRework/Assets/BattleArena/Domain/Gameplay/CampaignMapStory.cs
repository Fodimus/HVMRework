using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.BossRaids;
using BattleArena.Campaign;
namespace BattleArena.Progression
{
    [Serializable]
    public sealed class BookChestReceipt
    {
        public int stars, chestId, count, level;
        public List<BossRaidChestReward> rewards;
    }
}
