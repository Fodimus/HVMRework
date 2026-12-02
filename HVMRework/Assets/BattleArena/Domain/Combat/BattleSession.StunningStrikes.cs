namespace BattleArena.Combat
{
    internal sealed class StunningStrikesPart
    {

        readonly BattleSession core;
        internal StunningStrikesPart(BattleSession core) => this.core = core;
        internal static bool IsStunningStrike(int skillId) => skillId==502 || skillId==563;

        internal static bool IsInterruptStrike(int skillId)
        {
            switch (skillId)
            {
                case 5062: case 5382: case 5432: case 5762: case 5913: case 6063:
                    return true;
                default:
                    return false;
            }
        }

        // Contact, damage, targeting and wave cleanup follow the existing shared pipeline.
        // The rank-four Champion slot only grows damage; its level probe stays at one.
        internal bool ApplyStunningStrike(Impact impact, BattleFighter target, BattleAbility ability, bool immune)
        {
            int skillId = impact.skill.Id;
            bool stunning = IsStunningStrike(skillId) && (core.arena == null || core.arena.RulesVersion >= 24);
            bool interrupt = IsInterruptStrike(skillId) && (core.arena == null || core.arena.RulesVersion >= 27);
            if (!stunning && !interrupt) return false;
            if (immune) return true;
            core.ApplyControl(impact,target,ability);
            if (impact.skill.Id==563) core.KnockbackPart.BeginDisplacement(impact,target);
            return true;
        }
    }
}
