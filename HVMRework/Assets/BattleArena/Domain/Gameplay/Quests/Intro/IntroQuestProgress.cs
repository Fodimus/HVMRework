using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Items;
using BattleArena.Quests;
namespace BattleArena.Progression
{
    [Serializable]
    public sealed class IntroQuestLedger
    {
        public bool initialized;
        public List<int> claimed = new List<int>();
        public int points, wins, stones, energySpent, goldSpent, gemsSpent, arenaChestsOpened, dungeonBattles;
    }
}
