namespace BattleArena.Combat
{
    internal sealed class FactionAurasPart
    {

        readonly BattleSession core;
        internal FactionAurasPart(BattleSession core) => this.core = core;
        // Columns name the recipient tag and boosted attribute. The fallback column follows
        // skill_slots.growths[2], including the two rows that grow script_arg6 instead of arg1.
        public static bool TryGetFactionAura(int skillId, out string tag, out string attribute, out string otherGrowthField)
        {
            otherGrowthField = "script_args[1]";
            switch (skillId)
            {
                case 85: tag = "ordu"; attribute = "MAGIC_RESISTANCE"; return true;
                case 196: tag = "unholy"; attribute = "MAGIC_RESISTANCE"; return true;
                case 515: tag = "unholy"; attribute = "MAGIC_STRENGTH"; return true;
                case 565: tag = "robot"; attribute = "PHYSICAL_ARMOR"; return true;
                case 5045: tag = "unholy"; attribute = "PHYSICAL_DAMAGE"; return true;
                case 5055: tag = "ordu"; attribute = "PHYSICAL_ARMOR_PENETRATION"; return true;
                case 5065: tag = "robot"; attribute = "PHYSICAL_DAMAGE"; return true;
                case 5095: tag = "light"; attribute = "MAGIC_STRENGTH"; return true;
                case 5165: tag = "light"; attribute = "INTELLIGENCE"; otherGrowthField = "script_args[6]"; return true;
                case 5264: tag = "sea_guards"; attribute = "AGILITY"; otherGrowthField = "script_args[6]"; return true;
                default: tag = attribute = otherGrowthField = null; return false;
            }
        }

        internal static bool SupportsFactionAura(FighterSkill skill, SkillAssignment slot)
        {
            if (!TryGetFactionAura(skill.Id, out string tag, out string attribute, out string otherField)) return false;
            var f = skill.Fields;
            var g = slot.Fields;
            int declaredCamp = skill.Id == 85 || skill.Id == 5264 ? 1 : 0;
            float coefficient = skill.Id == 565 ? 0 : skill.Id == 515 ? 1.2f : 1;
            return f.Number("active_type") == 3 && !f.Flag("manual") && f.Number("buff_id") == 0 &&
                f.Text("aura_tag") == tag && f.Number("aura_coeff") == .5f && f.Text("passive_attr") == attribute &&
                f.Text("plus_attr") == attribute && f.Number("plus_mul") == coefficient &&
                f.Number("target_camp") == declaredCamp && f.Number("affected_camp") == declaredCamp &&
                g.Text("growths[1].field") == "base_value" && g.Number("growths[1].mul") == 1 &&
                g.Text("growths[2].field") == (otherField == "script_args[6]" ? "script_arg6" : "script_arg1") &&
                g.Number("growths[2].mul") == 1 && g.Text("growths[3].field").Length == 0;
        }
    }
}
