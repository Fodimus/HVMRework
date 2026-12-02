#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Linq;
using BattleArena.Combat;
using UnityEngine;

namespace BattleArena.Verification
{
    public static class CombatPhysicalAuraCheck
    {
        static ArenaMember Member(int unit, int rank = 7, int level = 42, int skill = 0, int trained = 0) =>
            new ArenaMember { UnitId = unit, Rank = rank, Level = level, Stars = 1, Skills = skill == 0
                ? Array.Empty<ArenaSkillLevel>() : new[] { new ArenaSkillLevel { SkillId = skill, Level = trained } } };

        static ArenaParty Party(params ArenaMember[] members) => new ArenaParty { Members = members };

        public static void Run()
        {
            var catalog = FighterCatalog.Load();
            var raven = Party(Member(4, 1));
            foreach (int unit in new[] { 2, 31, 32, 34, 100004 })
            {
                int id = unit * 10 + 4;
                BattleFighter Source(ArenaMember member) =>
                    global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, Party(member), raven, 24).Heroes[0];
                var learned = Source(Member(unit, 7, 41));
                Require(learned.TryGetAbility(id, out var aura) && aura.Level == 41 &&
                    aura.Number("base_value") == 164 && learned.PhysicalAttackAuraBonus == 164, "rank 7 / level 41: " + id);
                Require(Source(Member(unit, 6, 42, id, 42)).PhysicalAttackAuraBonus == 0 &&
                    Source(Member(unit, 7, 40)).PhysicalAttackAuraBonus == 0 &&
                    Source(Member(unit, 7, 42, id, 0)).PhysicalAttackAuraBonus == 0, "rank, level or untrained gate: " + id);
            }

            ArenaParty Left(int arrow, int wolf) => Party(Member(4, 1), Member(2, skill: 24, trained: arrow),
                Member(31, skill: 314, trained: wolf));
            var opponent = Party(Member(1, 1), Member(34, skill: 344, trained: 41));
            BattleSession Duel(int arrow, int wolf) =>
                global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, Left(arrow, wolf), opponent, 24, healthMultiplier: 5);
            var off = Duel(0, 0);
            var both = Duel(41, 42);
            Require(both.Heroes.All(f => f.PhysicalAttackAuraBonus == 332) &&
                both.Enemies.All(f => f.PhysicalAttackAuraBonus == 164), "overlap, self and opposing sides");
            var receiver = both.Heroes[0];
            float original = off.Heroes[0].GetAttribute("PHYSICAL_DAMAGE");
            for (int i = 0; i < 5; i++)
                Require(Close(receiver.GetAttribute("PHYSICAL_DAMAGE"), original + 332) &&
                    Close(receiver.GetAttribute("MAGIC_STRENGTH"), off.Heroes[0].GetAttribute("MAGIC_STRENGTH")), "repeated attribute read");
            float lightHit = FirstBasic(off, original);
            float heavyHit = FirstBasic(both, original + 332);
            Require(heavyHit > lightHit, "actual physical hit with two sources");
            // Change allegiance mid-tick; the recipient and the source follow the current combat side.
            both.Heroes[1].CharmRemaining = 2;
            Require(receiver.PhysicalAttackAuraBonus == 168 && both.Heroes[1].PhysicalAttackAuraBonus == 328 &&
                both.Enemies[0].PhysicalAttackAuraBonus == 328, "charmed source");
            both.Heroes[1].CharmRemaining = 0;
            KillSource(both);
            CheckSummons(catalog);
            CheckReplays(catalog);
            Debug.Log($"PHYSICAL_AURAS sources=5 rank=7 firstLevel=41 twoSources=332 actualBasic={lightHit}/{heavyHit}");
        }

        static float FirstBasic(BattleSession session, float independentAttack)
        {
            var actor = session.Heroes[0];
            var victim = session.Enemies[0];
            foreach (var unit in session.Heroes.Concat(session.Enemies)) unit.StunRemaining = 100;
            actor.StunRemaining = actor.GlobalTimer = actor.AttackTimer = 0;
            actor.PositionX = actor.PositionY = victim.PositionY = 0;
            victim.PositionX = 10;
            session.Enemies[1].PositionX = 1000;
            float hit = 0;
            session.EventRaised += e =>
            {
                if (e.Kind == BattleEventKind.Damage && e.Actor == actor && e.Target == victim && e.SkillId == 41) hit = e.Amount;
            };
            for (int i = 1; i <= 120 && hit == 0; i++) session.ArenaBattle.AdvanceArenaTo(i);
            float defense = Math.Max(0, victim.GetAttribute("PHYSICAL_ARMOR") - actor.GetAttribute("PHYSICAL_ARMOR_PENETRATION"));
            Require(hit == Math.Round(independentAttack * 100 / (100 + defense)) && hit > 0, "observed Raven basic versus predicted damage");
            return hit;
        }

        static void KillSource(BattleSession session)
        {
            var attacker = session.Enemies[0];
            var dying = session.Heroes[1];
            var recipient = session.Heroes[0];
            foreach (var unit in session.Heroes) { unit.PositionX = 2000; unit.PositionY = 0; unit.StunRemaining = 100; }
            attacker.PositionX = attacker.PositionY = dying.PositionY = 0;
            dying.PositionX = 10;
            dying.Health = 1;
            attacker.StunRemaining = attacker.AttackTimer = attacker.GlobalTimer = 0;
            bool removedWithinImpact = false;
            session.EventRaised += e =>
            {
                if (e.Kind == BattleEventKind.Damage && e.Target == dying && !dying.IsAlive)
                    removedWithinImpact = recipient.PhysicalAttackAuraBonus == 168 && dying.PhysicalAttackAuraBonus == 0;
            };
            session.ArenaBattle.AdvanceArenaTo(session.ArenaBattle.CurrentTick + 120);
            Require(removedWithinImpact && recipient.PhysicalAttackAuraBonus == 168, "lethal damage immediately removed one source");
        }

        static void CheckSummons(FighterCatalog catalog)
        {
            ArenaParty PartyWithKing(int strength) => Party(Member(518, 2, 42, 5182, 21), Member(2, 7, 42, 24, strength));
            var match = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, PartyWithKing(41), PartyWithKing(42), 314, healthMultiplier: 10);
            foreach (var unit in match.Heroes.Concat(match.Enemies))
            {
                unit.PositionX = (unit.IsEnemy ? 1 : -1) * (unit.UnitId == 518 ? 80 : 600);
                unit.PositionY = unit.GlobalTimer = 0;
                unit.AttackTimer = 100;
                if (unit.UnitId != 518) unit.StunRemaining = 100;
                foreach (var ability in unit.AutomaticAbilities) ability.CooldownRemaining = ability.SkillId == 5182 ? 0 : 100;
            }
            int born = 0;
            match.EventRaised += e =>
            {
                if (e.Kind != BattleEventKind.Summoned) return;
                Require(e.Target.UnitId == 1013 && e.Target.PhysicalAttackAuraBonus == (e.Actor.IsEnemy ? 168 : 164),
                    "summon did not receive its side's aura on creation");
                born++;
            };
            match.ArenaBattle.AdvanceArenaTo(30);
            Require(born == 4, "two summoned allies per side");
            match.Heroes[1].Health = 0;
            Require(match.Heroes.Where(f => f.IsSummon).All(f => f.PhysicalAttackAuraBonus == 0) &&
                match.Enemies.Where(f => f.IsSummon).All(f => f.PhysicalAttackAuraBonus == 168), "live summon follows aura loss");
        }

        static void CheckReplays(FighterCatalog catalog)
        {
            var party = Party(Member(2, 7, 42, 24, 41));
            BattleSession Versus(int version) => global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, party, party, 24, rulesVersion: version);
            var old = Versus(0);
            var current = Versus(1);
            var restored = Versus(1);
            // Golden initial digest from the independent, pre-physical-aura executable.
            Require(old.ArenaBattle.ArenaStateHash() == "174d8cd3dae05f62b53c03648d311670583c59ae07c816496bbe0034eacc70e8" &&
                !old.Heroes[0].TryGetAbility(24, out _) && old.Heroes[0].PhysicalAttackAuraBonus == 0, "original rules digest and registration");
            Require(current.ArenaBattle.ArenaStateHash() != old.ArenaBattle.ArenaStateHash() && current.Enemies[0].PhysicalAttackAuraBonus == 164,
                "versioned mirror match");
            for (int tick = 1; tick <= 120; tick++) current.ArenaBattle.AdvanceArenaTo(tick);
            restored.ArenaBattle.AdvanceArenaTo(120);
            old.ArenaBattle.AdvanceArenaTo(120);
            Require(current.ArenaBattle.ArenaStateHash() == restored.ArenaBattle.ArenaStateHash() && current.Heroes[0].Health < old.Heroes[0].Health,
                "changed hits, identical restored version-one replay");
        }

        static bool Close(float a, float b) => Math.Abs(a - b) < .002f;
        static void Require(bool ok, string message)
        {
            if (!ok) throw new InvalidOperationException("Physical attack aura verification: " + message);
        }
    }
}
#endif
