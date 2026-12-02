#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;

namespace BattleArena.Verification
{
    public static class CombatSummonCheck
    {
        const int King = 518, Summon = 5182, Skeleton = 1013, Strike = 100013;

        public static void Run()
        {
            var catalog = FighterCatalog.Load();
            var cam = CampaignCatalog.Load();
            var waves = new CampaignStage { Id = 39, EnergyGainMultiplier = 1, TimeoutSeconds = 60,
                Waves = new[] { Wave(1), Wave(2) } };
            BattleSession Campaign(int rank) => new BattleSession(catalog, cam, waves, new[] { King, 8 },
                _ => 32, _ => Array.Empty<int>(), _ => rank, (_, skill) => skill == Summon ? 21 : -1);
            Require(!Campaign(1).Heroes[0].TryGetAbility(Summon, out _), "rank gate");
            var plain = Campaign(2);
            Configure(plain);
            var raised = new List<BattleFighter>();
            long cast = -1;
            plain.EventRaised += e =>
            {
                if (e.SkillId == Summon && e.Kind == BattleEventKind.Attack) cast = plain.ArenaBattle.CurrentTick;
                if (e.Kind == BattleEventKind.Summoned)
                {
                    Require(plain.ArenaBattle.CurrentTick == cast + 26 && e.Target.Summoner == plain.Heroes[0], "cast marker and owner");
                    raised.Add(e.Target);
                }
            };
            plain.Tick(1);
            Require(raised.Count == 2 && raised.All(f => f.UnitId == Skeleton && f.Level == 21 && !f.CanUseUltimate),
                "two level-scaled combatants");
            Require(!plain.TryUseUltimate(Skeleton), "summon accepted a player command");
            Require(cam.TryGetRankStats(Skeleton, 21, out var rankStats) &&
                raised.All(f => f.MaxHealth == Math.Round(rankStats.Hp)), "public monster stats");
            plain.Enemies[0].Health = 0;
            plain.Tick(1f / 30);
            Require(plain.WaveNumber == 2 && raised.All(f => !f.IsAlive) && plain.Heroes.All(f => !f.IsSummon),
                "wave cleanup");

            var arena = Versus(catalog, true);
            var replay = Versus(catalog, true);
            var old = new Dictionary<BattleFighter, int>();
            var hits = new HashSet<bool>();
            var owners = new HashSet<bool>();
            arena.EventRaised += e =>
            {
                if (e.Kind == BattleEventKind.Summoned)
                {
                    owners.Add(e.Actor.IsEnemy);
                    Require(e.Target.Level == (e.Actor.IsEnemy ? 22 : 21) && !old.ContainsKey(e.Target), "mirrored owner and level");
                    old.Add(e.Target, e.Target.Slot);
                }
                if (e.Kind == BattleEventKind.Damage && e.SkillId == Strike)
                {
                    Require(e.Actor.IsSummon && e.Actor.IsEnemy != e.Target.IsEnemy && e.Amount > 0, "skeleton attack");
                    hits.Add(e.Actor.IsEnemy);
                }
            };
            for (int tick = 1; tick <= 330; tick++)
            {
                arena.ArenaBattle.AdvanceArenaTo(tick);
                replay.Tick(1f / 30);
                if (tick == 27 || tick % 30 == 0)
                    Require(arena.ArenaBattle.ArenaStateHash() == replay.ArenaBattle.ArenaStateHash(), "lockstep during births and replacements");
                Require(arena.Heroes.Count(f => f.IsSummon) <= 2 && arena.Enemies.Count(f => f.IsSummon) <= 2,
                    "more than one pair survived per owner");
            }
            Require(old.Count >= 8 && old.Values.Distinct().Count() == old.Count && owners.Count == 2 && hits.Count == 2,
                "both sides actually summoned, attacked and replaced their initial pair");
            Require(!arena.ArenaBattle.QueueArenaUltimate(arena.ArenaBattle.CurrentTick + 1, 1, Skeleton), "arena accepted summon input");

            var death = Versus(catalog, false);
            death.ArenaBattle.AdvanceArenaTo(30);
            var owner = death.Heroes[0];
            var pair = death.Heroes.Where(f => f.IsSummon).ToArray();
            var thunder = death.Enemies[0];
            bool receivedDebitedHp = false, killed = false;
            death.EventRaised += e =>
            {
                if (e.Kind == BattleEventKind.Damage && e.SkillId == 10 && e.Target == pair[0] && e.Amount == 1)
                    receivedDebitedHp = true;
                if (e.Kind == BattleEventKind.Death && e.Target == pair[0]) killed = true;
            };
            void ThunderStrike(BattleFighter victim)
            {
                foreach (var f in death.Heroes) { f.PositionX = 1000; f.PositionY = 0; }
                victim.PositionX = 20;
                victim.Health = 1;
                thunder.PositionX = thunder.PositionY = thunder.StunRemaining = thunder.UltimateTimer = 0;
                thunder.Energy = thunder.MaxEnergy;
                Require(death.ArenaBattle.QueueArenaUltimate(death.ArenaBattle.CurrentTick + 1, 1, thunder.UnitId), "Thunder input");
                death.ArenaBattle.AdvanceArenaTo(death.ArenaBattle.CurrentTick + 27);
            }
            ThunderStrike(pair[0]);
            Require(receivedDebitedHp && killed && !death.Heroes.Contains(pair[0]) && death.Heroes.Contains(pair[1]),
                "incoming damage/death/removal of an individual skeleton");
            ThunderStrike(owner);
            Require(!owner.IsAlive && !pair[1].IsAlive && death.Heroes.All(f => !f.IsSummon), "owner death");

            var timeout = Versus(catalog, true, 2);
            timeout.ArenaBattle.AdvanceArenaTo(30);
            Require(timeout.Heroes.Count(f => f.IsSummon) == 2, "summons before timeout");
            timeout.ArenaBattle.AdvanceArenaTo(60);
            Require(timeout.Status == BattleStatus.Draw && timeout.Heroes.Concat(timeout.Enemies).All(f => !f.IsSummon),
                "timeout cleanup");
        }

        static CampaignWave Wave(int id) => new CampaignWave { Id = id, Enemies = new[] {
            new CampaignEnemy { UnitId = 2, Slot = 1, Level = 32, Stars = 1, HealthMultiplier = 20, DamageMultiplier = 1 } } };

        static BattleSession Versus(FighterCatalog catalog, bool bothSummon, int seconds = 30)
        {
            ArenaParty Party(int id, int skillLevel) => new ArenaParty { Members = new[] {
                new ArenaMember { UnitId = id, Level = 32, Stars = 3, Rank = 4, Skills = new[] {
                    new ArenaSkillLevel { SkillId = id == King ? Summon : 10, Level = skillLevel } } },
                new ArenaMember { UnitId = 8, Level = 32, Stars = 1, Rank = 1 } } };
            var combat = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, Party(King, 21), Party(bothSummon ? King : 1, 22), 5182, seconds, 30);
            Configure(combat);
            return combat;
        }

        static void Configure(BattleSession session)
        {
            foreach (var f in session.Heroes.Concat(session.Enemies))
            {
                f.PositionX = (f.IsEnemy ? 1 : -1) * (f.Slot == 1 ? 80 : 600);
                f.PositionY = 0;
                f.AttackTimer = 100;
                if (f.UnitId != King) { f.StunRemaining = 100; continue; }
                f.GlobalTimer = 0;
                foreach (var skill in f.AutomaticAbilities) skill.CooldownRemaining = skill.SkillId == Summon ? 0 : 100;
            }
        }

        static void Require(bool ok, string reason)
        {
            if (!ok) throw new InvalidOperationException("Ice skeleton verification: " + reason);
        }
    }
}
#endif
