using System;
using System.Collections.Generic;

namespace BattleArena.Combat
{
    public sealed partial class BattleSession
    {
        bool UseRecovery => arena == null || arena.RulesVersion >= 15;

        // Persistent campaign heroes keep their actual HP and energy when the next enemy group enters.
        // No transition occurs on entry, on the last victory or in a single-round arena encounter.
        void RecoverBetweenWaves()
        {
            if (!UseRecovery || arena != null || WaveNumber == 0 || WaveNumber >= WaveCount) return;
            foreach (var hero in heroes)
            {
                if (!hero.IsAlive || hero.IsSummon) continue;
                float health = hero.GetAttribute("HP_RECOVERY");
                float energy = hero.GetAttribute("ENERGY_RECOVERY");
                float bond = hero.BondAttribute == "HP_RECOVERY" ? hero.BondAmount : 0;
                if (health > bond && hero.Health < hero.MaxHealth)
                    RestoreHealth(hero,hero,health-bond,0,isWaveRecovery:true);
                if (bond > 0 && hero.Health < hero.MaxHealth)
                    RestoreHealth(hero,hero,bond,51065,isWaveRecovery:true);
                if (energy > 0 && hero.Energy < hero.MaxEnergy)
                    ChangeEnergy(hero, hero, energy, 0, isWaveRecovery:true);
            }
        }

        void AdvanceRecovery()
        {
            if (!UseRecovery || stepNumber % ArenaTicksPerSecond != 0) return;
            bool poison = stage != null && stage.Waves[WaveNumber-1].TrialHealthSupply < 0;
            AdvanceRecoveryFor(heroes,poison);
            AdvanceRecoveryFor(enemies,false);
        }

        void AdvanceRecoveryFor(List<BattleFighter> participants, bool poison)
        {
            foreach (var recipient in participants)
            {
                if (!recipient.IsAlive) continue;
                // The poison island resolves health supply and poison in one net pulse on its own wave clock.
                if (!poison || recipient.IsSummon) ResolveHealthSupply(recipient,0);
                if (recipient.Energy >= recipient.MaxEnergy) continue;
                float personalEnergy = recipient.IntrinsicRecovery("ENERGY_SUPPLY");
                float bond = recipient.BondAttribute == "ENERGY_SUPPLY" ? recipient.BondAmount : 0;
                if (personalEnergy > bond)
                    ChangeEnergy(recipient,recipient,personalEnergy-bond,0,isRecovery:true);
                if (bond > 0 && recipient.Energy < recipient.MaxEnergy)
                    ChangeEnergy(recipient,recipient,bond,51015,isRecovery:true);
                ApplyEnergyAuras(heroes,recipient);
                ApplyEnergyAuras(enemies,recipient);
                if (recipient.Energy >= recipient.MaxEnergy || !recipient.TryGetAbility(5554,out var renewal)) continue;
                int period = (int)(renewal.Number("script_args[1]") * ArenaTicksPerSecond);
                if (period > 0 && stepNumber % period == 0)
                    ChangeEnergy(recipient,recipient,renewal.Number("base_value"),5554,isRecovery:true);
            }
        }

        void ApplyEnergyAuras(List<BattleFighter> sources,BattleFighter recipient)
        {
            foreach (var source in sources)
            {
                if (recipient.Energy >= recipient.MaxEnergy) return;
                if (source.IsAlive && source.CombatEnemySide == recipient.CombatEnemySide && source.EmittedAuraSkillId == 124)
                    ChangeEnergy(source,recipient,source.EmittedAuraValue,124,isRecovery:true);
            }
        }

        // A negative result is the unoffset health loss for the island. Restore any excess with the actual source.
        float ResolveHealthSupply(BattleFighter recipient, float modifier)
        {
            float innate = recipient.IntrinsicRecovery("HEALTH_SUPPLY") + modifier;
            float outstandingLoss = Math.Max(0,-innate);
            if (innate > 0 && recipient.Health < recipient.MaxHealth)
                RestoreHealth(recipient,recipient,innate,0,isRecovery:true);
            ApplyHealthAuras(heroes,recipient,ref outstandingLoss);
            ApplyHealthAuras(enemies,recipient,ref outstandingLoss);
            return -outstandingLoss;
        }

        void ApplyHealthAuras(List<BattleFighter> sources,BattleFighter recipient,ref float outstandingLoss)
        {
            foreach (var source in sources)
            {
                if (!source.IsAlive || source.CombatEnemySide != recipient.CombatEnemySide || source.EmittedAuraSkillId != 5365) continue;
                float amount = source.EmittedAuraValue;
                float used = Math.Min(outstandingLoss,amount);
                outstandingLoss -= used;
                if (amount>used && recipient.Health<recipient.MaxHealth)
                    RestoreHealth(source,recipient,amount-used,5365,isRecovery:true);
            }
        }
    }

    public sealed partial class BattleFighter
    {
        internal float IntrinsicRecovery(string attribute) => BaseStat(attribute);
    }
}
