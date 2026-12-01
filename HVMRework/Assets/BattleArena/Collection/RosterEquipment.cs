using System;
using System.Collections.Generic;
using BattleArena.Items;

namespace BattleArena.Progression
{
    public enum RosterGearHint { Worn, Search, Farm, EquipLater, Equip }

    public sealed partial class CampaignProgress
    {
        public RosterGearHint GetRosterGearHint(HeroProgress hero,int itemId,bool worn,Func<int,bool> farmable)
        {
            if(worn) return RosterGearHint.Worn;
            if(!ItemCatalog.Load().TryGetItem(itemId,out var item)) return RosterGearHint.Search;
            bool level=hero.level>=item.RequiredHeroLevel;
            if(Obtainable(itemId,1,new Dictionary<int,long>(),_=>false))
                return level?RosterGearHint.Equip:RosterGearHint.EquipLater;
            return level && Obtainable(itemId,1,new Dictionary<int,long>(),farmable)?RosterGearHint.Farm:RosterGearHint.Search;
        }
    }
}
