using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Online;
namespace BattleArena.Progression
{
    [Serializable]
    public sealed class HydraPending
    {
        public string guildId, eventId, attemptId;
        public bool finished;
        public int damage;
    }
}
