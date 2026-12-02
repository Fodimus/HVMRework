using System;
using System.Collections.Generic;
using System.IO;

namespace BattleArena.Combat
{
    // Presentation observes this same fixed-step object throughout its flight.
    public sealed class BattleProjectile
    {
        public BattleFighter Actor { get; }
        public BattleFighter Target { get; }
        public int SkillId => Ability.SkillId;
        public long LaunchTick { get; }
        public int AgeTicks { get; internal set; }
        public float X { get; internal set; }
        public float Y { get; internal set; }
        public float Height { get; internal set; }
        public float Progress { get; internal set; }
        public bool IsFlying { get; internal set; } = true;
        // One-based release marker for the eight v27 homing actions (two for 103).
        public int ReleaseNumber { get; internal set; }
        public bool IsEarlyHoming => ReleaseNumber > 0;
        internal float flightSeconds;
        internal List<BattleFighter> piercingVictims;

        internal readonly BattleAbility Ability;
        internal readonly bool EnemySide;
        internal readonly float Power, Penetration, HitRating, CriticalRating, LifeStealRating;
        internal readonly float speed, verticalSpeed, gravity, initialHeight, minimumTravel;
        internal float Travelled { get; set; }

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
            float remaining = DomainMath.Sqrt(dx * dx + dy * dy);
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
            BattleSessionPiercing.LaunchX = X;
            BattleSessionPiercing.LaunchY = Y;
        }
        [System.NonSerialized] BattleSessionEpisodeProjectiles battleSessionEpisodeProjectilesComponent;
        internal BattleSessionEpisodeProjectiles BattleSessionEpisodeProjectiles => battleSessionEpisodeProjectilesComponent ??= new BattleSessionEpisodeProjectiles(this);
        [System.NonSerialized] BattleSessionPiercing battleSessionPiercingComponent;
        internal BattleSessionPiercing BattleSessionPiercing => battleSessionPiercingComponent ??= new BattleSessionPiercing(this);
    }

    internal sealed class ProjectilesPartComponent
    {

        readonly BattleSession core;
        internal ProjectilesPartComponent(BattleSession core) => this.core = core;
        public IReadOnlyList<BattleProjectile> Projectiles => core.projectiles;

        public static bool IsEarlyHomingSkill(int skillId) =>
            skillId == 21 || skillId == 31 || skillId == 121 || skillId == 451 ||
            skillId == 22 || skillId == 452 || skillId == 100 || skillId == 103;

        internal bool UsesEarlyHomingSkill(int skillId) =>
            IsEarlyHomingSkill(skillId) && (core.arena == null || core.arena.RulesVersion >= 27);

        internal void LaunchProjectile(Impact impact)
        {
            if (!impact.actor.IsAlive || impact.target == null || !impact.target.IsAlive ||
                impact.actor.CombatEnemySide == impact.target.CombatEnemySide ||
                !impact.actor.TryGetAbility(impact.skill.Id, out var ability)) return;
            var shot = new BattleProjectile(impact.actor, impact.target, ability, core.stepNumber);
            if (core.PiercingPart.UsesPiercingSpells && PiercingPart.IsPiercingSpell(shot.SkillId)) shot.BattleSessionPiercing.BeginPiercing();
            if (UsesEarlyHomingSkill(shot.SkillId)) shot.BeginEarlyHoming(impact.index + 1);
            if (core.EpisodeProjectilesPart.IsFirstEpisodeBow(impact)) shot.BattleSessionEpisodeProjectiles.BeginEpisodeFireArrow();
            core.projectiles.Add(shot);
            core.Emit(BattleEventKind.ProjectileLaunched, shot.Actor, shot.Target, skillId: shot.SkillId, projectile: shot);
        }

        internal void AdvanceProjectiles()
        {
            for (int i = 0; i < core.projectiles.Count;)
            {
                var shot = core.projectiles[i];
                if(shot.BattleSessionEpisodeProjectiles.IsEpisodeFireArrow)
                {
                    if(!shot.BattleSessionEpisodeProjectiles.AdvanceEpisodeFireArrow(core.stepNumber)) {i++;continue;}
                    shot.IsFlying=false;
                    core.projectiles.RemoveAt(i);
                    core.EpisodeProjectilesPart.LandEpisodeFireArrow(shot);
                    continue;
                }
                if (shot.BattleSessionPiercing.IsPiercing)
                {
                    if (core.PiercingPart.AdvancePiercing(shot)) { shot.IsFlying = false; core.projectiles.RemoveAt(i); }
                    else i++;
                    continue;
                }
                bool valid = shot.Target.IsAlive && shot.Target.CombatEnemySide != shot.EnemySide;
                if (valid && !shot.Advance(core.stepNumber)) { i++; continue; }
                shot.IsFlying = false;
                core.projectiles.RemoveAt(i);
                if (!valid) continue;
                var hit = new Impact { actor = shot.Actor, target = shot.Target, skill = shot.Ability.Skill };
                if (shot.IsEarlyHoming)
                {
                    hit.index = shot.ReleaseNumber - 1;
                    if (shot.SkillId == 103)
                    {
                        // Charm can change a fighter's allegiance on this very tick.
                        // Sample both rosters once, filtering each recipient by its current side.
                        core.ResolveImpactArea(hit, shot.Target, core.heroes, shot.EnemySide, false, false, shot);
                        core.ResolveImpactArea(hit, shot.Target, core.enemies, shot.EnemySide, false, false, shot);
                    }
                    else core.ApplyImpact(hit, shot.Target, false, projectile: shot);
                    continue;
                }
                if (shot.Ability.HasPeriodicEffect)
                {
                    core.ResolveImpactArea(hit, shot.Target, shot.EnemySide ? core.left : core.right, shot.EnemySide, false, false, shot);
                    continue;
                }
                if (shot.SkillId == 102 || shot.SkillId == 5823)
                {
                    core.ApplyImpact(hit, shot.Target, false, projectile: shot);
                    continue;
                }
                float radius = shot.Ability.Number("aoe_radius");
                var opponents = shot.EnemySide ? core.left : core.right;
                foreach (var unit in opponents)
                    if (unit.IsAlive && unit.CombatEnemySide != shot.EnemySide && BattleSession.Distance(shot.Target, unit) <= radius + .01f)
                        core.ApplyImpact(hit, unit, false, projectile: shot);
            }
        }

        internal void ClearProjectiles()
        {
            foreach (var shot in core.projectiles) shot.IsFlying = false;
            core.projectiles.Clear();
        }

        internal void WriteProjectileState(BinaryWriter writer)
        {
            writer.Write("aimed-projectiles-v4");
            writer.Write(core.projectiles.Count);
            foreach (var shot in core.projectiles)
            {
                writer.Write(shot.SkillId); writer.Write(shot.LaunchTick);
                writer.Write(shot.Actor.IsEnemy); writer.Write(shot.Actor.Slot);
                writer.Write(shot.Target.IsEnemy); writer.Write(shot.Target.Slot);
                writer.Write(shot.EnemySide); writer.Write(shot.Power); writer.Write(shot.Penetration);
                if (core.arena.RulesVersion>=13) writer.Write(shot.HitRating);
                if (core.arena.RulesVersion>=14) writer.Write(shot.CriticalRating);
                if (core.arena.RulesVersion>=15) writer.Write(shot.LifeStealRating);
                writer.Write(shot.X); writer.Write(shot.Y); writer.Write(shot.Height); writer.Write(shot.Travelled);
                if (shot.BattleSessionPiercing.IsPiercing) shot.BattleSessionPiercing.WritePiercingState(writer);
                if (shot.IsEarlyHoming)
                {
                    writer.Write("early-homing-v27"); writer.Write(shot.ReleaseNumber);
                    writer.Write(shot.BattleSessionPiercing.LaunchX); writer.Write(shot.BattleSessionPiercing.LaunchY);
                }
            }
        }
    }
}
