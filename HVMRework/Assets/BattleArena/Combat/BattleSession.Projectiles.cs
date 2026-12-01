using System;
using System.Collections.Generic;
using System.IO;
using UnityEngine;

namespace BattleArena.Combat
{
    // Presentation observes this same fixed-step object throughout its flight.
    public sealed partial class BattleProjectile
    {
        public BattleFighter Actor { get; }
        public BattleFighter Target { get; }
        public int SkillId => Ability.SkillId;
        public long LaunchTick { get; }
        public int AgeTicks { get; private set; }
        public float X { get; private set; }
        public float Y { get; private set; }
        public float Height { get; private set; }
        public float Progress { get; private set; }
        public bool IsFlying { get; internal set; } = true;
        // One-based release marker for the eight v27 homing actions (two for 103).
        public int ReleaseNumber { get; private set; }
        public bool IsEarlyHoming => ReleaseNumber > 0;

        internal readonly BattleAbility Ability;
        internal readonly bool EnemySide;
        internal readonly float Power, Penetration, HitRating, CriticalRating, LifeStealRating;
        internal float Travelled { get; private set; }
        readonly float speed, verticalSpeed, gravity, initialHeight, minimumTravel;

        internal BattleProjectile(BattleFighter actor, BattleFighter target, BattleAbility ability, long tick)
        {
            Actor = actor;
            Target = target;
            Ability = ability;
            LaunchTick = tick;
            EnemySide = actor.CombatEnemySide;
            X = actor.PositionX;
            Y = actor.PositionY;
            var fields = ability.Skill.Fields;
            speed = fields.Number("tile_speed_xy");
            verticalSpeed = fields.Number("tile_speed_z");
            gravity = fields.Number("tile_gravity");
            Height = initialHeight = fields.Number("tile_height");
            minimumTravel = fields.Number("tile_min_gap");
            Power = ability.Number("base_value") + ability.Number("plus_mul") * actor.GetAttribute(fields.Text("plus_attr"));
            Penetration = actor.GetAttribute(fields.Number("damage_type") == 2 ? "IGNORE_MAGIC_RESISTANCE" : "PHYSICAL_ARMOR_PENETRATION");
            if (fields.Number("damage_type")==1) HitRating=actor.GetAttribute("HIT");
            CriticalRating = actor.GetAttribute(fields.Number("damage_type") == 2 ? "MAGICAL_CRIT" : "PHYSICAL_CRIT");
            if (fields.Number("vampirev_p")>0) LifeStealRating = actor.GetAttribute("VAMPIREV");
        }

        internal bool Advance(long tick)
        {
            AgeTicks = (int)(tick - LaunchTick);
            if (AgeTicks == 0) return false;
            float seconds = AgeTicks / (float)BattleSession.ArenaTicksPerSecond;
            float dx = Target.PositionX - X, dy = Target.PositionY - Y;
            float remaining = Mathf.Sqrt(dx * dx + dy * dy);
            float stride = speed / BattleSession.ArenaTicksPerSecond;
            bool reached = remaining <= stride + .0001f;
            if (reached) { X = Target.PositionX; Y = Target.PositionY; }
            else { X += stride * dx / remaining; Y += stride * dy / remaining; }
            Travelled += reached ? remaining : stride;
            Progress = reached ? 1 : Travelled / (Travelled + remaining - stride);
            Height = Math.Max(0, initialHeight + verticalSpeed * seconds + .5f * gravity * seconds * seconds);
            bool atImpactHeight = Height <= 0 || (Ability.HasPeriodicEffect && verticalSpeed == 0 && gravity == 0);
            return reached && atImpactHeight && seconds * speed + .0001f >= minimumTravel;
        }

        internal void BeginEarlyHoming(int releaseNumber)
        {
            ReleaseNumber = releaseNumber;
            LaunchX = X;
            LaunchY = Y;
        }
    }

    public sealed partial class BattleSession
    {
        readonly List<BattleProjectile> projectiles = new List<BattleProjectile>();
        public IReadOnlyList<BattleProjectile> Projectiles => projectiles;

        public static bool IsEarlyHomingSkill(int skillId) =>
            skillId == 21 || skillId == 31 || skillId == 121 || skillId == 451 ||
            skillId == 22 || skillId == 452 || skillId == 100 || skillId == 103;

        bool UsesEarlyHomingSkill(int skillId) =>
            IsEarlyHomingSkill(skillId) && (arena == null || arena.RulesVersion >= 27);

        void LaunchProjectile(Impact impact)
        {
            if (!impact.actor.IsAlive || impact.target == null || !impact.target.IsAlive ||
                impact.actor.CombatEnemySide == impact.target.CombatEnemySide ||
                !impact.actor.TryGetAbility(impact.skill.Id, out var ability)) return;
            var shot = new BattleProjectile(impact.actor, impact.target, ability, stepNumber);
            if (UsesPiercingSpells && IsPiercingSpell(shot.SkillId)) shot.BeginPiercing();
            if (UsesEarlyHomingSkill(shot.SkillId)) shot.BeginEarlyHoming(impact.index + 1);
            if (IsFirstEpisodeBow(impact)) shot.BeginEpisodeFireArrow();
            projectiles.Add(shot);
            Emit(BattleEventKind.ProjectileLaunched, shot.Actor, shot.Target, skillId: shot.SkillId, projectile: shot);
        }

        void AdvanceProjectiles()
        {
            for (int i = 0; i < projectiles.Count;)
            {
                var shot = projectiles[i];
                if(shot.IsEpisodeFireArrow)
                {
                    if(!shot.AdvanceEpisodeFireArrow(stepNumber)) {i++;continue;}
                    shot.IsFlying=false;
                    projectiles.RemoveAt(i);
                    LandEpisodeFireArrow(shot);
                    continue;
                }
                if (shot.IsPiercing)
                {
                    if (AdvancePiercing(shot)) { shot.IsFlying = false; projectiles.RemoveAt(i); }
                    else i++;
                    continue;
                }
                bool valid = shot.Target.IsAlive && shot.Target.CombatEnemySide != shot.EnemySide;
                if (valid && !shot.Advance(stepNumber)) { i++; continue; }
                shot.IsFlying = false;
                projectiles.RemoveAt(i);
                if (!valid) continue;
                var hit = new Impact { actor = shot.Actor, target = shot.Target, skill = shot.Ability.Skill };
                if (shot.IsEarlyHoming)
                {
                    hit.index = shot.ReleaseNumber - 1;
                    if (shot.SkillId == 103)
                    {
                        // Charm can change a fighter's allegiance on this very tick.
                        // Sample both rosters once, filtering each recipient by its current side.
                        ResolveImpactArea(hit, shot.Target, heroes, shot.EnemySide, false, false, shot);
                        ResolveImpactArea(hit, shot.Target, enemies, shot.EnemySide, false, false, shot);
                    }
                    else ApplyImpact(hit, shot.Target, false, projectile: shot);
                    continue;
                }
                if (shot.Ability.HasPeriodicEffect)
                {
                    ResolveImpactArea(hit, shot.Target, shot.EnemySide ? left : right, shot.EnemySide, false, false, shot);
                    continue;
                }
                if (shot.SkillId == 102 || shot.SkillId == 5823)
                {
                    ApplyImpact(hit, shot.Target, false, projectile: shot);
                    continue;
                }
                float radius = shot.Ability.Number("aoe_radius");
                var opponents = shot.EnemySide ? left : right;
                foreach (var unit in opponents)
                    if (unit.IsAlive && unit.CombatEnemySide != shot.EnemySide && Distance(shot.Target, unit) <= radius + .01f)
                        ApplyImpact(hit, unit, false, projectile: shot);
            }
        }

        void ClearProjectiles()
        {
            foreach (var shot in projectiles) shot.IsFlying = false;
            projectiles.Clear();
        }

        void WriteProjectileState(BinaryWriter writer)
        {
            writer.Write("aimed-projectiles-v4");
            writer.Write(projectiles.Count);
            foreach (var shot in projectiles)
            {
                writer.Write(shot.SkillId); writer.Write(shot.LaunchTick);
                writer.Write(shot.Actor.IsEnemy); writer.Write(shot.Actor.Slot);
                writer.Write(shot.Target.IsEnemy); writer.Write(shot.Target.Slot);
                writer.Write(shot.EnemySide); writer.Write(shot.Power); writer.Write(shot.Penetration);
                if (arena.RulesVersion>=13) writer.Write(shot.HitRating);
                if (arena.RulesVersion>=14) writer.Write(shot.CriticalRating);
                if (arena.RulesVersion>=15) writer.Write(shot.LifeStealRating);
                writer.Write(shot.X); writer.Write(shot.Y); writer.Write(shot.Height); writer.Write(shot.Travelled);
                if (shot.IsPiercing) shot.WritePiercingState(writer);
                if (shot.IsEarlyHoming)
                {
                    writer.Write("early-homing-v27"); writer.Write(shot.ReleaseNumber);
                    writer.Write(shot.LaunchX); writer.Write(shot.LaunchY);
                }
            }
        }
    }
}
