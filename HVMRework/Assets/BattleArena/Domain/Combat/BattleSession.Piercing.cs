using System;
using System.Collections.Generic;
using System.IO;

namespace BattleArena.Combat
{
    internal sealed class BattleSessionPiercing
    {

        readonly BattleProjectile core;
        internal BattleSessionPiercing(BattleProjectile core) => this.core = core;
        public bool IsPiercing => core.piercingVictims != null;
        public float LaunchX { get; internal set; }
        public float LaunchY { get; internal set; }
        public float DirectionX { get; internal set; }
        public float DirectionY { get; internal set; }
        public float FlightRange { get; internal set; }

        internal void BeginPiercing()
        {
            LaunchX = core.X;
            LaunchY = core.Y;
            float dx = core.Target.PositionX - core.X, dy = core.Target.PositionY - core.Y;
            float length = DomainMath.Sqrt(dx * dx + dy * dy);
            DirectionX = length > 0 ? dx / length : core.EnemySide ? -1 : 1;
            DirectionY = length > 0 ? dy / length : 0;
            // For the three published rows tile_distance is zero. The port uses their
            // finite cast range, measured from the actual position at release.
            FlightRange = core.Ability.Number("max_range");
            core.piercingVictims = new List<BattleFighter>();
        }

        internal bool AdvanceStraight(long tick)
        {
            core.AgeTicks = (int)(tick - core.LaunchTick);
            core.Travelled = DomainMath.Min(FlightRange, core.AgeTicks * core.speed / BattleSession.ArenaTicksPerSecond);
            core.X = LaunchX + DirectionX * core.Travelled;
            core.Y = LaunchY + DirectionY * core.Travelled;
            core.Progress = core.Travelled / FlightRange;
            return core.Travelled >= FlightRange;
        }

        // The simulation commits each fighter's position before resolving shots.
        // Find the first point of this tick's segment inside the current collision
        // disc. In particular a teleport never creates a fictitious swept body.
        internal bool Crosses(BattleFighter unit, float previousTravel, out float entry)
        {
            entry = 0;
            if (core.piercingVictims.Contains(unit)) return false;
            float x = unit.PositionX - LaunchX, y = unit.PositionY - LaunchY;
            float forward = x * DirectionX + y * DirectionY;
            if (forward < 0) return false;
            float across = x * DirectionY - y * DirectionX;
            float radius = Math.Max(0, unit.Definition.UnitFields.Number("collide_radius"));
            float chordSquared = radius * radius - across * across;
            if (chordSquared < 0) return false;
            float halfChord = DomainMath.Sqrt(chordSquared);
            entry = DomainMath.Max(previousTravel, forward - halfChord);
            return entry <= core.Travelled && forward + halfChord >= previousTravel;
        }

        internal void MarkPierced(BattleFighter unit) => core.piercingVictims.Add(unit);

        internal void WritePiercingState(BinaryWriter writer)
        {
            writer.Write("piercing-v24");
            writer.Write(LaunchX); writer.Write(LaunchY);
            writer.Write(DirectionX); writer.Write(DirectionY); writer.Write(FlightRange);
            writer.Write(core.piercingVictims.Count);
            foreach (var unit in core.piercingVictims)
            {
                writer.Write(unit.IsEnemy); writer.Write(unit.Slot);
                // Summoned units have a unique, monotonically allocated Slot.
                writer.Write(unit.UnitId);
            }
        }
    }

    internal sealed class PiercingPart
    {

        readonly BattleSession core;
        internal PiercingPart(BattleSession core) => this.core = core;
        internal bool UsesPiercingSpells => core.arena == null || core.arena.RulesVersion >= 24;
        public static bool IsPiercingSpell(int skillId) => skillId == 384 || skillId == 5393 || skillId == 5612;

        internal bool AdvancePiercing(BattleProjectile shot)
        {
            if (core.stepNumber == shot.LaunchTick) return false;
            float start = shot.Travelled;
            bool arrived = shot.BattleSessionPiercing.AdvanceStraight(core.stepNumber);
            core.piercingContacts.Clear();
            CollectPiercingContacts(core.left, shot, start);
            CollectPiercingContacts(core.right, shot, start);
            core.piercingContacts.Sort((a,b) =>
            {
                int order = a.entry.CompareTo(b.entry);
                if (order != 0) return order;
                order = a.unit.Slot.CompareTo(b.unit.Slot);
                if (order != 0) return order;
                return a.unit.IsEnemy.CompareTo(b.unit.IsEnemy);
            });
            foreach (var contact in core.piercingContacts)
            {
                var unit = contact.unit;
                if (!unit.IsAlive || unit.CombatEnemySide == shot.EnemySide) continue;
                shot.BattleSessionPiercing.MarkPierced(unit);
                var hit = new Impact {actor=shot.Actor, target=unit, skill=shot.Ability.Skill};
                core.ApplyImpact(hit,unit,false,projectile:shot);
            }
            return arrived;
        }

        internal void CollectPiercingContacts(List<BattleFighter> team, BattleProjectile shot, float start)
        {
            foreach (var unit in team)
            {
                if (unit.IsAlive && unit.CombatEnemySide != shot.EnemySide && shot.BattleSessionPiercing.Crosses(unit,start,out float entry))
                    core.piercingContacts.Add((unit,entry));
            }
        }
    }
}
