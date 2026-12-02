namespace BattleArena.Combat
{
    internal sealed class FlamePart
    {

        readonly BattleSession core;
        internal FlamePart(BattleSession core) => this.core = core;

        internal void ReleaseFlameRitual(Impact impact)
        {
            if (core.arena != null && core.arena.RulesVersion < 22) return;
            var flame = impact.actor;
            if (!flame.IsAlive || flame.Level < BattleSession.FlameRitualInitialLevel ||
                !flame.TryGetAbility(BattleSession.FlameRitualSkill, out var ritual) || ritual.Level < BattleSession.FlameRitualInitialLevel) return;
            // Each attack which reaches its release marker earns the flat bonus once, before hit resolution.
            // These are Flame's own damaging ultimate, basic attack and two offensive abilities.
            if (impact.skill.Id < 30 || impact.skill.Id > 33) return;
            core.ChangeEnergy(flame, flame, ritual.Number("script_args[1]"), BattleSession.FlameRitualSkill);
        }
    }
}
