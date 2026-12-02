using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Collection;
using BattleArena.Items;
using BattleArena.Items.Crafting;
using BattleArena.Pets;
namespace BattleArena.Progression
{
    public enum DefeatAction { Experience, Evolution, Skills, Equipment, Enchantment }

    public sealed class DefeatSuggestion
    {
        public readonly DefeatAction Action;
        public int UnitId { get; private set; }
        public int Slot { get; private set; }
        public bool Pet { get; private set; }

        public DefeatSuggestion(DefeatAction action) { Action=action; }

        internal void Offer(int unitId,bool pet=false,int slot=-1)
        {
            if(UnitId!=0) return;
            UnitId=unitId; Pet=pet; Slot=slot;
        }
    }
}
