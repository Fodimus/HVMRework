using UnityEngine;

namespace BattleArena.Combat
{
    public sealed partial class BattleSession
    {
        private const int IroncladClaws = 6460;

        // One self-heal per connected swing, including a swing that hits several enemies.
        private void ApplyIroncladStrike(Impact impact)
        {
            var caster = impact.actor;
            float radius = impact.skill.Fields.Number("aoe_radius");
            bool hitOpponent = false;
            foreach (var target in Opponents(caster))
            {
                if (!target.IsAlive || target.CombatEnemySide == caster.CombatEnemySide ||
                    Distance(caster, target) > radius + 0.01f) continue;
                ApplyImpact(impact, target, false);
                hitOpponent = true;
            }
            if (hitOpponent && caster.IsAlive && caster.TryGetAbility(IroncladClaws, out var ability))
                RestoreHealth(caster, caster, Mathf.Round(ability.Number("script_args[1]")), IroncladClaws);
        }
    }
}
