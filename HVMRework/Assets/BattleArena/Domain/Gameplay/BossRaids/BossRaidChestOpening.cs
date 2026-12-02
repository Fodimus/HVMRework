using System;
using System.Collections.Generic;
using System.IO;
using BattleArena.BossRaids;
using BattleArena.Items;
namespace BattleArena.Progression
{
    [Serializable] public sealed class BossRaidChestReward { public int type, itemId, amount; public string tag; }

    [Serializable]
    public sealed class BossRaidChestReceipt
    {
        public string requestId;
        public int chestId, level;
        public List<BossRaidChestReward> rewards;
    }
}
