using System;

namespace BattleArena.Combat
{
    public sealed partial class BattleSession
    {
        internal const int RavenUltimate = 40, RavenFlock = 42, RavenDarkFlame = 43, RavenWounds = 45;
        uint ravenWoundsState;

        public static float RavenWoundsPower(BattleFighter actor)
        {
            var wounds=actor?.RavenEnergyWounds;
            return wounds==null ? 0 : wounds.Number("base_value") +
                wounds.Number("plus_mul")*actor.GetAttribute(wounds.Skill.Fields.Text("plus_attr"));
        }

        void SeedRavenWounds(uint seed)
        {
            ravenWoundsState=seed ^ 0x6a09e667u;
            if (ravenWoundsState==0) ravenWoundsState=1;
        }

        void TryBurnRavenEnergy(BattleFighter actor,BattleFighter target,BattleAbility wounds)
        {
            // One independent draw for each surviving target hit, after its normal energy gain.
            // The two script arguments are interpreted by the port as energy units and percent.
            ravenWoundsState ^= ravenWoundsState << 13;
            ravenWoundsState ^= ravenWoundsState >> 17;
            ravenWoundsState ^= ravenWoundsState << 5;
            double draw=(ravenWoundsState>>8)*(100d/16777216d);
            if (draw<wounds.Number("script_args[2]"))
                ChangeEnergy(actor,target,-Math.Min(target.Energy,wounds.Number("script_args[1]")),RavenWounds);
        }

        // The published text describes a flock attacking one opponent. The port keeps
        // that recipient for all three contacts and counts the first contact as one.
        private void ResolveRavenFlock(Impact impact)
        {
            var target = impact.target;
            if (!target.IsAlive || target.CombatEnemySide == impact.actor.CombatEnemySide) return;
            var fields = impact.skill.Fields;
            if (impact.index == 0 && Distance(impact.actor, target) > fields.Number("max_range") + .01f) return;
            ApplyImpact(impact, target, false);
            if (!target.IsAlive || ++impact.index >= (int)fields.Number("chain_jumps")) return;
            impact.due = stepNumber + Math.Max(1L, (long)Math.Ceiling(fields.Number("chain_gap") / Step - 1e-5));
            impacts.Add(impact);
        }
    }
}
