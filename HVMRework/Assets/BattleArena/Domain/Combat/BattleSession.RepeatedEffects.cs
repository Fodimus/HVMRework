
namespace BattleArena.Combat
{
    internal sealed class RepeatedEffectsPart
    {

        readonly BattleSession core;
        internal RepeatedEffectsPart(BattleSession core) => this.core = core;

        // One self-heal per connected swing, including a swing that hits several enemies.
        internal void ApplyIroncladStrike(Impact impact)
        {
            var caster = impact.actor;
            float radius = impact.skill.Fields.Number("aoe_radius");
            bool hitOpponent = false;
            foreach (var target in core.Opponents(caster))
            {
                if (!target.IsAlive || target.CombatEnemySide == caster.CombatEnemySide ||
                    BattleSession.Distance(caster, target) > radius + 0.01f) continue;
                core.ApplyImpact(impact, target, false);
                hitOpponent = true;
            }
            if (hitOpponent && caster.IsAlive && caster.TryGetAbility(BattleSession.IroncladClaws, out var ability))
                core.RestoreHealth(caster, caster, DomainMath.Round(ability.Number("script_args[1]")), BattleSession.IroncladClaws);
        }
    }
}
