using System;
using System.Collections.Generic;
using BattleArena.Trials;
using BattleArena.Portals;
namespace BattleArena.Progression
{
    [Serializable] public sealed class TrialIslandProgress
    {
        public int islandId, bestTier, victories, rewardedTier;
        public long rewardDay;
    }
}
