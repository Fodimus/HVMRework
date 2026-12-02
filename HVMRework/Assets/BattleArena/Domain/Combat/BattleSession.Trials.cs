using System;

namespace BattleArena.Combat
{
    internal sealed class TrialsPart
    {

        readonly BattleSession core;
        internal TrialsPart(BattleSession core) => this.core = core;

        // A marker belongs to the wave, only on the PvE map that supplies it.
        internal bool IsTrialImmune(BattleFighter target, int damageType) =>
            target.IsEnemy && damageType > 0 && core.stage.Waves[core.WaveNumber-1].TrialImmuneDamageType == damageType;

        public string TrialWaveCaption
        {
            get
            {
                if (core.stage == null || core.WaveNumber == 0) return null;
                var w = core.stage.Waves[core.WaveNumber-1];
                if (w.TrialImmuneDamageType == 1) return $"Волна {core.WaveNumber}/{core.WaveCount} · Физический иммунитет";
                if (w.TrialImmuneDamageType == 2) return $"Волна {core.WaveNumber}/{core.WaveCount} · Магический иммунитет";
                return w.TrialHealthSupply < 0 ? $"Волна {core.WaveNumber}/{core.WaveCount} · Яд {w.TrialHealthSupply} HP/с" : null;
            }
        }

        internal void AdvanceTrialSupply()
        {
            int modifier = core.stage.Waves[core.WaveNumber-1].TrialHealthSupply;
            if (modifier >= 0) return;
            if (core.trialSupplyWave != core.WaveNumber)
            {
                core.trialSupplyWave = core.WaveNumber;
                core.trialSupplyNextTick = core.stepNumber + BattleSession.ArenaTicksPerSecond - 1;
            }
            if (core.stepNumber < core.trialSupplyNextTick) return;
            core.trialSupplyNextTick += BattleSession.ArenaTicksPerSecond;
            foreach (var hero in core.heroes)
            {
                if (!hero.IsAlive || hero.IsSummon) continue;
                float net = core.RecoveryPart.ResolveHealthSupply(hero, modifier);
                if (net >= 0) continue;
                float loss = Math.Min(hero.Health,-net);
                if (loss >= hero.Health) hero.DeathEffect?.CaptureFinalPower(hero);
                hero.Health -= loss;
                core.Emit(BattleEventKind.Damage,null,hero,loss);
                if (!hero.IsAlive)
                {
                    hero.Displacement = null;
                    core.Emit(BattleEventKind.Death,null,hero);
                }
            }
        }
    }
}
