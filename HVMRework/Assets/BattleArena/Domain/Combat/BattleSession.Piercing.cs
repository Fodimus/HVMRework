using System;
using System.Collections.Generic;
using System.IO;

namespace BattleArena.Combat
{
    public sealed partial class BattleProjectile
    {
        public bool IsPiercing => piercingVictims != null;
        public float LaunchX { get; private set; }
        public float LaunchY { get; private set; }
        public float DirectionX { get; private set; }
        public float DirectionY { get; private set; }
        public float FlightRange { get; private set; }
        List<BattleFighter> piercingVictims;

        internal void BeginPiercing()
        {
            LaunchX = X;
            LaunchY = Y;
            float dx = Target.PositionX - X, dy = Target.PositionY - Y;
            float length = DomainMath.Sqrt(dx * dx + dy * dy);
            DirectionX = length > 0 ? dx / length : EnemySide ? -1 : 1;
            DirectionY = length > 0 ? dy / length : 0;
            // For the three published rows tile_distance is zero. The port uses their
            // finite cast range, measured from the actual position at release.
            FlightRange = Ability.Number("max_range");
            piercingVictims = new List<BattleFighter>();
        }

        internal bool AdvanceStraight(long tick)
        {
            AgeTicks = (int)(tick - LaunchTick);
            Travelled = DomainMath.Min(FlightRange, AgeTicks * speed / BattleSession.ArenaTicksPerSecond);
            X = LaunchX + DirectionX * Travelled;
            Y = LaunchY + DirectionY * Travelled;
            Progress = Travelled / FlightRange;
            return Travelled >= FlightRange;
        }

        // The simulation commits each fighter's position before resolving shots.
        // Find the first point of this tick's segment inside the current collision
        // disc. In particular a teleport never creates a fictitious swept body.
        internal bool Crosses(BattleFighter unit, float previousTravel, out float entry)
        {
            entry = 0;
            if (piercingVictims.Contains(unit)) return false;
            float x = unit.PositionX - LaunchX, y = unit.PositionY - LaunchY;
            float forward = x * DirectionX + y * DirectionY;
            if (forward < 0) return false;
            float across = x * DirectionY - y * DirectionX;
            float radius = Math.Max(0, unit.Definition.UnitFields.Number("collide_radius"));
            float chordSquared = radius * radius - across * across;
            if (chordSquared < 0) return false;
            float halfChord = DomainMath.Sqrt(chordSquared);
            entry = DomainMath.Max(previousTravel, forward - halfChord);
            return entry <= Travelled && forward + halfChord >= previousTravel;
        }

        internal void MarkPierced(BattleFighter unit) => piercingVictims.Add(unit);

        internal void WritePiercingState(BinaryWriter writer)
        {
            writer.Write("piercing-v24");
            writer.Write(LaunchX); writer.Write(LaunchY);
            writer.Write(DirectionX); writer.Write(DirectionY); writer.Write(FlightRange);
            writer.Write(piercingVictims.Count);
            foreach (var unit in piercingVictims)
            {
                writer.Write(unit.IsEnemy); writer.Write(unit.Slot);
                // Summoned units have a unique, monotonically allocated Slot.
                writer.Write(unit.UnitId);
            }
        }
    }

    public sealed partial class BattleSession
    {
        internal bool UsesPiercingSpells => arena == null || arena.RulesVersion >= 24;
        public static bool IsPiercingSpell(int skillId) => skillId == 384 || skillId == 5393 || skillId == 5612;
        readonly List<(BattleFighter unit, float entry)> piercingContacts = new List<(BattleFighter, float)>();

        bool AdvancePiercing(BattleProjectile shot)
        {
            if (stepNumber == shot.LaunchTick) return false;
            float start = shot.Travelled;
            bool arrived = shot.AdvanceStraight(stepNumber);
            piercingContacts.Clear();
            CollectPiercingContacts(left, shot, start);
            CollectPiercingContacts(right, shot, start);
            piercingContacts.Sort((a,b) =>
            {
                int order = a.entry.CompareTo(b.entry);
                if (order != 0) return order;
                order = a.unit.Slot.CompareTo(b.unit.Slot);
                if (order != 0) return order;
                return a.unit.IsEnemy.CompareTo(b.unit.IsEnemy);
            });
            foreach (var contact in piercingContacts)
            {
                var unit = contact.unit;
                if (!unit.IsAlive || unit.CombatEnemySide == shot.EnemySide) continue;
                shot.MarkPierced(unit);
                var hit = new Impact {actor=shot.Actor, target=unit, skill=shot.Ability.Skill};
                ApplyImpact(hit,unit,false,projectile:shot);
            }
            return arrived;
        }

        void CollectPiercingContacts(List<BattleFighter> team, BattleProjectile shot, float start)
        {
            foreach (var unit in team)
            {
                if (unit.IsAlive && unit.CombatEnemySide != shot.EnemySide && shot.Crosses(unit,start,out float entry))
                    piercingContacts.Add((unit,entry));
            }
        }
    }
}
