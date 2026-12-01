using System;
using BattleArena.Combat;

namespace BattleArena.Collection
{
    public readonly struct HeroParameterValue
    {
        public readonly string Label;
        public readonly int Base, Bonus;

        HeroParameterValue(string label,float natural,float current)
        {
            Label=label;
            Base=(int)Math.Floor(natural+.5d);
            Bonus=(int)Math.Floor(current+.5d)-Base;
        }

        // Published reading order, two cells per row. The header floors raw HP
        // separately, so the HP label and the total shown here can differ by one.
        internal static HeroParameterValue[] Read(BattleFighter natural,BattleFighter current)
        {
            HeroParameterValue Value(string label,string key) => new HeroParameterValue(label,
                natural.GetAttribute(key),current.GetAttribute(key));
            return new[] {Value("Сила","STRENGTH"),Value("Интеллект","INTELLIGENCE"),
                Value("Ловкость","AGILITY"),Value("Физ. атака","PHYSICAL_DAMAGE"),
                Value("Маг. сила","MAGIC_STRENGTH"),Value("Броня","PHYSICAL_ARMOR"),
                Value("Сопр. магии","MAGIC_RESISTANCE"),Value("Физ. крит","PHYSICAL_CRIT"),
                Value("Маг. крит","MAGICAL_CRIT"),new HeroParameterValue("Здоровье",natural.RawMaxHealth,current.RawMaxHealth)};
        }
    }
}
