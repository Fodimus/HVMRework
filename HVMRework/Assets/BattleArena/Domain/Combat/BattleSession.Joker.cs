using System;

namespace BattleArena.Combat
{
    public sealed partial class BattleSession
    {
        void ScheduleJokerRupture(BattleFighter actor, BattleFighter target, FighterSkill skill, ImpactClip clip)
        {
            // The rig's three ult_dmg cues coincide with the middle three gameplay marks.
            // All published Joker skins use this same timing row for simulation.
            if (clip?.times == null || clip.times.Length != 5) clip = BattleTimings.Find("HeroJoker", "ult");
            if (clip?.times == null || clip.times.Length != 5)
                throw new InvalidOperationException("Missing the five HeroJoker ultimate animation marks.");
            for (int mark = 0; mark <= 3; mark++)
                impacts.Add(new Impact { actor = actor, target = target, skill = skill,
                    index = mark, generation = actor.CastGeneration,
                    due = stepNumber + (long)Math.Ceiling(clip.times[mark] / Step - 1e-5) });
        }

        void ResolveJokerRupture(Impact impact)
        {
            var actor = impact.actor;
            var target = impact.target;
            if (target == null || !target.IsAlive || target.CombatEnemySide == actor.CombatEnemySide) return;
            if (impact.index == 0)
            {
                // Place the two collision discs next to each other on the attacker's side.
                float separation = Math.Max(0, actor.Definition.UnitFields.Number("collide_radius")) +
                                   Math.Max(0, target.Definition.UnitFields.Number("collide_radius"));
                float side = actor.PositionX == target.PositionX ? (actor.CombatEnemySide ? 1 : -1) :
                             Math.Sign(actor.PositionX - target.PositionX);
                actor.PositionX = target.PositionX + side * separation;
                actor.PositionY = target.PositionY;
                return;
            }

            if (!actor.TryGetAbility(impact.skill.Id, out var burst)) return;
            float power = burst.Number("base_value") + burst.Number("plus_mul") *
                          actor.GetAttribute(burst.Skill.Fields.Text("plus_attr"));
            if (JokerSupport(actor, out var support)) power += support.Number("base_value");
            if (target.Definition.UnitFields.Number("role") == 2) power *= burst.Number("script_args[1]");
            ApplyImpact(impact, target, false, triggeredPower: power);
        }

        // This is invoked only when the original physical attack emitted Miss. Immunity,
        // a shield, an expired target and unrelated attacks do not invoke this support.
        void ApplyJokerMissSupport(Impact impact, BattleFighter target)
        {
            if (impact.skill.Id != 5780 || !target.IsAlive || !JokerSupport(impact.actor, out var support)) return;
            var echo = new Impact { actor = impact.actor, target = target, skill = support.Skill };
            ApplyImpact(echo, target, false, triggeredPower: support.Number("script_args[1]"), damageTypeOverride: 2);
        }

        static bool JokerSupport(BattleFighter actor, out BattleAbility support)
        {
            if (actor.UnitId == 578 && actor.TryGetAbility(5785, out support))
            {
                var assignment = actor.Definition.AssignedSkills[support.Slot];
                int minimum = (int)assignment.Fields.Number("init_level");
                return actor.Level >= minimum && support.Level >= minimum;
            }
            support = null;
            return false;
        }
    }
}
