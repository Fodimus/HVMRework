using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Items;
using BattleArena.Online;
namespace BattleArena.Progression
{
    [Serializable]
    public sealed class ArenaChestPayment
    {
        public string guest, chest, order;
        public int reserved;
    }
}
