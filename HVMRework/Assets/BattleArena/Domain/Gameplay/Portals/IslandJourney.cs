using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Items;
using BattleArena.Portals;
namespace BattleArena.Progression
{
    [Serializable] public sealed class IslandVisitRecord
    {
        public int islandId, bestTier, attempts;
        public long attemptDay;
    }

    public sealed class IslandReceipt
    {
        public int TeamExperience, HeroExperienceEach;
        public readonly List<ItemQuantity> Items=new List<ItemQuantity>();
        public string Text => string.Join(" · ",Items.Select(e=>
            (ItemCatalog.Load().TryGetItem(e.id,out var item)?item.Name:$"№{e.id}")+" ×"+e.count));
    }
}
