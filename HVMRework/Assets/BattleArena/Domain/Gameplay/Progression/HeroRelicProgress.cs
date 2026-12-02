using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Items;
namespace BattleArena.Progression
{
    [Serializable]
    public sealed class HeroRelicStack
    {
        // Published variant and skill identifiers belong to different tables.
        public int variantId, skillId, heroId, slot, quality;
        public string tag, argument;
        public long count;
        public bool SameItem(HeroRelicStack other) => other != null && variantId == other.variantId &&
            skillId == other.skillId && tag == other.tag && argument == other.argument &&
            (variantId > 0 || quality == other.quality);
        public bool SameStack(HeroRelicStack other) => SameItem(other) && heroId == other.heroId && slot == other.slot;
        public HeroRelicStack At(int hero, int socket) => new HeroRelicStack { variantId = variantId, skillId = skillId,
            tag = tag, argument = argument, quality = quality, heroId = hero, slot = socket, count = 1 };
        public string Name => HeroRelicCatalog.Find(skillId)?.name ??
            (variantId > 0 ? $"Реликвия №{variantId}" : "Реликвия");
    }
}
