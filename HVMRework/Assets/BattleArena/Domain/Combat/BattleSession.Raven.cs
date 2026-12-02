using System;

namespace BattleArena.Combat
{
    internal sealed class RavenPartComponent
    {

        readonly BattleSession core;
        internal RavenPartComponent(BattleSession core) => this.core = core;

        public static float RavenWoundsPower(BattleFighter actor)
        {
            var wounds=actor?.RavenEnergyWounds;
            return wounds==null ? 0 : wounds.Number("base_value") +
                wounds.Number("plus_mul")*actor.GetAttribute(wounds.Skill.Fields.Text("plus_attr"));
        }

        internal void SeedRavenWounds(uint seed)
        {
            core.ravenWoundsState=seed ^ 0x6a09e667u;
            if (core.ravenWoundsState==0) core.ravenWoundsState=1;
        }

        internal void TryBurnRavenEnergy(BattleFighter actor,BattleFighter target,BattleAbility wounds)
        {
            // One independent draw for each surviving target hit, after its normal energy gain.
            // The two script arguments are interpreted by the port as energy units and percent.
            core.ravenWoundsState ^= core.ravenWoundsState << 13;
            core.ravenWoundsState ^= core.ravenWoundsState >> 17;
            core.ravenWoundsState ^= core.ravenWoundsState << 5;
            double draw=(core.ravenWoundsState>>8)*(100d/16777216d);
            if (draw<wounds.Number("script_args[2]"))
                core.ChangeEnergy(actor,target,-Math.Min(target.Energy,wounds.Number("script_args[1]")),BattleSession.RavenWounds);
        }

        // The published text describes a flock attacking one opponent. The port keeps
        // that recipient for all three contacts and counts the first contact as one.
        internal void ResolveRavenFlock(Impact impact)
        {
            var target = impact.target;
            if (!target.IsAlive || target.CombatEnemySide == impact.actor.CombatEnemySide) return;
            var fields = impact.skill.Fields;
            if (impact.index == 0 && BattleSession.Distance(impact.actor, target) > fields.Number("max_range") + .01f) return;
            core.ApplyImpact(impact, target, false);
            if (!target.IsAlive || ++impact.index >= (int)fields.Number("chain_jumps")) return;
            impact.due = core.stepNumber + Math.Max(1L, (long)Math.Ceiling(fields.Number("chain_gap") / BattleSession.Step - 1e-5));
            core.impacts.Add(impact);
        }
    }
}
