using System;
using System.Collections.Generic;
using System.IO;

namespace BattleArena.Combat
{
    internal sealed class PeriodicPart
    {

        readonly BattleSession core;
        internal PeriodicPart(BattleSession core) => this.core = core;

        internal 
        static bool IsPeriodicProjectile(Impact impact) =>
            impact.skill.Fields.Number("track_type") == 1 && impact.skill.Fields.Number("tile_speed_xy") > 0 &&
            impact.target != impact.actor && impact.actor.TryGetAbility(impact.skill.Id, out var ability) && ability.HasPeriodicEffect;

        internal void ApplyPeriodicEffect(BattleFighter source, BattleFighter target, BattleAbility ability)
        {
            var rule = ability.PeriodicEffect;
            SchedulePeriodicEffect(source, target, ability.SkillId, rule.BuffId, rule.PeriodicDamageType,
                rule.HealthLossPerTick(ability.Level), rule.DurationSeconds);
        }

        internal void SchedulePeriodicEffect(BattleFighter source, BattleFighter target, int skillId, int buffId,
            int damageType, float amount, float durationSeconds)
        {
            if (!target.IsAlive || amount <= 0) return;
            long end = core.stepNumber + (long)Math.Round(durationSeconds * BattleSession.ArenaTicksPerSecond);
            foreach (var effect in core.periodicEffects)
            {
                if (effect.Source != source || effect.Target != target || effect.BuffId != buffId) continue;
                // Refresh the duration and strength; repeated hits cannot postpone the next scheduled loss.
                effect.Expires = end;
                effect.Amount = amount;
                effect.SkillId = skillId;
                effect.DamageType = damageType;
                return;
            }
            core.periodicEffects.Add(new PeriodicEffect {
                Source = source, Target = target, SkillId = skillId, BuffId = buffId,
                DamageType = damageType, NextTick = core.stepNumber + BattleSession.ArenaTicksPerSecond, Expires = end, Amount = amount
            });
        }

        internal void AdvancePeriodicEffects()
        {
            // Stable application order resolves simultaneous damage and its death callbacks on both clients.
            for (int i = 0; i < core.periodicEffects.Count;)
            {
                var effect = core.periodicEffects[i];
                if (effect.Target.IsAlive && core.stepNumber == effect.NextTick && core.stepNumber <= effect.Expires)
                {
                    effect.NextTick += BattleSession.ArenaTicksPerSecond;
                    ApplyPeriodicTick(effect);
                }
                if (!effect.Target.IsAlive || core.stepNumber >= effect.Expires)
                    core.periodicEffects.RemoveAt(i);
                else
                    i++;
            }
        }

        internal void ApplyPeriodicTick(PeriodicEffect effect)
        {
            var source = effect.Source;
            var target = effect.Target;
            float amount = effect.Amount;
            if (core.stage != null && core.TrialsPart.IsTrialImmune(target, effect.DamageType))
            {
                core.Emit(BattleEventKind.Absorb, source, target, amount, effect.SkillId, isPeriodic: true);
                return;
            }
            if (effect.DamageType == 1 && target.PhysicalShield > 0)
            {
                float absorbed = Math.Min(amount, target.PhysicalShield);
                target.PhysicalShield -= absorbed;
                amount -= absorbed;
                core.Emit(BattleEventKind.Absorb, source, target, absorbed, effect.SkillId, isPeriodic: true);
            }
            float before = target.Health;
            if (amount >= before) target.DeathEffect?.CaptureFinalPower(target);
            target.Health = Math.Max(0, before - amount);
            float lost = before - target.Health;
            if (lost <= 0) return;
            target.Energy = DomainMath.Min(target.MaxEnergy, target.Energy +
                lost / target.MaxHealth * target.EnergyOnDamage * core.EnergyGainMultiplier(target));
            core.Emit(BattleEventKind.Damage, source, target, lost, effect.SkillId, isPeriodic: true);
            core.Emit(BattleEventKind.PeriodicDamage, source, target, lost, effect.SkillId, isPeriodic: true);
            if (target.IsAlive) return;
            target.Displacement = null;
            core.Emit(BattleEventKind.Death, source, target, skillId: effect.SkillId, isPeriodic: true);
        }

        internal void WritePeriodicState(BinaryWriter writer)
        {
            writer.Write("periodic-effects-v9");
            writer.Write(core.periodicEffects.Count);
            foreach (var effect in core.periodicEffects)
            {
                writer.Write(effect.Source.IsEnemy); writer.Write(effect.Source.Slot);
                writer.Write(effect.Target.IsEnemy); writer.Write(effect.Target.Slot);
                writer.Write(effect.SkillId); writer.Write(effect.BuffId); writer.Write(effect.DamageType);
                writer.Write(effect.NextTick); writer.Write(effect.Expires); writer.Write(effect.Amount);
            }
        }
    }

    internal         sealed class PeriodicEffect
        {
            public BattleFighter Source, Target;
            public int SkillId, BuffId, DamageType;
            public long NextTick, Expires;
            public float Amount;
        }
}
