using System.Collections.Generic;
using System.IO;

namespace BattleArena.Combat
{
    internal sealed class BattleHostileAura
    {
        internal readonly int SkillId;
        internal readonly string Attribute, Tag;
        internal readonly float TaggedValue, OtherValue;

        internal BattleHostileAura(BattleAbility ability)
        {
            SkillId = ability.SkillId;
            Attribute = ability.Skill.Fields.Text("passive_attr");
            Tag = ability.Skill.Fields.Text("aura_tag");
            TaggedValue = ability.Number("base_value");
            OtherValue = Tag.Length == 0 ? TaggedValue : ability.Number("script_args[1]");
        }

        internal float Against(BattleFighter recipient) =>
            Tag.Length == 0 || TargetingPart.HasUnitTag(recipient, Tag) ? TaggedValue : OtherValue;

        internal void Write(BinaryWriter writer)
        {
            writer.Write("hostile-aura-v7");
            writer.Write(SkillId);
            writer.Write(TaggedValue);
            writer.Write(OtherValue);
        }
    }

    internal sealed class HostileAurasPart
    {

        readonly BattleSession core;
        internal HostileAurasPart(BattleSession core) => this.core = core;

        public static bool SupportsHostileAura(FighterSkill skill, SkillAssignment slot, int rulesVersion = BattleSession.CurrentRulesVersion)
        {
            if (rulesVersion < 7) return false;
            string attribute;
            switch (skill.Id)
            {
                case 5075 when rulesVersion >= 13: attribute = "DODGE"; break;
                case 60043 when rulesVersion >= 13: attribute = "HIT"; break;
                case 5135 when rulesVersion >= 14: attribute = "PHYSICAL_CRIT"; break;
                case 5534 when rulesVersion >= 15: attribute = "HEAL"; break;
                case 6964 when rulesVersion >= 15:
                    var plague = skill.Fields;
                    return plague.Number("active_type")==4 && plague.Text("passive_attr")=="HEAL_MOD" &&
                        plague.Text("aura_tag")=="" && plague.Number("base_value")==-.9f &&
                        slot.Fields.Text("growths[1].field")=="script_arg2";
                case 203: attribute = "MAGIC_STRENGTH"; break;
                case 254: case 5105: attribute = "PHYSICAL_DAMAGE"; break;
                case 5584: case 6194: case 60283: attribute = "MAGIC_RESISTANCE"; break;
                case 6144: case 60293: attribute = "PHYSICAL_ARMOR"; break;
                case 60073: case 60313: attribute = "HEAL_MOD"; break;
                default: return false;
            }
            var f = skill.Fields;
            if (f.Number("active_type") != 4 || f.Text("passive_attr") != attribute ||
                f.Text("plus_attr") != attribute || f.Number("plus_mul") != (skill.Id == 5075 ? 1 : 0) ||
                slot.Fields.Text("growths[1].field") != "base_value" || slot.Fields.Number("growths[1].value") >= 0)
                return false;
            if (skill.Id == 203)
                return f.Text("aura_tag") == "robot" && f.Number("aura_coeff") == .5f &&
                    slot.Fields.Text("growths[2].field") == "script_arg1" && slot.Fields.Number("growths[2].value") < 0;
            return f.Text("aura_tag").Length == 0 && f.Number("aura_coeff") == 1 && slot.Fields.Text("growths[2].field").Length == 0;
        }

        internal float HostileAuraFor(BattleFighter recipient, string attribute)
        {
            if (!recipient.IsAlive || string.IsNullOrEmpty(attribute)) return 0;
            float pet=core.PetModifiersPart.PetAuraFor(recipient,attribute,true);
            if (!core.hasHostileAuras) return pet;
            // Charm and death can change which roster members are enemies between two hits on one tick.
            return pet + HostileAuraFrom(core.heroes, recipient, attribute) + HostileAuraFrom(core.enemies, recipient, attribute);
        }

        internal 
        static float HostileAuraFrom(List<BattleFighter> roster, BattleFighter recipient, string attribute)
        {
            float sum = 0;
            foreach (var source in roster)
                if (source.HostileAura?.Attribute == attribute && source.IsAlive && source.CombatEnemySide != recipient.CombatEnemySide)
                    sum += source.HostileAura.Against(recipient);
            return sum;
        }
    }
}
