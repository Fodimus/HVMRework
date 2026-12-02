using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.BossRaids;
using BattleArena.Tables;
namespace BattleArena.Progression
{
    [Serializable]
    public sealed class DailyChestReceipt
    {
        public long day;
        public int slot, setId, chestId, level;
        public List<BossRaidChestReward> rewards;
    }

    public sealed class DailyChestMilestone
    {
        public int Slot, Target, ChestId;
        public bool Claimed, Claimable;
    }

    public sealed class DailyChestBoard
    {
        public long Day;
        public int Points, SetId;
        public DailyChestMilestone[] Milestones;
        public DailyChestReceipt[] Receipts;
    }

    [Serializable]
    public sealed class DailyChestLedger
    {
        public long utcDay;
        public int setId, lootSeed;
        public List<DailyChestReceipt> receipts;
    }
}
