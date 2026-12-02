using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.BossRaids;
namespace BattleArena.Progression
{
    [Serializable] public sealed class BossRaidWin { public int stageId, wins; }
    [Serializable] public sealed class BossRaidChest { public int chestId; public string chestKey; public long count; }

    public sealed class BossRaidPrize
    {
        public bool First;
        public int Gold, ExperiencePerHero, ChestId;
        public string ChestKey;
    }
}
