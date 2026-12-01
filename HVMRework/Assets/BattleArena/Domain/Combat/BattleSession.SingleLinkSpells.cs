namespace BattleArena.Combat
{
    public sealed partial class BattleSession
    {
        internal bool UsesSingleLinkSpells => arena == null || arena.RulesVersion >= 22;

        // These rows have one link per authored impact. Other chain_jumps=1 rows can
        // require extra summons, scaling, distinct recipients, or persistent effects.
        public static bool IsSingleLinkSpell(int skillId) => skillId switch
        {
            52 or 212 or 333 or 5373 or 6193 or 6913 or 50333 or 1000012 or 1000052 => true,
            _ => false
        };

        private void ResolveSingleLinkSpell(Impact impact)
        {
            var actor = impact.actor;
            if (!actor.IsAlive) return;
            var skill = impact.skill;
            bool heal = skill.Fields.Number("damage_type") == 3;
            var target = impact.target;
            // Amelia aims at a random ally. The cast chooses the first addressee and
            // each subsequent marked pulse makes a new choice from the living allies.
            if (skill.Id == 6913 && (impact.index > 0 || target == null || !target.IsAlive))
                target = SkillTarget(actor, skill, Opponents(actor), true);
            if (target == null || !target.IsAlive || (actor.CombatEnemySide == target.CombatEnemySide) != heal) return;
            if (!string.IsNullOrEmpty(skill.Fields.Text("chain_effect")))
                Emit(BattleEventKind.SingleLinkContact, actor, target, skillId: skill.Id);

            // The Last Defender's single link ends on the nearest enemy. Its 150-unit
            // circle is a separate area at that recipient, not another jump.
            if (skill.Id == 6193)
                ResolveImpactArea(impact, target, Opponents(actor), actor.CombatEnemySide, false, false);
            else
                ApplyImpact(impact, target, heal);
        }
    }
}
