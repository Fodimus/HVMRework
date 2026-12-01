namespace BattleArena.Combat
{
    public sealed partial class BattleSession
    {
        private const int NosferatuBats = 7002;
        internal bool UsesNosferatuBats => arena == null || arena.RulesVersion >= 15;

        private readonly struct BatStrikeSource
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

        private void ReleaseNosferatuBats(Impact impact)
        {
            var caster = impact.actor;
            if (!caster.TryGetAbility(NosferatuBats, out var skill)) return;
            var source = new BatStrikeSource(caster, skill);
            var opponents = source.EnemySide ? left : right;
            // atk2 publishes one release marker. Each bat rolls independently there;
            // the selector checks live HP and range on every draw, including after a kill.
            int count = (int)skill.Number("script_args[1]");
            for (int i = 0; i < count; i++)
            {
                var target = SelectRecipient(caster, opponents, NosferatuBats, TargetMode.Random,
                    skill.Number("min_range"), skill.Number("max_range"), true);
                if (target == null) break;
                Emit(BattleEventKind.BatContact, caster, target, i + 1, NosferatuBats);
                ApplyImpact(impact, target, false, triggeredPower:source.Power, bats:source);
            }
        }
    }
}
