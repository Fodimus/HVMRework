namespace BattleArena.Combat
{
    internal sealed class AllianceAurasPart
    {

        readonly BattleSession core;
        internal AllianceAurasPart(BattleSession core) => this.core = core;
        // These assignments each have one unconditional value. A nonempty tag includes
        // only the matching recipients, unlike the two-value faction auras from v16.
        public static bool TryGetAllianceAura(int skillId, out string tag, out string attribute)
        {
            tag = "";
            switch (skillId)
            {
                case 334: case 6024: case 50334: attribute = "AGILITY"; return true;
                case 5874: case 5904: case 60223: attribute = "INTELLIGENCE"; return true;
                case 5854: case 6494: case 60233: attribute = "PHYSICAL_DAMAGE"; return true;
                case 345: tag = "hunter"; attribute = "PHYSICAL_ARMOR"; return true;
                case 60063: case 60193: case 60243: case 60343: case 60363: case 60373:
                    attribute = "PHYSICAL_ARMOR"; return true;
                case 354: case 60093: attribute = "IGNORE_MAGIC_RESISTANCE"; return true;
                case 60013: attribute = "PHYSICAL_ARMOR_PENETRATION"; return true;
                case 6454: tag = "light"; attribute = "MAGIC_STRENGTH"; return true;
                case 6694: tag = "hunter"; attribute = "MAGIC_STRENGTH"; return true;
                case 394: case 1000034: case 60053: attribute = "MAGIC_STRENGTH"; return true;
                case 5224: case 6414: case 60103: case 60143: case 60253: attribute = "MAGIC_RESISTANCE"; return true;
                default: attribute = tag = null; return false;
            }
        }

        internal static bool SupportsAllianceAura(FighterSkill skill, SkillAssignment slot)
        {
            if (!TryGetAllianceAura(skill.Id, out string tag, out string attribute)) return false;
            var f = skill.Fields;
            var g = slot.Fields;
            // 394 and 1000034 retain enemy selectors from attack actions. Their aura type,
            // Russian descriptions and growth labels all explicitly grant allied magic power.
            if ((skill.Id == 394 || skill.Id == 1000034) &&
                (f.Number("affected_camp") != -1 || f.Number("target_camp") != -1 ||
                 g.Text("growths[1].descr_type") != "increase_every_ally_magic_power")) return false;
            bool plusOne = skill.Id == 354 || skill.Id == 394 || skill.Id == 5224 || skill.Id == 5854 ||
                skill.Id == 6414 || skill.Id == 6454 || skill.Id == 6494 || skill.Id == 6694 || skill.Id == 1000034;
            return f.Number("active_type") == 3 && !f.Flag("manual") && f.Number("buff_id") == 0 &&
                f.Text("passive_attr") == attribute && f.Text("plus_attr") == attribute &&
                f.Number("plus_mul") == (plusOne ? 1 : 0) && f.Text("aura_tag") == tag &&
                f.Number("aura_coeff") == (tag.Length == 0 ? 1 : 0) && f.Number("chain_jumps") == 0 &&
                f.Number("script_args[2]") == 0 && f.Number("script_args[3]") == 0 &&
                g.Text("growths[1].field") == "base_value" && g.Number("growths[1].mul") == 1 &&
                g.Text("growths[2].field").Length == 0;
        }
    }
}
