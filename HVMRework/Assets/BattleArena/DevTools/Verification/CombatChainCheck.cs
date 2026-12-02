#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using UnityEngine;

namespace BattleArena.Verification
{
    public static class CombatChainCheck
    {
        const int Merlin = 516, Beam = 5163;
        static readonly int[] EnemyIds = { 1, 2, 4, 45 };

        public static void Run()
        {
            var campaign = new CheckFight();
            campaign.To(55);
            campaign.Expect(1, 2, 3);

            foreach (bool right in new[] { false, true })
            {
                var arena = new CheckFight(arena: true, right: right);
                var replay = new CheckFight(arena: true, right: right);
                for (int tick = 1; tick <= 55; tick++)
                {
                    arena.To(tick);
                    replay.To(tick);
                    Require(arena.Session.ArenaBattle.ArenaStateHash() == replay.Session.ArenaBattle.ArenaStateHash(), "replay at tick " + tick);
                }
                arena.Expect(1, 2, 3);
            }

            var tie = new CheckFight();
            tie.Place(100, 390, 390, 1100);
            tie.To(55);
            tie.Expect(1, 2, 3);

            var move = new CheckFight();
            move.Place(100, 380, 430, 1700);
            move.Targets[0].Health = 1;
            move.To(20);
            Require(!move.Targets[0].IsAlive, "first hit killed the launch target");
            move.Targets[1].PositionX = 1000;
            move.To(55);
            move.Expect(1, 3);

            var lost = new CheckFight();
            lost.To(10);
            lost.Targets[0].Health = 0;
            lost.To(55);
            lost.Expect();

            var waves = new CheckFight(twoWaves: true);
            waves.Targets[0].Health = 1;
            waves.To(55);
            waves.Expect(1);
            Require(waves.Session.WaveNumber == 2 && waves.Session.Enemies.All(e => e.Health == e.MaxHealth),
                "queued jumps entered the next campaign wave");

            foreach (bool lethal in new[] { false, true })
            {
                var interrupt = new CheckFight(arena: true);
                interrupt.Caster.StunRemaining = 4.5f / BattleSession.ArenaTicksPerSecond;
                if (lethal) interrupt.Caster.Health = 1;
                var thunder = interrupt.Targets[0];
                thunder.StunRemaining = thunder.UltimateTimer = 0;
                thunder.Energy = thunder.MaxEnergy;
                Require(interrupt.Session.ArenaBattle.QueueArenaUltimate(1, 1, thunder.UnitId), "queue Thunder interrupt");
                interrupt.To(55);
                interrupt.Expect(1);
                Require(lethal ? !interrupt.Caster.IsAlive : interrupt.Caster.StunRemaining > 0,
                    "caster death or actual interrupt");
            }

            // At this checkpoint identical visible fighters have different last contact positions.
            var original = new CheckFight(arena: true);
            var displaced = new CheckFight(arena: true);
            displaced.Place(110, 450, 780, 1400);
            original.To(20);
            displaced.To(20);
            displaced.Targets[0].PositionX = original.Targets[0].PositionX;
            Require(original.Session.ArenaBattle.ArenaStateHash() != displaced.Session.ArenaBattle.ArenaStateHash(),
                "queued path origin omitted from the arena hash");
        }

        sealed class CheckFight
        {
            public readonly BattleSession Session;
            public readonly BattleFighter Caster;
            public readonly IReadOnlyList<BattleFighter> Targets;
            readonly List<int> hits = new List<int>();
            readonly List<long> times = new List<long>();
            readonly bool right;
            long cast = -1;

            public CheckFight(bool arena = false, bool right = false, bool twoWaves = false)
            {
                this.right = right;
                var catalog = FighterCatalog.Load();
                var allies = new[] { Merlin, 8 };
                if (arena)
                {
                    ArenaParty Party(int[] ids) => new ArenaParty { Members = ids.Select(id => new ArenaMember
                    {
                        UnitId = id, Level = 32, Rank = 4, Stars = 3,
                        Skills = id == 1 ? new[] { new ArenaSkillLevel { SkillId = 10, Level = 32 } } : Array.Empty<ArenaSkillLevel>()
                    }).ToArray() };
                    Session = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, Party(right ? EnemyIds : allies), Party(right ? allies : EnemyIds),
                        5163, 90, 30);
                }
                else
                {
                    CampaignWave Wave(int id, int[] units) => new CampaignWave
                    {
                        Id = id, Enemies = units.Select((unit, i) => new CampaignEnemy
                        {
                            UnitId = unit, Slot = i + 1, Level = 32, Stars = 3, HealthMultiplier = 30, DamageMultiplier = 1
                        }).ToArray()
                    };
                    var stage = new CampaignStage
                    {
                        Id = 5163, TimeoutSeconds = 90, EnergyGainMultiplier = 1,
                        Waves = twoWaves ? new[] { Wave(1, new[] { 1 }), Wave(2, EnemyIds) } : new[] { Wave(1, EnemyIds) }
                    };
                    Session = new BattleSession(catalog, CampaignCatalog.Load(), stage, allies, _ => 32,
                        _ => Array.Empty<int>(), _ => 4, null, _ => 3);
                }
                var friends = right ? Session.Enemies : Session.Heroes;
                Targets = right ? Session.Heroes : Session.Enemies;
                Caster = friends[0];
                foreach (var f in friends.Concat(Targets))
                {
                    f.AttackTimer = f.GlobalTimer = f.StunRemaining = 80;
                    f.PositionY = 0;
                }
                friends[1].PositionX = right ? 600 : -600;
                Caster.PositionX = Caster.GlobalTimer = Caster.StunRemaining = 0;
                var ability = Caster.AutomaticAbilities.Single(s => s.SkillId == Beam);
                Require(ability.Level == 21 && ability.Number("chain_jumps") == 3 && ability.Number("chain_gap") == .2f,
                    "public skill configuration");
                foreach (var other in Caster.AutomaticAbilities) other.CooldownRemaining = 80;
                ability.CooldownRemaining = 0;
                Place(100, 450, 780, 1400);
                Session.EventRaised += e =>
                {
                    if (e.SkillId != Beam || e.Actor != Caster) return;
                    if (e.Kind == BattleEventKind.Attack) { Require(cast == -1, "unexpected recast"); cast = Session.ArenaBattle.CurrentTick; }
                    if (e.Kind != BattleEventKind.Damage) return;
                    var origin = hits.Count == 0 ? Caster : Targets[hits[hits.Count - 1] - 1];
                    Require(e.BeamOrigin == origin, "incorrect visual source for this ricochet");
                    hits.Add(e.Target.Slot);
                    times.Add(Session.ArenaBattle.CurrentTick - cast);
                    float power = 209.9f + .45f * Caster.GetAttribute("MAGIC_STRENGTH");
                    float resist = Mathf.Max(0, e.Target.GetAttribute("MAGIC_RESISTANCE") - Caster.GetAttribute("IGNORE_MAGIC_RESISTANCE"));
                    float expected = Mathf.Max(1, Mathf.Round(power * 100 / (100 + resist)));
                    Require(e.Target.IsEnemy != Caster.IsEnemy && (e.Target.Health == 0 || e.Amount == expected),
                        "per-link magic damage or side");
                };
            }

            public void Place(params float[] xs)
            {
                for (int i = 0; i < Targets.Count; i++) Targets[i].PositionX = right ? -xs[i] : xs[i];
            }

            public void To(int tick)
            {
                while (Session.ArenaBattle.CurrentTick < tick && Session.Status == BattleStatus.Running)
                    Session.Tick(1f / BattleSession.ArenaTicksPerSecond);
            }

            public void Expect(params int[] slots)
            {
                Require(cast >= 0 && hits.SequenceEqual(slots) &&
                    times.SequenceEqual(slots.Select((_, i) => 18L + 6L * i)), "targets [" +
                    string.Join(",", hits) + "] / relative ticks [" + string.Join(",", times) + "]");
            }
        }

        static void Require(bool passed, string detail)
        {
            if (!passed) throw new InvalidOperationException("Merlin's Light Beam: " + detail);
        }
    }
}
#endif
