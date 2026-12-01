using System;

namespace BattleArena.Combat
{
    public sealed partial class BattleSession
    {
        int trialSupplyWave;
        long trialSupplyNextTick;

        // A marker belongs to the wave, only on the PvE map that supplies it.
        bool IsTrialImmune(BattleFighter target, int damageType) =>
            target.IsEnemy && damageType > 0 && stage.Waves[WaveNumber-1].TrialImmuneDamageType == damageType;

        public string TrialWaveCaption
        {
            get
            {
                if (stage == null || WaveNumber == 0) return null;
                var w = stage.Waves[WaveNumber-1];
                if (w.TrialImmuneDamageType == 1) return $"Волна {WaveNumber}/{WaveCount} · Физический иммунитет";
                if (w.TrialImmuneDamageType == 2) return $"Волна {WaveNumber}/{WaveCount} · Магический иммунитет";
                return w.TrialHealthSupply < 0 ? $"Волна {WaveNumber}/{WaveCount} · Яд {w.TrialHealthSupply} HP/с" : null;
            }
        }

        void AdvanceTrialSupply()
        {
            int modifier = stage.Waves[WaveNumber-1].TrialHealthSupply;
            if (modifier >= 0) return;
            if (trialSupplyWave != WaveNumber)
            {
                trialSupplyWave = WaveNumber;
                trialSupplyNextTick = stepNumber + ArenaTicksPerSecond - 1;
            }
            if (stepNumber < trialSupplyNextTick) return;
            trialSupplyNextTick += ArenaTicksPerSecond;
            foreach (var hero in heroes)
            {
                if (!hero.IsAlive || hero.IsSummon) continue;
                float net = ResolveHealthSupply(hero, modifier);
                if (net >= 0) continue;
                float loss = Math.Min(hero.Health,-net);
                if (loss >= hero.Health) hero.DeathEffect?.CaptureFinalPower(hero);
                hero.Health -= loss;
                Emit(BattleEventKind.Damage,null,hero,loss);
                if (!hero.IsAlive)
                {
                    hero.Displacement = null;
                    Emit(BattleEventKind.Death,null,hero);
                }
            }
        }
    }
}
