using System;
using System.Collections.Generic;

namespace BattleArena.Combat
{
    internal sealed class RecoveryPart
    {

        readonly BattleSession core;
        internal RecoveryPart(BattleSession core) => this.core = core;
        internal bool UseRecovery => core.arena == null || core.arena.RulesVersion >= 15;

        // Persistent campaign heroes keep their actual HP and energy when the next enemy group enters.
        // No transition occurs on entry, on the last victory or in a single-round arena encounter.
        internal void RecoverBetweenWaves()
        {
            if (!UseRecovery || core.arena != null || core.WaveNumber == 0 || core.WaveNumber >= core.WaveCount) return;
            foreach (var hero in core.heroes)
            {
                if (!hero.IsAlive || hero.IsSummon) continue;
                float health = hero.GetAttribute("HP_RECOVERY");
                float energy = hero.GetAttribute("ENERGY_RECOVERY");
                float bond = hero.BondAttribute == "HP_RECOVERY" ? hero.BondAmount : 0;
                if (health > bond && hero.Health < hero.MaxHealth)
                    core.RestoreHealth(hero,hero,health-bond,0,isWaveRecovery:true);
                if (bond > 0 && hero.Health < hero.MaxHealth)
                    core.RestoreHealth(hero,hero,bond,51065,isWaveRecovery:true);
                if (energy > 0 && hero.Energy < hero.MaxEnergy)
                    core.ChangeEnergy(hero, hero, energy, 0, isWaveRecovery:true);
            }
        }

        internal void AdvanceRecovery()
        {
            if (!UseRecovery || core.stepNumber % BattleSession.ArenaTicksPerSecond != 0) return;
            bool poison = core.stage != null && core.stage.Waves[core.WaveNumber-1].TrialHealthSupply < 0;
            AdvanceRecoveryFor(core.heroes,poison);
            AdvanceRecoveryFor(core.enemies,false);
        }

        internal void AdvanceRecoveryFor(List<BattleFighter> participants, bool poison)
        {
            foreach (var recipient in participants)
            {
                if (!recipient.IsAlive) continue;
                // The poison island resolves health supply and poison in one net pulse on its own wave clock.
                if (!poison || recipient.IsSummon) ResolveHealthSupply(recipient,0);
                if (recipient.Energy >= recipient.MaxEnergy) continue;
                float personalEnergy = recipient.BattleSessionRecovery.IntrinsicRecovery("ENERGY_SUPPLY");
                float bond = recipient.BondAttribute == "ENERGY_SUPPLY" ? recipient.BondAmount : 0;
                if (personalEnergy > bond)
                    core.ChangeEnergy(recipient,recipient,personalEnergy-bond,0,isRecovery:true);
                if (bond > 0 && recipient.Energy < recipient.MaxEnergy)
                    core.ChangeEnergy(recipient,recipient,bond,51015,isRecovery:true);
                ApplyEnergyAuras(core.heroes,recipient);
                ApplyEnergyAuras(core.enemies,recipient);
                if (recipient.Energy >= recipient.MaxEnergy || !recipient.TryGetAbility(5554,out var renewal)) continue;
                int period = (int)(renewal.Number("script_args[1]") * BattleSession.ArenaTicksPerSecond);
                if (period > 0 && core.stepNumber % period == 0)
                    core.ChangeEnergy(recipient,recipient,renewal.Number("base_value"),5554,isRecovery:true);
            }
        }

        internal void ApplyEnergyAuras(List<BattleFighter> sources,BattleFighter recipient)
        {
            foreach (var source in sources)
            {
                if (recipient.Energy >= recipient.MaxEnergy) return;
                if (source.IsAlive && source.CombatEnemySide == recipient.CombatEnemySide && source.EmittedAuraSkillId == 124)
                    core.ChangeEnergy(source,recipient,source.EmittedAuraValue,124,isRecovery:true);
            }
        }

        // A negative result is the unoffset health loss for the island. Restore any excess with the actual source.
        internal float ResolveHealthSupply(BattleFighter recipient, float modifier)
        {
            float innate = recipient.BattleSessionRecovery.IntrinsicRecovery("HEALTH_SUPPLY") + modifier;
            float outstandingLoss = Math.Max(0,-innate);
            if (innate > 0 && recipient.Health < recipient.MaxHealth)
                core.RestoreHealth(recipient,recipient,innate,0,isRecovery:true);
            ApplyHealthAuras(core.heroes,recipient,ref outstandingLoss);
            ApplyHealthAuras(core.enemies,recipient,ref outstandingLoss);
            return -outstandingLoss;
        }

        internal void ApplyHealthAuras(List<BattleFighter> sources,BattleFighter recipient,ref float outstandingLoss)
        {
            foreach (var source in sources)
            {
                if (!source.IsAlive || source.CombatEnemySide != recipient.CombatEnemySide || source.EmittedAuraSkillId != 5365) continue;
                float amount = source.EmittedAuraValue;
                float used = Math.Min(outstandingLoss,amount);
                outstandingLoss -= used;
                if (amount>used && recipient.Health<recipient.MaxHealth)
                    core.RestoreHealth(source,recipient,amount-used,5365,isRecovery:true);
            }
        }
    }

    internal sealed class BattleSessionRecovery
    {

        readonly BattleFighter core;
        internal BattleSessionRecovery(BattleFighter core) => this.core = core;
        internal float IntrinsicRecovery(string attribute) => core.BaseStat(attribute);
    }
}
