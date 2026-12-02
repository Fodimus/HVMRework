using System;
using System.Collections.Generic;
using BattleArena.Items;
namespace BattleArena.Progression
{
    public sealed class HeroPotionOption
    {
        public int ItemId { get; }
        public int Experience { get; }
        public long Owned { get; }
        public string Name { get; }
        public string UnavailableReason { get; }
        public bool CanUse => UnavailableReason.Length == 0;

        internal HeroPotionOption(int itemId, int experience, long owned, string name, string reason)
        {
            ItemId = itemId;
            Experience = experience;
            Owned = owned;
            Name = name;
            UnavailableReason = reason;
        }
    }
}
