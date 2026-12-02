using System;
using System.Collections.Generic;
using System.IO;

namespace BattleArena.Combat
{
    internal sealed class ScreamerPart
    {

        readonly BattleSession core;
        internal ScreamerPart(BattleSession core) => this.core = core;

        internal ScreamerVolley ReadScreamer(CompanionState pet)
        {
            var slots = pet.Actor.Definition.AssignedSkills;
            BattleAbility Read(int index, int level, int expectedId)
            {
                var slot = slots[index];
                if (slot.SkillId != expectedId)
                    throw new InvalidOperationException("Missing Screamer skill assignment " + expectedId);
                return level < slot.Fields.Number("init_level") ? null : core.CompanionPart.CompanionAbility(pet,index,level);
            }
            var volley = new ScreamerVolley {
                Bomb = Read(0, pet.Loadout.PrimaryLevel, 51041), Splash = Read(1, pet.Loadout.SupportLevel, 51042),
                Napalm = Read(2, pet.Loadout.ThirdLevel, 51043)
            };
            if (volley.Bomb == null) throw new InvalidOperationException("Screamer has no primary ability.");
            volley.BombPower = volley.Bomb.Number("base_value") + volley.Bomb.Number("plus_mul") * pet.Ingenuity;
            if (volley.Splash != null)
            {
                volley.SplashPower = volley.Splash.Number("base_value") + volley.Splash.Number("plus_mul") * pet.Spirit;
                volley.Radius = volley.Splash.Number("aoe_radius");
            }
            if (volley.Napalm != null)
            {
                volley.FireBuffId = (int)volley.Napalm.Number("buff_id");
                if (!PeriodicEffectCatalog.TryGetBuff(volley.FireBuffId, out var fire))
                    throw new InvalidOperationException("Missing Screamer napalm effect " + volley.FireBuffId);
                volley.FireLoss = -(fire.BaseHealthSupply + volley.Napalm.Number("HEALTH_SUPPLY") +
                    volley.Napalm.Number("plus_mul") * pet.Quickness);
                volley.FireSeconds = fire.DurationSeconds;
                volley.SplashRootTicks = (long)Math.Round(volley.Napalm.Number("script_args[2]") * BattleSession.ArenaTicksPerSecond);
            }
            return volley;
        }

        internal void CastScreamer(CompanionState pet, List<BattleFighter> opponents)
        {
            var volley = pet.Volley ??= ReadScreamer(pet);
            var remaining = new List<BattleFighter>(opponents.Count);
            foreach (var unit in opponents)
                if (unit.IsAlive && unit.CombatEnemySide != pet.Actor.CombatEnemySide) remaining.Add(unit);
            for (int i = 0; i < 2 && remaining.Count > 0; i++)
            {
                var target = core.TargetingPart.SelectRecipient(pet.Actor, remaining, volley.Bomb.SkillId, TargetMode.Random, 0,
                    volley.Bomb.Number("max_range"), true);
                if (target == null) break;
                remaining.Remove(target);
                var shot = new BattleProjectile(pet.Actor, target, volley.Bomb, core.stepNumber);
                volley.Shots.Add(shot);
                core.Emit(BattleEventKind.PetVolleyLaunched, pet.Actor, target, skillId: volley.Bomb.SkillId, projectile: shot);
            }
        }

        internal void AdvanceScreamer(CompanionState pet, List<BattleFighter> opponents)
        {
            var volley = pet.Volley;
            if (volley == null) return;
            for (int i = 0; i < volley.Shots.Count;)
            {
                var shot = volley.Shots[i];
                var target = shot.Target;
                bool valid = target.IsAlive && target.CombatEnemySide != shot.EnemySide;
                if (valid && !shot.Advance(core.stepNumber)) { i++; continue; }
                shot.IsFlying = false;
                volley.Shots.RemoveAt(i);
                if (!valid) continue;

                core.Emit(BattleEventKind.PetVolleyImpact, pet.Actor, target, skillId: volley.Bomb.SkillId, projectile: shot);
                core.ApplyImpact(new Impact {actor=pet.Actor, skill=volley.Bomb.Skill}, target, false,
                    projectile: shot, triggeredPower: volley.BombPower);
                bool Blocked(BattleFighter recipient) => core.stage != null && core.TrialsPart.IsTrialImmune(recipient, 2);
                if (target.IsAlive && !Blocked(target))
                    target.PetRootUntil = Math.Max(target.PetRootUntil, core.stepNumber + 2 * BattleSession.ArenaTicksPerSecond);

                if (volley.Splash == null) continue;
                float cx = shot.X, cy = shot.Y;
                foreach (var victim in opponents)
                {
                    if (!victim.IsAlive || victim.CombatEnemySide == shot.EnemySide) continue;
                    float dx = victim.PositionX - cx, dy = victim.PositionY - cy;
                    if (dx * dx + dy * dy > volley.Radius * volley.Radius) continue;
                    core.ApplyImpact(new Impact {actor=pet.Actor, skill=volley.Splash.Skill}, victim, false,
                        triggeredPower: volley.SplashPower);
                    if (volley.Napalm == null || !victim.IsAlive || Blocked(victim)) continue;
                    victim.PetRootUntil = Math.Max(victim.PetRootUntil, core.stepNumber + volley.SplashRootTicks);
                    core.PeriodicPart.SchedulePeriodicEffect(pet.Actor, victim, volley.Napalm.SkillId, volley.FireBuffId,
                        (int)volley.Napalm.Number("damage_type"), volley.FireLoss, volley.FireSeconds);
                }
            }
        }

        internal void ClearScreamerWave(CompanionState pet)
        {
            if (pet.Volley == null) return;
            foreach (var shot in pet.Volley.Shots) shot.IsFlying = false;
            pet.Volley.Shots.Clear();
        }

        internal void WriteScreamerState(BinaryWriter writer, CompanionState pet)
        {
            var shots = pet.Volley?.Shots;
            writer.Write(shots?.Count ?? 0);
            if (shots == null) return;
            foreach (var shot in shots)
            {
                writer.Write(shot.LaunchTick);
                writer.Write(shot.Target.IsEnemy); writer.Write(shot.Target.Slot); writer.Write(shot.Target.UnitId);
                writer.Write(shot.X); writer.Write(shot.Y); writer.Write(shot.Height); writer.Write(shot.Travelled);
                if (core.arena.RulesVersion>=14) writer.Write(shot.CriticalRating);
            }
        }
    }

    internal sealed class BattleSessionScreamer
        {

        readonly CompanionState core;
        internal BattleSessionScreamer(CompanionState core) => this.core = core;
        }

    internal sealed class ScreamerVolley
        {
            public readonly List<BattleProjectile> Shots = new List<BattleProjectile>(2);
            public BattleAbility Bomb, Splash, Napalm;
            public float BombPower, SplashPower, Radius, FireLoss, FireSeconds;
            public long SplashRootTicks;
            public int FireBuffId;
        }
}
