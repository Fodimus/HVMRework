using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Items;
using BattleArena.Tables;
namespace BattleArena.Progression
{
    [Serializable]
    public sealed class HeroExperienceTable
    {
        public int[] thresholds;
    }
}
