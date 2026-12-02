namespace BattleArena.Combat
{
    internal sealed class EnchantressVolleyPart
    {

        readonly BattleSession core;
        internal EnchantressVolleyPart(BattleSession core) => this.core = core;
        internal bool UsesEnchantressVolley => core.arena == null || core.arena.RulesVersion >= 26;

        internal 
        static bool InFrontOfEnchantress(BattleFighter owner, BattleFighter target) =>
            target != null && target.IsAlive && target.CombatEnemySide != owner.CombatEnemySide &&
            (owner.CombatEnemySide ? target.PositionX <= owner.PositionX : target.PositionX >= owner.PositionX);

        internal void ResolveEnchantressVolleyShot(Impact impact)
        {
            var owner = impact.actor;
            var fields = impact.skill.Fields;
            float distance = fields.Number("max_range");
            var target = impact.target;
            // The first shot uses the already committed random target if it is still eligible.
            // Every subsequent mark selects one live enemy. The authored series permits repeats.
            if (impact.index != 0 || !InFrontOfEnchantress(owner, target) || BattleSession.Distance(owner, target) > distance + .01f)
                target = core.TargetingPart.SelectRecipient(owner, core.Opponents(owner), BattleSession.EnchantressVolley, TargetMode.Random,
                    fields.Number("min_range"), distance, true);
            if (target != null) core.ApplyImpact(impact, target, false);
        }
    }
}
