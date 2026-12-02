namespace BattleArena.Combat
{
    internal sealed class NosferatuPart
    {

        readonly BattleSession core;
        internal NosferatuPart(BattleSession core) => this.core = core;
        internal bool UsesNosferatuBats => core.arena == null || core.arena.RulesVersion >= 15;

        internal void ReleaseNosferatuBats(Impact impact)
        {
            var caster = impact.actor;
            if (!caster.TryGetAbility(BattleSession.NosferatuBats, out var skill)) return;
            var source = new BatStrikeSource(caster, skill);
            var opponents = source.EnemySide ? core.left : core.right;
            // atk2 publishes one release marker. Each bat rolls independently there;
            // the selector checks live HP and range on every draw, including after a kill.
            int count = (int)skill.Number("script_args[1]");
            for (int i = 0; i < count; i++)
            {
                var target = core.TargetingPart.SelectRecipient(caster, opponents, BattleSession.NosferatuBats, TargetMode.Random,
                    skill.Number("min_range"), skill.Number("max_range"), true);
                if (target == null) break;
                core.Emit(BattleEventKind.BatContact, caster, target, i + 1, BattleSession.NosferatuBats);
                core.ApplyImpact(impact, target, false, triggeredPower:source.Power, bats:source);
            }
        }
    }

    internal readonly struct BatStrikeSource
        {
            public readonly bool EnemySide;
            public readonly float Power, Hit, Critical, Penetration;

            public BatStrikeSource(BattleFighter caster, BattleAbility skill)
            {
                EnemySide = caster.CombatEnemySide;
                Power = skill.Number("base_value") + skill.Number("plus_mul") * caster.GetAttribute("PHYSICAL_DAMAGE");
                Hit = caster.GetAttribute("HIT");
                Critical = caster.GetAttribute("PHYSICAL_CRIT");
                Penetration = caster.GetAttribute("PHYSICAL_ARMOR_PENETRATION");
            }
        }
}
