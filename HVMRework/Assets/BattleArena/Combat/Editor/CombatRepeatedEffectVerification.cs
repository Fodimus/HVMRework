using System;
using System.Collections.Generic;
using System.Linq;
using UnityEditor;

namespace BattleArena.Combat.Editor
{
    public static class CombatRepeatedEffectVerification
    {
        [MenuItem("Tools/Battle Arena/Verify Claws of Power")]
        public static void Run()
        {
            var catalog = FighterCatalog.Load();
            Require(catalog.TryGetFighter(646, out var paladin) && paladin.AssignedSkills[0].SkillId == 6460,
                "missing published paladin ability");
            var first = Sample(catalog, 0, 1);
            var trained = Sample(catalog, 1, 2);
            Require(first.Damage[0] > 0 && trained.Damage[0] > first.Damage[0], "physical damage growth");
            Sample(catalog, 0, 2, interrupt: true);
            Sample(catalog, 1, 1, moveAway: true);
            Sample(catalog, 0, 2, missingHealth: 3);
        }

        private sealed class Result
        {
            public readonly List<long> HealingTicks = new List<long>();
            public readonly List<float> Healing = new List<float>();
            public readonly List<float> Damage = new List<float>();
        }

        private static Result Sample(FighterCatalog catalog, int side, int level, bool interrupt = false,
            bool moveAway = false, int missingHealth = 300)
        {
            ArenaMember Member(int id, int skill = 0, int skillLevel = 1) => new ArenaMember
            {
                UnitId = id, Level = 5, Rank = 1, Stars = 1,
                Skills = skill == 0 ? Array.Empty<ArenaSkillLevel>() :
                    new[] { new ArenaSkillLevel { SkillId = skill, Level = skillLevel } }
            };
            var team = new ArenaParty { Members = new[] { Member(646, 6460, level), Member(2) } };
            var opposition = new ArenaParty { Members = new[] { Member(1, 10, 5), Member(4), Member(45) } };
            var battle = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, side == 0 ? team : opposition,
                side == 0 ? opposition : team, 7, 90, 10);
            var friends = side == 0 ? battle.Heroes : battle.Enemies;
            var opponents = side == 0 ? battle.Enemies : battle.Heroes;
            var actor = friends[0];
            // Isolate the radius, remaining HP and input time. All applications and interruptions use the normal simulation.
            foreach (var fighter in friends.Concat(opponents))
            {
                Set(fighter, nameof(fighter.StunRemaining), 80);
                Set(fighter, nameof(fighter.PositionY), 0);
            }
            battle.ArenaBattle.AdvanceArenaTo(151);
            Set(actor, nameof(actor.PositionX), 0);
            Set(actor, nameof(actor.StunRemaining), 0);
            Set(actor, nameof(actor.Energy), actor.MaxEnergy);
            Set(actor, nameof(actor.Health), actor.MaxHealth - missingHealth);
            Set(friends[1], nameof(actor.PositionX), -325);
            Set(opponents[0], nameof(actor.PositionX), 35);
            Set(opponents[1], nameof(actor.PositionX), 80);
            Set(opponents[2], nameof(actor.PositionX), 250);
            // Keep one ally well inside the radius for the ordinary two-target strikes.
            if (!interrupt) Set(friends[1], nameof(actor.PositionX), 20);
            var result = new Result();
            var damageTicks = new Dictionary<BattleFighter, List<long>>
            {
                [opponents[0]] = new List<long>(),
                [opponents[1]] = new List<long>()
            };
            long cast = battle.ArenaBattle.CurrentTick + 1;
            bool interrupted = false;
            battle.EventRaised += e =>
            {
                if (e.Kind == BattleEventKind.Stun && e.SkillId == 10 && e.Target == actor) interrupted = true;
                if (e.SkillId != 6460) return;
                Require(e.Actor == actor, "actor identity");
                if (e.Kind == BattleEventKind.Heal)
                {
                    Require(e.Target == actor, "only the caster is healed");
                    result.HealingTicks.Add(battle.ArenaBattle.CurrentTick - cast);
                    result.Healing.Add(e.Amount);
                }
                if (e.Kind != BattleEventKind.Damage) return;
                Require(e.Target == opponents[0] || e.Target == opponents[1], "side and radius");
                damageTicks[e.Target].Add(battle.ArenaBattle.CurrentTick - cast);
                result.Damage.Add(e.Amount);
            };
            Require(actor.CanUseUltimate && battle.ArenaBattle.QueueArenaUltimate(cast, side, 646), "normal manual command");
            battle.ArenaBattle.AdvanceArenaTo(cast + 1);
            if (moveAway)
            {
                Set(opponents[0], nameof(actor.PositionX), 250);
                Set(opponents[1], nameof(actor.PositionX), 270);
            }
            if (interrupt)
            {
                battle.ArenaBattle.AdvanceArenaTo(cast + 40);
                var thunder = opponents[0];
                Set(thunder, nameof(actor.StunRemaining), 0);
                Set(thunder, nameof(actor.Energy), thunder.MaxEnergy);
                Require(thunder.CanUseUltimate && battle.ArenaBattle.QueueArenaUltimate(cast + 41, 1 - side, 1),
                    "Thunder's interrupt command");
            }
            battle.ArenaBattle.AdvanceArenaTo(cast + 100);
            Require(!interrupt || interrupted, "paladin actually received Thunder's stun");
            long[] ticks = moveAway ? Array.Empty<long>() : interrupt ? new long[] { 57 } : new long[] { 57, 75, 93 };
            Require(result.HealingTicks.SequenceEqual(ticks), "the three published hit markers or their cancellation");
            Require(damageTicks.Values.All(hits => hits.SequenceEqual(ticks)), "one hit per enemy per strike");
            float remaining = missingHealth;
            foreach (float healed in result.Healing)
            {
                float expected = Math.Min(remaining, level == 1 ? 10 : 70);
                Require(Math.Abs(healed - expected) < 0.01f, "one level-scaled and HP-capped self-heal per hit");
                remaining -= expected;
            }
            return result;
        }

        private static void Set(BattleFighter fighter, string property, float value) =>
            typeof(BattleFighter).GetProperty(property).SetValue(fighter, value);

        private static void Require(bool valid, string check)
        {
            if (!valid) throw new InvalidOperationException("Claws of Power verification failed: " + check);
        }
    }
}
