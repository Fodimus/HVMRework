#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Combat;
using UnityEngine;

namespace BattleArena.Verification
{
    public static class CombatProjectileCheck
    {
        static ArenaMember Hero(int id, int rank, int level = 25) =>
            new ArenaMember {UnitId = id, Rank = rank, Level = level, Stars = 1};
        static ArenaParty Party(params ArenaMember[] members) => new ArenaParty {Members = members};

        sealed class Trial
        {
            internal readonly BattleSession Fight;
            internal readonly BattleFighter Actor;
            internal readonly IReadOnlyList<BattleFighter> Opponents;
            internal readonly List<(long tick, BattleEvent hit)> Damage = new List<(long, BattleEvent)>();
            internal BattleProjectile Flight;
            internal long StunTick = -1;
            internal Trial(int skill, bool right = false, int targetLevel = 5, uint seed = 5472)
            {
                var source = Hero(skill / 10, 2);
                source.Skills = new[] {new ArenaSkillLevel {SkillId = skill, Level = 5}};
                var friends = Party(source, Hero(2, 1));
                var enemies = Party(Hero(1,1,targetLevel), Hero(45,1,targetLevel), Hero(8,1,targetLevel), Hero(4,1,targetLevel));
                Fight = global::BattleArena.Combat.ArenaBattle.CreateArena(FighterCatalog.Load(), right ? enemies : friends,
                    right ? friends : enemies, seed, healthMultiplier: 12);
                var allies = right ? Fight.Enemies : Fight.Heroes;
                Actor = allies[0];
                Opponents = right ? Fight.Heroes : Fight.Enemies;
                float[] x = {210,350,620,670};
                for (int i = 0; i < x.Length; i++)
                {
                    var unit = Opponents[i];
                    unit.PositionX = x[i]; unit.PositionY = 0;
                    unit.CastTime = 90;
                }
                allies[1].CastTime = 90;
                Actor.PositionX = Actor.PositionY = Actor.GlobalTimer = 0;
                Actor.AttackTimer = 100;
                foreach (var a in Actor.AutomaticAbilities) a.CooldownRemaining = a.SkillId == skill ? 0 : 100;
                Fight.EventRaised += e =>
                {
                    if (e.Actor != Actor || e.SkillId != skill) return;
                    if (e.Kind == BattleEventKind.ProjectileLaunched) Flight = e.Projectile;
                    if (e.Kind == BattleEventKind.Damage) Damage.Add((Fight.ArenaBattle.CurrentTick, e));
                    if (e.Kind == BattleEventKind.Stun) StunTick = Fight.ArenaBattle.CurrentTick;
                };
            }
        }

        public static void Run()
        {
            CheckArchive();
            foreach (int id in new[] {102, 5472})
            {
                bool bomb = id == 102;
                int release = bomb ? 25 : 26, contact = bomb ? 34 : 59;
                foreach (bool right in new[] {false, true})
                {
                    var t = new Trial(id, right);
                    var target = t.Opponents[bomb ? 0 : 1];
                    t.Fight.ArenaBattle.AdvanceArenaTo(release - 1);
                    Require(t.Flight == null, "premature release");
                    t.Fight.ArenaBattle.AdvanceArenaTo(release);
                    Require(t.Flight != null && t.Flight.Target == target && t.Flight.LaunchTick == release &&
                        t.Flight.Height == (bomb ? 0 : 300) && t.Actor.Energy == (bomb ? 90 : 150), "release/target/energy " + id);
                    t.Fight.ArenaBattle.AdvanceArenaTo(release + 3);
                    Require(Math.Abs(t.Flight.X - (bomb ? 70 : 35)) < .01f &&
                        Math.Abs(t.Flight.Height - (bomb ? 0 : 297.5f)) < .01f && t.Flight.IsFlying, "fixed-step trajectory");
                    var replay = new Trial(id, right);
                    for (int tick = 1; tick <= release + 3; tick++) replay.Fight.ArenaBattle.AdvanceArenaTo(tick);
                    Require(t.Fight.ArenaBattle.ArenaStateHash() == replay.Fight.ArenaBattle.ArenaStateHash(), "checkpoint in flight");
                    t.Fight.ArenaBattle.AdvanceArenaTo(contact - 1);
                    Require(t.Damage.Count == 0, "damaged before contact");
                    t.Fight.ArenaBattle.AdvanceArenaTo(contact);
                    Require(!t.Flight.IsFlying && t.Fight.ProjectilesPartComponent.Projectiles.Count == 0 && t.Damage.Count == (bomb ? 1 : 3) &&
                        t.Damage.All(x => x.tick == contact) && t.StunTick == (bomb ? contact : -1), "contact/area/stun " + id);
                    foreach (var e in t.Damage)
                    {
                        Require(t.Opponents.Contains(e.hit.Target) && e.hit.Target != t.Opponents[3] &&
                            (!bomb || e.hit.Target == target), "wrong recipient");
                        float power = bomb ? 100 + 4 * 10.5f + .75f * t.Actor.GetAttribute("PHYSICAL_DAMAGE") :
                            10 + 4 * 20 + .6f * t.Actor.GetAttribute("MAGIC_STRENGTH");
                        float defense = bomb ? e.hit.Target.Armor - t.Actor.GetAttribute("PHYSICAL_ARMOR_PENETRATION") :
                            e.hit.Target.Resistance - t.Actor.GetAttribute("IGNORE_MAGIC_RESISTANCE");
                        Require(e.hit.Amount == Mathf.Round(power * 100 / (100 + Math.Max(0, defense))), "damage " + id);
                    }
                    if (bomb) Require(target.StunRemaining == 1, "buff 5 duration");
                    if (!right) Debug.Log($"PROJECTILE skill={id} launch={release} contact={contact} recipients={t.Damage.Count} firstDamage={t.Damage[0].hit.Amount}");
                }

                var loss = new Trial(id);
                loss.Fight.ArenaBattle.AdvanceArenaTo(release);
                loss.Flight.Target.Health = 0;
                loss.Fight.ArenaBattle.AdvanceArenaTo(contact + 5);
                Require(loss.Damage.Count == 0 && !loss.Flight.IsFlying, "hit after losing target");
                var changed = new Trial(id);
                changed.Fight.ArenaBattle.AdvanceArenaTo(release);
                changed.Flight.Target.CharmRemaining = 5;
                changed.Fight.ArenaBattle.AdvanceArenaTo(contact + 5);
                Require(changed.Damage.Count == 0 && !changed.Flight.IsFlying, "hit a new ally");
                var interrupted = new Trial(id);
                interrupted.Fight.ArenaBattle.AdvanceArenaTo(3);
                interrupted.Actor.CastGeneration++;
                interrupted.Fight.ArenaBattle.AdvanceArenaTo(contact);
                Require(interrupted.Flight == null, "launched after cast interruption");
                var released = new Trial(id);
                released.Fight.ArenaBattle.AdvanceArenaTo(release);
                released.Actor.Health = 0;
                released.Fight.ArenaBattle.AdvanceArenaTo(contact);
                Require(released.Damage.Count != 0, "released projectile depended on surviving caster");
            }
            var moving = new Trial(102, targetLevel: 6);
            moving.Fight.ArenaBattle.AdvanceArenaTo(28);
            moving.Flight.Target.PositionY = 210;
            moving.Fight.ArenaBattle.AdvanceArenaTo(34);
            Require(moving.Flight.IsFlying && moving.Flight.Y > 0 && moving.Damage.Count == 0, "follow moving target");
            moving.Fight.ArenaBattle.AdvanceArenaTo(45);
            Require(!moving.Flight.IsFlying && moving.Damage.Count == 1 && moving.StunTick == -1, "above-level stun or missed moving target");
            var near = new Trial(102); near.Opponents[0].PositionX = 10;
            near.Fight.ArenaBattle.AdvanceArenaTo(30); Require(near.Flight.IsFlying, "minimum travel");
            near.Fight.ArenaBattle.AdvanceArenaTo(31); Require(near.Damage.Count == 1, "minimum travel contact");
            var choices = new HashSet<int>();
            for (uint seed = 1; seed <= 8; seed++)
            {
                var t = new Trial(5472, seed: seed);
                t.Opponents[1].PositionX = 450;
                t.Opponents[2].PositionX = 250;
                t.Fight.ArenaBattle.AdvanceArenaTo(26);
                Require(t.Flight.Target != t.Opponents[1], "out-of-range healer selected");
                choices.Add(t.Flight.Target.UnitId);
            }
            Require(choices.Count == 2, "random fallback");
        }

        static void CheckArchive()
        {
            var left = Party(Hero(10,2),Hero(547,2),Hero(660,2));
            var right = Party(Hero(4,4),Hero(2,7),Hero(45,1));
            string[] initial = {
                "5f03d808de7ea6cce27f53741197816042db101be4fe9345f3b1be73486c0c8e",
                "5f03d808de7ea6cce27f53741197816042db101be4fe9345f3b1be73486c0c8e",
                "45f0572887e6b3140cdb4c89e609804022e05cee32566b493657decf78108ae7",
                "2c3550513c88ca3de3a68e03cf109d3a92dd0ceed6ab829c38c33c8f13951696"
            };
            for (int v = 0; v < initial.Length; v++)
            {
                var s = global::BattleArena.Combat.ArenaBattle.CreateArena(FighterCatalog.Load(), left, right, 5472, 90, 6, v);
                Require(s.ArenaBattle.ArenaStateHash() == initial[v], "archived initial v" + v);
                Require(!s.Heroes.Take(2).SelectMany(f => f.AutomaticAbilities).Any(a => a.SkillId == 102 || a.SkillId == 5472),
                    "archived roster gained new abilities");
                bool emitted = false;
                s.EventRaised += e => emitted |= e.SkillId == 102 || e.SkillId == 5472;
                s.ArenaBattle.AdvanceArenaTo(360);
                Require(!emitted, "archived rules applied projectile");
            }
        }

        static void Require(bool value, string message)
        {
            if (!value) throw new InvalidOperationException("Projectile verification: " + message);
        }
    }
}
#endif
