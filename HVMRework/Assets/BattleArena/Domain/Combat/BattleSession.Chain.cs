using System;
using System.Collections.Generic;
using System.IO;

namespace BattleArena.Combat
{
    public sealed partial class BattleSession
    {
        private const int MerlinLightBeam = 5163;

        private sealed class LightBeamPath
        {
            public readonly List<BattleFighter> Struck = new List<BattleFighter>(3);
            public float X, Y;
        }

        private void ResolveLightBeam(Impact impact)
        {
            var caster = impact.actor;
            var fields = impact.skill.Fields;
            var path = impact.beam;
            float range = fields.Number("max_range");
            var target = path == null ? impact.target : NextLightBeamTarget(caster, path, range);
            if (target == null || !target.IsAlive || target.CombatEnemySide == caster.CombatEnemySide) return;
            if (path == null && Distance(caster, target) > range) return;

            // Record the location of contact even if this hit kills the recipient.
            var origin = path == null ? caster : path.Struck[path.Struck.Count - 1];
            path ??= new LightBeamPath();
            path.Struck.Add(target);
            path.X = target.PositionX;
            path.Y = target.PositionY;
            ApplyImpact(impact, target, false, origin);
            if (path.Struck.Count >= (int)fields.Number("chain_jumps")) return;

            // The same cast generation owns the entire path. Wave changes and battle end
            // clear it with the other queued impacts; interruptions invalidate its generation.
            impact.beam = path;
            impact.target = target;
            impact.due = stepNumber + Math.Max(1L, (long)Math.Ceiling(fields.Number("chain_gap") / Step - 1e-5));
            impacts.Add(impact);
        }

        private BattleFighter NextLightBeamTarget(BattleFighter caster, LightBeamPath path, float range)
        {
            BattleFighter best = null;
            float bestSquared = range * range;
            foreach (var candidate in Opponents(caster))
            {
                if (!candidate.IsAlive || candidate.CombatEnemySide == caster.CombatEnemySide || path.Struck.Contains(candidate))
                    continue;
                float dx = candidate.PositionX - path.X, dy = candidate.PositionY - path.Y;
                float squared = dx * dx + dy * dy;
                if (squared > bestSquared) continue;
                // Equal-distance fighters use the lower roster slot. An enemy by original
                // allegiance precedes a charmed ally occupying the same slot.
                if (squared == bestSquared && best != null &&
                    (candidate.Slot > best.Slot || (candidate.Slot == best.Slot && candidate.IsEnemy == caster.IsEnemy)))
                    continue;
                best = candidate;
                bestSquared = squared;
            }
            return best;
        }

        private static void WriteLightBeamState(BinaryWriter writer, LightBeamPath path)
        {
            writer.Write(path?.Struck.Count ?? 0);
            if (path == null) return;
            writer.Write(path.X);
            writer.Write(path.Y);
            foreach (var recipient in path.Struck)
            {
                writer.Write(recipient.IsEnemy);
                writer.Write(recipient.Slot);
            }
        }
    }
}
