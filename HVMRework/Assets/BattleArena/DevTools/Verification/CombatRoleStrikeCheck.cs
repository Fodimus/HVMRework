#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Combat;
using UnityEngine;

namespace BattleArena.Verification
{
    public static class CombatRoleStrikeCheck
    {
        static ArenaMember Hero(int id, int rank, int level) =>
            new ArenaMember { UnitId = id, Rank = rank, Level = level, Stars = 1 };
        static ArenaParty Party(params ArenaMember[] members) => new ArenaParty { Members = members };

        public static void Run()
        {
            var catalog = FighterCatalog.Load();
            CheckArchive(catalog);
            foreach (int skill in new[] { 5833, 6403, 6602, 6733 })
            {
                int rank = skill == 6602 ? 2 : 4;
                int initial = skill == 6602 ? 1 : 21;
                BattleFighter Source(int heroRank, int level) =>
                    global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, Party(Hero(skill / 10, heroRank, level)), Party(Hero(1, 1, 25)), 8).Heroes[0];
                Require(!Source(rank - 1, 35).AutomaticAbilities.Any(x => x.SkillId == skill) &&
                    Source(rank, initial).AutomaticAbilities.Single(x => x.SkillId == skill).Level == initial &&
                    (initial == 1 || !Source(rank, initial - 1).AutomaticAbilities.Any(x => x.SkillId == skill)), "rank or level " + skill);
                foreach (bool right in new[] { false, true })
                {
                    var f = new Trial(catalog, skill, right, 17);
                    f.Fight.ArenaBattle.AdvanceArenaTo(1);
                    Require(f.Chosen == f.Opponents[1], "preferred role ignored a closer unrelated enemy " + skill);
                    int energy = skill == 5833 ? 290 : skill == 6403 ? 200 : skill == 6602 ? 350 : 360;
                    Require(f.Actor.Energy == energy, "published energy at cast " + skill);
                    f.Fight.ArenaBattle.AdvanceArenaTo(29);
                    var marks = skill == 6602 ? new long[] {10,28} :
                        new long[] { skill == 5833 ? 21 : skill == 6403 ? 28 : 25 };
                    Require(f.Strikes.Select(e => e.tick).Distinct().SequenceEqual(marks), "marker timing " + skill);
                    foreach (long mark in marks)
                    {
                        var hits = f.Strikes.Where(x => x.tick == mark).Select(x => x.ev).ToArray();
                        var expected = skill == 6733 ? new[] {f.Opponents[1]} : new[] {f.Opponents[1],f.Opponents[2]};
                        Require(hits.Select(e => e.Target).SequenceEqual(expected), "role applies to center, then area hits nearby enemies " + skill);
                        foreach (var hit in hits)
                            Require(hit.Amount == Predicted(f.Actor, hit.Target, skill, 23), "independent damage " + skill);
                    }
                    Require(f.Actor.Energy == energy, "area hits or extra markers granted energy a second time " + skill);
                    var seen = new HashSet<int>();
                    foreach (uint seed in new uint[] { 1, 2, 3, 4, 5, 6 })
                    {
                        var fallback = new Trial(catalog, skill, right, seed);
                        // The only preferred opponent is alive but lies outside cast range.
                        fallback.Opponents[1].PositionX = 1200;
                        fallback.Fight.ArenaBattle.AdvanceArenaTo(1);
                        Require(fallback.Chosen != null && fallback.Chosen != fallback.Opponents[1], "no fallback " + skill);
                        seen.Add(fallback.Chosen.Slot);
                    }
                    Require(seen.Count > 1, "fallback is not randomly selected " + skill);
                    var replay = new Trial(catalog, skill, right, 17);
                    for (int i = 1; i <= 29; i++) replay.Fight.ArenaBattle.AdvanceArenaTo(i);
                    Require(replay.Fight.ArenaBattle.ArenaStateHash() == f.Fight.ArenaBattle.ArenaStateHash(), "restored " + skill);
                    if (!right) Debug.Log($"ROLE_STRIKE skill={skill} markers={string.Join(",",marks.Select(m=>m-1))} " +
                        $"hits={f.Strikes.Count} damage={f.Strikes[0].ev.Amount} fallbackSlots={seen.Count}");
                }
            }
            var deceased = new Trial(catalog, 6733, false, 17);
            deceased.Fight.ArenaBattle.AdvanceArenaTo(1);
            deceased.Chosen.Health = 0;
            deceased.Fight.ArenaBattle.AdvanceArenaTo(26);
            Require(deceased.Strikes.Count == 0, "single strike damaged or replaced a dead target");
            var removed = new Trial(catalog, 6602, false, 17);
            removed.Fight.ArenaBattle.AdvanceArenaTo(11);
            removed.Opponents[2].CharmRemaining = 4;
            removed.Fight.ArenaBattle.AdvanceArenaTo(29);
            Require(removed.Strikes.Count(x => x.ev.Target == removed.Opponents[2]) == 1, "second marker hit a new ally");
        }

        sealed class Trial
        {
            public readonly BattleSession Fight;
            public readonly BattleFighter Actor;
            public readonly IReadOnlyList<BattleFighter> Opponents;
            public BattleFighter Chosen;
            public readonly List<(long tick, BattleEvent ev)> Strikes = new List<(long, BattleEvent)>();
            public Trial(FighterCatalog catalog, int skill, bool right, uint seed)
            {
                var source = Hero(skill / 10, skill == 6602 ? 2 : 4, 35);
                source.Skills = new[] { new ArenaSkillLevel {SkillId = skill, Level = 23} };
                var allies = Party(source);
                var enemies = Party(Hero(1,1,25), Hero(skill == 6733 ? 45 : 4,1,25), Hero(2,1,25), Hero(8,1,25));
                Fight = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, right ? enemies : allies, right ? allies : enemies, seed, healthMultiplier: 12);
                Actor = right ? Fight.Enemies[0] : Fight.Heroes[0];
                Opponents = right ? Fight.Heroes : Fight.Enemies;
                float[] positions = { 20,300,330,550 };
                for (int i = 0; i < positions.Length; i++)
                {
                    Opponents[i].PositionX = positions[i];
                    Opponents[i].PositionY = 0;
                    Opponents[i].CastTime = 90;
                }
                Actor.PositionX = Actor.PositionY = Actor.GlobalTimer = 0;
                Actor.AttackTimer = 100;
                foreach (var a in Actor.AutomaticAbilities) a.CooldownRemaining = a.SkillId == skill ? 0 : 100;
                Fight.EventRaised += e =>
                {
                    if (e.Actor != Actor || e.SkillId != skill) return;
                    if (e.Kind == BattleEventKind.Attack) Chosen = e.Target;
                    if (e.Kind == BattleEventKind.Damage) Strikes.Add((Fight.ArenaBattle.CurrentTick, e));
                };
            }
        }

        static float Predicted(BattleFighter actor, BattleFighter target, int id, int level)
        {
            bool magic = id == 6403 || id == 6733;
            float stat = actor.GetAttribute(magic ? "MAGIC_STRENGTH" : "PHYSICAL_DAMAGE");
            float power = (id == 6403 ? 11 + .5f * stat : 10 + stat) +
                (level - 1) * (id == 5833 ? 20 : id == 6403 ? 70 : 35);
            float defense = target.GetAttribute(magic ? "MAGIC_RESISTANCE" : "PHYSICAL_ARMOR") -
                actor.GetAttribute(magic ? "IGNORE_MAGIC_RESISTANCE" : "PHYSICAL_ARMOR_PENETRATION");
            return Mathf.Round(power * 100 / (100 + Math.Max(0, defense)));
        }

        static void CheckArchive(FighterCatalog catalog)
        {
            var left = Party(Hero(583,4,35), Hero(640,4,35), Hero(660,4,35), Hero(673,4,35));
            var right = Party(Hero(2,7,42), Hero(4,4,32), Hero(45,1,25));
            string[] initial = {
                "3e1e72214f83fa217814ae1e51d6d1eac4a90270e1263e50061b3fceb87a67ed",
                "9ebc888ece9f2d902ddbc937d122a84020f5a8d39c24b57c75e658f7b3c62984",
                "9cf4cb9859ac123ab39aee1d4e88dff8352d3f971c2258dc7cabe3de78d86c12"
            };
            for (int version = 0; version <= 2; version++)
            {
                var old = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, left, right, 5833, 90, 3, version);
                Require(old.ArenaBattle.ArenaStateHash() == initial[version], "archived roster hash " + version);
                bool newActions = false;
                old.EventRaised += e => newActions |= e.SkillId == 5833 || e.SkillId == 6403 || e.SkillId == 6602 || e.SkillId == 6733;
                old.ArenaBattle.AdvanceArenaTo(360);
                Require(!newActions, "new skill leaked into archived rules " + version);
            }
        }

        static void Require(bool valid, string message)
        {
            if (!valid) throw new InvalidOperationException("Role strike verification: " + message);
        }
    }
}
#endif
