using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Items;
namespace BattleArena.Progression
{
    [Serializable]
    public sealed class WornEnchantment
    {
        public int rank,slot,itemId,points;
    }

    public sealed class EnchantMaterial
    {
        public ItemDefinition Item;
        public int Value;
        public long Owned;
    }

    public sealed class EquipmentEnchantQuote
    {
        public int HeroId,Rank,Slot,ItemId,MaterialId,Quantity,Points,Gain,Excess,Gold,Stars,NewStars;
        public ItemDefinition Item;
        public EnchantmentGrade Grade;
        public EnchantMaterial[] Materials=Array.Empty<EnchantMaterial>();
        public string Reason;
        public bool CanApply => string.IsNullOrEmpty(Reason);
    }
}
