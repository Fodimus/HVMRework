namespace BattleArena.Combat
{
    public sealed partial class BattleSession
    {
        public const int EnchantressVolley = 6970;
        bool UsesEnchantressVolley => arena == null || arena.RulesVersion >= 26;

        static bool InFrontOfEnchantress(BattleFighter owner, BattleFighter target) =>
            target != null && target.IsAlive && target.CombatEnemySide != owner.CombatEnemySide &&
            (owner.CombatEnemySide ? target.PositionX <= owner.PositionX : target.PositionX >= owner.PositionX);

        void ResolveEnchantressVolleyShot(Impact impact)
        {
            var owner = impact.actor;
            var fields = impact.skill.Fields;
            float distance = fields.Number("max_range");
            var target = impact.target;
            // The first shot uses the already committed random target if it is still eligible.
            // Every subsequent mark selects one live enemy. The authored series permits repeats.
            if (impact.index != 0 || !InFrontOfEnchantress(owner, target) || Distance(owner, target) > distance + .01f)
                target = SelectRecipient(owner, Opponents(owner), EnchantressVolley, TargetMode.Random,
                    fields.Number("min_range"), distance, true);
            if (target != null) ApplyImpact(impact, target, false);
        }
    }
}
