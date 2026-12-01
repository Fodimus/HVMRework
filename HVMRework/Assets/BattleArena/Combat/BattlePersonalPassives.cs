using System;
using System.Collections.Generic;

namespace BattleArena.Combat
{
    internal sealed class BattlePersonalPassives
    {
        // Audited against the published slot, skill row and localized description. A number of
        // other active_type=2 rows also affect summons, block resurrection, or describe an aura.
        private static readonly HashSet<int> PersonalStatSkills = new HashSet<int>
        {
            104, 274, 463, 5324,                                       // AGILITY
            74, 114, 134, 414, 5674, 5724, 6084,                       // DODGE
            94, 5054,                                                  // HASTEV
            145, 164, 204, 295, 474, 544, 5154, 5334, 5644, 6074,     // HP
            214, 5074, 5094, 5394, 5574, 5704, 6304, 1000014, 1000055, // INTELLIGENCE
            64, 315, 355, 5164, 5204, 5794, 5964, 6274,               // MAGICAL_CRIT
            54, 205, 374, 464, 614, 5514,                              // MAGIC_RESISTANCE
            44, 584, 5664,                                             // MAGIC_STRENGTH
            154, 284, 294, 5104, 1000084,                              // PHYSICAL_ARMOR
            364, 484,                                                  // PHYSICAL_ARMOR_PENETRATION
            25, 234, 5524, 5734,                                       // PHYSICAL_CRIT
            375, 6164,                                                 // PHYSICAL_DAMAGE
            454,                                                       // PHYSICAL_IMMUNE
            14, 144, 244, 304, 444, 504,                               // STRENGTH
            5064,                                                      // TENACITYATT
            494, 5044, 5444, 5634                                      // VAMPIREV
        };

        private readonly Dictionary<string, float> totals = new Dictionary<string, float>(StringComparer.Ordinal);

        private static readonly HashSet<int> AccuracySkills = new HashSet<int>
        {
            5025, 5504, 60012,                         // HIT
            5034, 5084, 5134, 5184, 5834, 5884          // DODGE
        };

        internal static bool Supports(FighterSkill skill, SkillAssignment slot, int rulesVersion)
        {
            var f = skill.Fields;
            if (rulesVersion >= 15 && (skill.Id==5194 || skill.Id==60072))
                return f.Number("active_type")==2 && f.Text("passive_attr")=="VAMPIREV" && f.Text("plus_attr")=="VAMPIREV" &&
                    f.Number("plus_mul")==(skill.Id==5194?1:0) && f.Number("buff_id")==0 &&
                    slot.Fields.Text("growths[1].field")=="base_value" && slot.Fields.Text("growths[2].field").Length==0;
            if (rulesVersion >= 14 && (skill.Id == 5505 || skill.Id == 5824))
                return f.Number("active_type") == 2 && f.Text("passive_attr") == "PHYSICAL_DAMAGE" &&
                    (skill.Id == 5824 ? slot.Fields.Text("growths[1].field") == "PHYSICAL_DAMAGE" :
                     slot.Fields.Text("growths[1].field") == "base_value" && slot.Fields.Text("growths[2].field") == "script_arg1");
            if (rulesVersion >= 14 && skill.Id == 6094)
                return f.Number("active_type") == 2 && f.Text("passive_attr") == "MAGICAL_CRIT" &&
                    f.Text("plus_attr") == "MAGICAL_CRIT" && f.Number("plus_mul") == 1 &&
                    f.Number("buff_id") == 0 && slot.Fields.Text("growths[1].field") == "base_value" &&
                    slot.Fields.Text("growths[2].field").Length == 0;
            if (rulesVersion >= 13 && AccuracySkills.Contains(skill.Id))
                return f.Number("active_type") == 2 && f.Text("passive_attr") == f.Text("plus_attr") &&
                    f.Number("buff_id") == 0 && slot.Fields.Text("growths[2].field").Length == 0 &&
                    slot.Fields.Text("growths[1].field") == (skill.Id == 5834 ? "DODGE" : "base_value");
            return PersonalStatSkills.Contains(skill.Id) && f.Number("active_type") == 2 &&
                f.Number("plus_mul") == 0 && f.Text("passive_attr") == f.Text("plus_attr") &&
                f.Number("buff_id") == 0 && slot.Fields.Text("growths[1].field") == "base_value" &&
                slot.Fields.Text("growths[2].field").Length == 0;
        }

        internal void Apply(BattleAbility ability)
        {
            string attribute = ability.Skill.Fields.Text("passive_attr");
            float bonus = ability.Number("base_value");
            if (ability.SkillId == 5834) bonus += ability.Number("DODGE");
            if (ability.SkillId == 5824) bonus += ability.Number("PHYSICAL_DAMAGE");
            totals[attribute] = Get(attribute) + bonus;
        }

        internal float Get(string key) => !string.IsNullOrEmpty(key) && totals.TryGetValue(key, out float value) ? value : 0;
    }
}
