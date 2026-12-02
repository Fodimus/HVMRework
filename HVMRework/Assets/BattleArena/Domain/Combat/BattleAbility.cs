using System;
using System.Collections.Generic;

namespace BattleArena.Combat
{
    public sealed class BattleAbility
    {
        private readonly Dictionary<string, float> gains = new Dictionary<string, float>(StringComparer.Ordinal);
        public FighterSkill Skill { get; }
        public int SkillId => Skill.Id;
        public int Level { get; }
        public int Priority { get; }
        public float CooldownRemaining { get; internal set; }
        internal int Slot { get; }
        internal bool HasPeriodicEffect { get; }
        internal PeriodicEffectRule PeriodicEffect { get; }

        internal BattleAbility(FighterSkill skill, SkillAssignment assignment, int slot, int level, int unitId = 0, int rulesVersion = 0)
        {
            Skill = skill;
            Slot = slot;
            Level = level;
            if (rulesVersion >= 9 && PeriodicEffectCatalog.TryGet(unitId, skill.Id, out var effect))
            {
                HasPeriodicEffect = true;
                PeriodicEffect = effect;
            }
            var fields = assignment.Fields;
            Priority = (int)fields.Number("priority");
            foreach (var field in fields.Texts)
            {
                if (!field.key.StartsWith("growths[", StringComparison.Ordinal) ||
                    !field.key.EndsWith("].field", StringComparison.Ordinal)) continue;
                string key = field.value;
                if (key.StartsWith("script_arg", StringComparison.Ordinal) &&
                    int.TryParse(key.Substring("script_arg".Length), out int arg)) key = "script_args[" + arg + "]";
                string prefix = field.key.Substring(0, field.key.Length - "field".Length);
                gains.TryGetValue(key, out var previous);
                gains[key] = previous + fields.Number(prefix + "value") * (level - 1);
            }
        }

        public float Number(string field)
        {
            gains.TryGetValue(field, out var bonus);
            return Skill.Fields.Number(field) + bonus;
        }

        internal static bool SupportsAutomatic(FighterSkill skill, int rulesVersion = BattleSession.CurrentRulesVersion)
        {
            var f = skill.Fields;
            if (f.Number("active_type") != 1 || f.Flag("manual") || f.Text("actions[1]").Length == 0) return false;
            if (skill.Id == 5804 && rulesVersion >= 25) return false; // Triggered by an opposing hero's death.
            if (global::BattleArena.Combat.StunningStrikesPart.IsInterruptStrike(skill.Id)) return rulesVersion >= 27;
            if (global::BattleArena.Combat.PiercingPart.IsPiercingSpell(skill.Id) || global::BattleArena.Combat.StunningStrikesPart.IsStunningStrike(skill.Id)) return rulesVersion >= 24;
            if (global::BattleArena.Combat.SingleLinkSpellsPart.IsSingleLinkSpell(skill.Id)) return rulesVersion >= 22 && f.Number("chain_jumps") == 1;
            if (global::BattleArena.Combat.KnockbackPart.IsKnockbackStrike(skill.Id)) return rulesVersion >= 6;
            // Skills with a verified target or effect which the general filter cannot express.
            switch (skill.Id)
            {
                case 5502: case 5823: return rulesVersion >= 14;
                case 102: case 5472: return rulesVersion >= 4;
                // These four published role selectors have a random fallback and direct
                // target-centered or single-target impacts. Other role skills have extra effects.
                case 5833: case 6403: case 6602: case 6733: return rulesVersion >= 3;
                case BattleSession.RavenFlock: case BattleSession.RavenDarkFlame: return rulesVersion >= 2;
                case 12: case 13: case 22: case 23: case 82: case 163: case 392:
                case 452: case 453: case 455: case 5012: case 5133: case 5163: case 5182: return true;
            }
            // Only the directly represented damage/healing component is available for other units.
            // Skills with custom buffs, chains, channelled effects or specialized targeting are excluded.
            int effect = (int)f.Number("damage_type"), target = (int)f.Number("target_type");
            string area = f.Text("aoe_form");
            return effect >= 1 && effect <= 3 && !f.Flag("affect_mp") && f.Number("buff_id") == 0 && f.Number("chain_jumps") == 0 &&
                f.Number("knock_up") == 0 && f.Number("knock_back") == 0 && !f.Flag("tile_piercing") &&
                (area == "" || area == "circle" || area == "halfcircle") &&
                (target == 1 || target == 2 || target == 3 || target == 4 || target == 6) &&
                ((effect == 3 && f.Number("affected_camp") == 1) || (effect != 3 && f.Number("affected_camp") == -1)) &&
                (f.Number("base_value") > 0 || f.Number("plus_mul") > 0);
        }
    }
}
