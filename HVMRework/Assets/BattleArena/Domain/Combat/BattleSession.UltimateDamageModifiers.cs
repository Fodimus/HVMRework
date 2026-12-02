namespace BattleArena.Combat
{
    // Values describe one landed parent contact. The two AfterDefense fields include the
    // parent's critical and wave multipliers, before the common rounding, shield and HP cap.
    public sealed class UltimateDamageBreakdown
    {
        public int ModifierSkillId { get; }
        public bool BypassEligible { get; }
        public float ParentPower { get; }
        public float OrdinaryBonus { get; }
        public float BypassBonus { get; }
        public float EffectiveDefense { get; }
        public float OrdinaryAfterDefense { get; }
        public float BypassAfterDefense { get; }

        internal UltimateDamageBreakdown(int skill, bool eligible, float parent, float ordinary, float bypass,
            float defense, float defendedAmount, float bypassAmount)
        {
            ModifierSkillId = skill;
            BypassEligible = eligible;
            ParentPower = parent;
            OrdinaryBonus = ordinary;
            BypassBonus = bypass;
            EffectiveDefense = defense;
            OrdinaryAfterDefense = defendedAmount;
            BypassAfterDefense = bypassAmount;
        }
    }

    internal sealed class UltimateDamageModifiersPart
    {

        readonly BattleSession core;
        internal UltimateDamageModifiersPart(BattleSession core) => this.core = core;
        public static bool IsUltimateDamageModifier(int skillId) => skillId == 6165 || skillId == 6495 ||
            skillId == 6535 || skillId == 6865 || skillId == 6925 || skillId == 6975 ||
            skillId == 6995 || skillId == 7195 || skillId == 7205;

        public static bool TryGetUltimateDamageModifier(int unitId, int parentSkillId, out int modifierId)
        {
            modifierId = unitId * 10 == parentSkillId && IsUltimateDamageModifier(parentSkillId + 5) ? parentSkillId + 5 : 0;
            return modifierId != 0;
        }

        public static bool UltimateAttributeBypassesDefense(int modifierSkillId) =>
            modifierSkillId == 6165 || modifierSkillId == 6535 || modifierSkillId == 6865 ||
            modifierSkillId == 6925 || modifierSkillId == 6975 || modifierSkillId == 6995;

        // Both growths are already included in baseValue and scriptArg1 at the learned level.
        // These values are the potential bonuses, before testing this particular victim.
        public static void UltimateDamageChannels(int modifierSkillId, float baseValue, float plusMultiplier,
            float bonusAttribute, float scriptArg1, out float ordinary, out float bypass)
        {
            ordinary = bypass = 0;
            if (!IsUltimateDamageModifier(modifierSkillId)) return;
            float skillPower = baseValue + plusMultiplier * bonusAttribute;
            if (UltimateAttributeBypassesDefense(modifierSkillId))
            {
                bypass = skillPower;
                // 6165 only names the armor-ignoring damage. Its script argument is not a second hit.
                if (modifierSkillId != 6165) ordinary = scriptArg1;
            }
            else
            {
                ordinary = skillPower;
                bypass = scriptArg1;
            }
        }

        internal BattleAbility UltimateModifierForContact(BattleFighter actor, BattleFighter target, FighterSkill parent,
            bool immune, bool execute, bool secondary)
        {
            if ((core.arena != null && core.arena.RulesVersion < 26) || immune || execute || secondary || !target.IsAlive ||
                actor.CombatEnemySide == target.CombatEnemySide || !parent.Fields.Flag("manual") ||
                !TryGetUltimateDamageModifier(actor.UnitId, parent.Id, out int modifierId) ||
                actor.Rank < 12 || actor.Level < 61 || !actor.TryGetAbility(modifierId, out var learned) ||
                learned.Level < 61 || learned.Level > actor.Level) return null;
            return learned;
        }

        internal 
        static bool EligibleForUltimateBypass(BattleAbility modifier, BattleFighter target)
        {
            if (modifier.SkillId == 6925)
                return target.Health < target.MaxHealth * (modifier.Number("script_args[2]") / 100f);
            return modifier.SkillId != 6995 || target.Definition.UnitFields.Number("role") == 5; // unit_role.doctor
        }
    }
}
