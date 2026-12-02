using System;
using System.IO;

namespace BattleArena.Combat
{
    internal sealed class BattleDisplacement
    {
        readonly float startX, startY, deltaX, deltaY;
        readonly int durationTicks;
        int elapsedTicks;

        internal BattleDisplacement(BattleFighter actor, BattleFighter target, float distance, float seconds)
        {
            startX = target.PositionX;
            startY = target.PositionY;
            float dx = startX - actor.PositionX, dy = startY - actor.PositionY;
            float length = DomainMath.Sqrt(dx * dx + dy * dy);
            deltaX = length > .0001f ? distance * dx / length : (actor.CombatEnemySide ? -distance : distance);
            deltaY = length > .0001f ? distance * dy / length : 0;
            durationTicks = Math.Max(1, (int)Math.Ceiling(seconds * BattleSession.ArenaTicksPerSecond - .00001));
        }

        internal float Lift
        {
            get
            {
                float progress = elapsedTicks / (float)durationTicks;
                return 4 * progress * (1 - progress);
            }
        }

        internal bool Advance(BattleFighter fighter)
        {
            float progress = ++elapsedTicks / (float)durationTicks;
            fighter.PositionX = startX + deltaX * progress;
            fighter.PositionY = startY + deltaY * progress;
            return elapsedTicks < durationTicks;
        }

        internal void Write(BinaryWriter writer)
        {
            writer.Write("displacement-v6");
            writer.Write(startX); writer.Write(startY);
            writer.Write(deltaX); writer.Write(deltaY);
            writer.Write(durationTicks); writer.Write(elapsedTicks);
        }
    }

    internal sealed class KnockbackPart
    {

        readonly BattleSession core;
        internal KnockbackPart(BattleSession core) => this.core = core;

        internal static bool IsKnockbackStrike(int id)
        {
            switch (id)
            {
                case 342: case 443: case 5543: case 5552: case 5622: case 5862:
                case 6292: case 6553: case 6632: case 6713: case 7193: return true;
                default: return false;
            }
        }

        internal void BeginDisplacement(Impact impact, BattleFighter target)
        {
            if (core.arena != null && core.arena.RulesVersion < 6) return;
            var fields = impact.skill.Fields;
            float distance = fields.Number("knock_back");
            target.Displacement = new BattleDisplacement(impact.actor, target, distance, fields.Number("knock_up"));
            core.hasKnockback = true;
            // Only the Rune Smith's description explicitly interrupts attacks.
            if (impact.skill.Id == 7193 && target.CastTime > 0)
            {
                target.CastGeneration++;
                target.CastTime = 0;
            }
            core.Emit(BattleEventKind.Knockback, impact.actor, target, distance, impact.skill.Id);
        }

        internal void AdvanceDisplacements()
        {
            core.hasKnockback = false;
            AdvanceTeamDisplacements(core.heroes);
            AdvanceTeamDisplacements(core.enemies);
        }

        internal void AdvanceTeamDisplacements(System.Collections.Generic.List<BattleFighter> team)
        {
            foreach (var unit in team)
            {
                if (unit.Displacement == null) continue;
                if (unit.IsAlive && unit.Displacement.Advance(unit)) core.hasKnockback = true;
                else unit.Displacement = null;
            }
        }

        internal void ClearDisplacements()
        {
            foreach (var unit in core.heroes) unit.Displacement = null;
            foreach (var unit in core.enemies) unit.Displacement = null;
            core.hasKnockback = false;
        }
    }
}
