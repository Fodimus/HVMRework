#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Combat;
using UnityEngine;

namespace BattleArena.Verification
{
    public static class CombatRavenCheck
    {
        static ArenaMember Hero(int unit, int rank, int level) => new ArenaMember { UnitId = unit, Rank = rank, Level = level, Stars = 1 };
        static ArenaParty Party(params ArenaMember[] members) => new ArenaParty { Members = members };

        sealed class Fight
        {
            public readonly BattleSession Match;
            public readonly BattleFighter Raven;
            public readonly IReadOnlyList<BattleFighter> Targets;
            public readonly List<(long tick, BattleEvent e)> Trace = new List<(long, BattleEvent)>();
            public Fight(int skill, bool right = false, uint seed = 42, int targetLevel = 21, int level = 21)
            {
                var bird = Hero(4, 4, 32);
                bird.Skills = new[] {new ArenaSkillLevel { SkillId = skill, Level = level }};
                var attackers = Party(bird, Hero(45, 1, 21));
                var defenders = Party(Hero(1, 1, targetLevel), Hero(2, 1, targetLevel), Hero(8, 1, targetLevel));
                Match = global::BattleArena.Combat.ArenaBattle.CreateArena(FighterCatalog.Load(), right ? defenders : attackers,
                    right ? attackers : defenders, seed, healthMultiplier: 10);
                Raven = (right ? Match.Enemies : Match.Heroes)[0];
                Targets = right ? Match.Heroes : Match.Enemies;
                foreach (var unit in Match.Heroes.Concat(Match.Enemies))
                {
                    unit.CastTime = 90;
                    unit.PositionY = 0;
                    unit.PositionX = unit == Raven ? 0 : 50 + 50 * unit.Slot;
                }
                Raven.GlobalTimer = Raven.CastTime = 0;
                Raven.AttackTimer = 100;
                var ability = Raven.AutomaticAbilities.Single(a => a.SkillId == skill);
                Require(ability.CooldownRemaining == (skill == 42 ? 6 : 9) && ability.Number("cd") == 12, "published cooldowns");
                foreach (var a in Raven.AutomaticAbilities) a.CooldownRemaining = a == ability ? 0 : 100;
                Match.EventRaised += e => { if (e.Actor == Raven && e.SkillId == skill) Trace.Add((Match.ArenaBattle.CurrentTick, e)); };
            }
            public (long tick, BattleEvent e)[] Events(BattleEventKind kind) => Trace.Where(x => x.e.Kind == kind).ToArray();
        }

        public static void Run()
        {
            var catalog = FighterCatalog.Load();
            var opposition = Party(Hero(2, 1, 21));
            BattleSession Duel(int rank, int level, int rules) =>
                global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, Party(Hero(4, rank, level)), opposition, 42, 90, 3, rules);
            bool Has(int rank, int level, int id) => Duel(rank, level, 2).Heroes[0].AutomaticAbilities.Any(a => a.SkillId == id);
            Require(!Has(1, 42, 42) && Has(2, 1, 42) && !Has(3, 42, 43) && !Has(4, 20, 43) && Has(4, 21, 43),
                "rank and initial skill-level thresholds");
            foreach (int rules in new[] { 0, 1 })
            {
                var old = Duel(4, 32, rules);
                Require(old.Heroes[0].AutomaticAbilities.All(a => a.SkillId != 42 && a.SkillId != 43) &&
                    old.ArenaBattle.ArenaStateHash() == "419020eecd545c678102f0e5591d5f03dd23799cdc724e6ef7e17f2d9f800ba7", "prior Raven checksum");
            }
            float flock = 0, flame = 0;
            foreach (bool right in new[] { false, true })
            {
                var f = new Fight(42, right, level: 3);
                var replay = new Fight(42, right, level: 3);
                for (int tick = 1; tick <= 120; tick++)
                {
                    f.Match.ArenaBattle.AdvanceArenaTo(tick);
                    if (tick == 80) replay.Match.ArenaBattle.AdvanceArenaTo(80);
                    if (tick == 80) Require(replay.Match.ArenaBattle.ArenaStateHash() == f.Match.ArenaBattle.ArenaStateHash(), "pending flock checkpoint");
                }
                replay.Match.ArenaBattle.AdvanceArenaTo(120);
                Require(f.Match.ArenaBattle.ArenaStateHash() == replay.Match.ArenaBattle.ArenaStateHash(), "restored flock");
                var strikes = f.Events(BattleEventKind.Damage);
                Require(strikes.Select(h => h.tick).SequenceEqual(new long[] {25, 70, 115}) &&
                    strikes.All(h => h.e.Target == f.Targets[0]), "flock timing and single living nearest recipient");
                flock = Expected(f.Raven, f.Targets[0], 80 + 8.8f * 2, .4f);
                Require(strikes.All(h => h.e.Amount == flock), "three magical hits at skill level 3");

                var random = new HashSet<int>();
                foreach (uint seed in new uint[] {1,2,3,4,5,6,7,8})
                {
                    var g = new Fight(43, right, seed);
                    g.Match.ArenaBattle.AdvanceArenaTo(23);
                    var chosen = g.Events(BattleEventKind.Attack).Single().e.Target;
                    var damage = g.Events(BattleEventKind.Damage).Single();
                    var stun = g.Events(BattleEventKind.Stun).Single();
                    random.Add(chosen.Slot);
                    flame = Expected(g.Raven, chosen, 16 + 16.5f * 20, .75f);
                    Require(damage.tick == 23 && damage.e.Target == chosen && damage.e.Amount == flame &&
                        stun.tick == 23 && stun.e.Target == chosen && Math.Abs(stun.e.Amount - .3f) < .0001f,
                        "selected random enemy, flame damage and guaranteed stun");
                    g.Match.ArenaBattle.AdvanceArenaTo(33);
                    Require(chosen.StunRemaining == 0, "flame stun duration");
                }
                Require(random.Count > 1, "random choice always picked the same enemy");
            }
            var resisted = new Fight(43, targetLevel: 22);
            resisted.Match.ArenaBattle.AdvanceArenaTo(25);
            Require(resisted.Events(BattleEventKind.Damage).Length == 1 && resisted.Events(BattleEventKind.Stun).Length == 0,
                "above guaranteed level gets damage");
            var dead = new Fight(42);
            dead.Targets[0].Health = 1;
            dead.Match.ArenaBattle.AdvanceArenaTo(120);
            Require(dead.Events(BattleEventKind.Damage).Single().e.Amount == 1 && dead.Events(BattleEventKind.Death).Length == 1,
                "lethal contact stopped the flock without jumping to a replacement");
            var canceled = new Fight(42);
            canceled.Match.ArenaBattle.AdvanceArenaTo(10);
            canceled.Targets[0].CharmRemaining = 5;
            canceled.Match.ArenaBattle.AdvanceArenaTo(120);
            Require(canceled.Events(BattleEventKind.Damage).Length == 0, "target became an ally before first contact");
            var lostCaster = new Fight(42);
            lostCaster.Match.ArenaBattle.AdvanceArenaTo(26);
            lostCaster.Raven.Health = 0;
            lostCaster.Match.ArenaBattle.AdvanceArenaTo(120);
            Require(lostCaster.Events(BattleEventKind.Damage).Length == 1, "pending flock after caster death");
            var missed = new Fight(43);
            missed.Match.ArenaBattle.AdvanceArenaTo(2);
            missed.Events(BattleEventKind.Attack).Single().e.Target.Health = 0;
            missed.Match.ArenaBattle.AdvanceArenaTo(25);
            Require(missed.Events(BattleEventKind.Damage).Length == 0 && missed.Events(BattleEventKind.Stun).Length == 0,
                "flame struck a dead target");
            Debug.Log($"RAVEN_COMBAT flock3={flock} ticks=25,70,115 flame21={flame} stun=0.3");
        }

        static float Expected(BattleFighter actor, BattleFighter target, float first, float coefficient)
        {
            float defense = Math.Max(0, target.GetAttribute("MAGIC_RESISTANCE") - actor.GetAttribute("IGNORE_MAGIC_RESISTANCE"));
            return Mathf.Round((first + coefficient * actor.GetAttribute("MAGIC_STRENGTH")) * 100 / (100 + defense));
        }

        static void Require(bool ok, string message)
        {
            if (!ok) throw new InvalidOperationException("Raven verification: " + message);
        }
    }
}
#endif
