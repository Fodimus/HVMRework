using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Arena.Training;
using BattleArena.Progression;
namespace BattleArena.Arena.Training
{

    [Serializable]
    public sealed class ArenaTrainingReceipt
    {
        public string token;
        public int opponentId;
        public bool victory;
    }
}
