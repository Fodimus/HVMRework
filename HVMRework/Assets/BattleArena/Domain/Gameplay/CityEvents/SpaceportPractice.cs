using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Arena.Training;
using BattleArena.CityEvents;
namespace BattleArena.Progression
{
    [Serializable] public sealed class SpaceportPracticeReceipt
    {
        public string token;
        public int flight, sector, experience, bonusGold, stars;
        public bool victory;
    }
}
