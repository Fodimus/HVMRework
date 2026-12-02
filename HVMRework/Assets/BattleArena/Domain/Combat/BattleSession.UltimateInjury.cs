namespace BattleArena.Combat
{
    internal sealed class UltimateInjuryPart
    {

        readonly BattleSession core;
        internal UltimateInjuryPart(BattleSession core) => this.core = core;
        // The fifth-slot descriptions identify their own unit's manual skill by name.
        // The learned slot supplies the numbers; this mapping is only the contact trigger.
        public static bool TryGetUltimateInjury(int unitId, int parentSkillId, out int modifierId)
        {
            modifierId = parentSkillId switch
            {
                90 when unitId == 9 => 95,
                5430 when unitId == 543 => 5435,
                6090 when unitId == 609 => 6095,
                6110 when unitId == 611 => 6115,
                6420 when unitId == 642 => 6425,
                6600 when unitId == 660 => 6605,
                6660 when unitId == 666 => 6665,
                6730 when unitId == 673 => 6735,
                6890 when unitId == 689 => 6895,
                7210 when unitId == 721 => 7215,
                _ => 0
            };
            return modifierId != 0;
        }

        internal BattleAbility InjuryForContact(BattleFighter actor, BattleFighter target, FighterSkill parent,
            bool immune, bool execute, bool secondary)
        {
            if ((core.arena != null && core.arena.RulesVersion < 25) || immune || execute || secondary ||
                !target.IsAlive || actor.CombatEnemySide == target.CombatEnemySide || !parent.Fields.Flag("manual") ||
                actor.Rank < 12 || actor.Level < 61 ||
                !TryGetUltimateInjury(actor.UnitId, parent.Id, out int id) ||
                !actor.TryGetAbility(id, out var learned) || learned.Level < 61 || learned.Level > actor.Level)
                return null;
            return learned;
        }

        internal static bool AddsInjuryContactDamage(int skillId) => skillId != 95 && skillId != 5435;

        internal static float InjuryLossPerTick(BattleAbility learned, PeriodicBuffDefinition buff) =>
            -(buff.BaseHealthSupply + learned.Number("HEALTH_SUPPLY"));

        internal 
        static float InjuryContactBonus(BattleFighter actor, BattleAbility learned)
        {
            // Both descriptions add periodic loss only. In particular the raw coefficient
            // on skill 95 does not create a second direct hit or amplify its parent's hit.
            if (!AddsInjuryContactDamage(learned.SkillId)) return 0;
            return learned.Number("base_value") + learned.Number("plus_mul") *
                actor.GetAttribute(learned.Skill.Fields.Text("plus_attr"));
        }

        internal void ApplyUltimateInjury(BattleFighter actor, BattleFighter target, BattleAbility learned, int parentDamageType)
        {
            if (!PeriodicEffectCatalog.TryGetAssignmentBuff(actor.UnitId, learned.SkillId, out var buff)) return;
            // Skill slot growth is signed, while the stored HealthSupply on the buff is its level-one base.
            // Immunity and physical shields on subsequent ticks use the parent's physical/magical school.
            float loss = InjuryLossPerTick(learned,buff);
            core.PeriodicPart.SchedulePeriodicEffect(actor, target, learned.SkillId, buff.BuffId, parentDamageType, loss, buff.DurationSeconds);
        }
    }
}
