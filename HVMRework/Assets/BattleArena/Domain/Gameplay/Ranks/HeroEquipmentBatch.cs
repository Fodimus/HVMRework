using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Items;
namespace BattleArena.Progression
{
    public sealed class HeroEquipmentBatch
    {
        public int Rank { get; }
        public int[] Slots { get; }
        public int[] ItemIds { get; }
        internal int HeroId { get; }

        internal HeroEquipmentBatch(int heroId, int rank, int[] slots, int[] itemIds)
        {
            HeroId = heroId;
            Rank = rank;
            Slots = slots;
            ItemIds = itemIds;
        }
    }
}
