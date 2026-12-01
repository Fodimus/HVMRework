namespace BattleArena.Combat
{
    public sealed partial class BattleSession
    {
        private const int FlameRitualSkill = 34;
        private const int FlameRitualInitialLevel = 41;

        private void ReleaseFlameRitual(Impact impact)
        {
            if (arena != null && arena.RulesVersion < 22) return;
            var flame = impact.actor;
            if (!flame.IsAlive || flame.Level < FlameRitualInitialLevel ||
                !flame.TryGetAbility(FlameRitualSkill, out var ritual) || ritual.Level < FlameRitualInitialLevel) return;
            // Each attack which reaches its release marker earns the flat bonus once, before hit resolution.
            // These are Flame's own damaging ultimate, basic attack and two offensive abilities.
            if (impact.skill.Id < 30 || impact.skill.Id > 33) return;
            ChangeEnergy(flame, flame, ritual.Number("script_args[1]"), FlameRitualSkill);
        }
    }
}
