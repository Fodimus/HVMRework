using System;
using UnityEditor;
using UnityEngine;

namespace BattleArena.Combat.Editor
{
    public static class ArenaCombatVerification
    {
        [MenuItem("Tools/Battle Arena/Verify arena combat")]
        public static void Run()
        {
            var catalog = FighterCatalog.Load();
            var fighter = new ArenaMember
            {
                UnitId = 1, Level = 15, Rank = 2, Stars = 3, Equipment = new[] { 101, 106 },
                Skills = new[] { new ArenaSkillLevel { SkillId = 10, Level = 4 } }
            };
            var party = new ArenaParty { Members = new[] { fighter } };
            string savedParty = JsonUtility.ToJson(party);
            var partialBond=JsonUtility.FromJson<ArenaParty>(savedParty);
            partialBond.Members[0].PetBond=new ArenaPetBond {Level=1};
            bool invalidBondRejected=false;
            try { global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,partialBond,party,12479u); }
            catch (ArgumentException) { invalidBondRejected=true; }
            Require(invalidBondRejected,"partly populated pet bond accepted as an empty slot");
            var a = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, party, party, 12479u, 90, 2);
            var b = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, party, party, 12479u, 90, 2);
            var normal = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, party, party, 12479u);
            Require(a.ArenaBattle.ArenaStateHash() != normal.ArenaBattle.ArenaStateHash() &&
                Math.Abs(a.Heroes[0].MaxHealth - 2 * normal.Heroes[0].MaxHealth) <= 1, "training health multiplier");
            Require(a.Heroes[0].MaxHealth == a.Enemies[0].MaxHealth &&
                a.Heroes[0].GetAttribute("PHYSICAL_DAMAGE") == a.Enemies[0].GetAttribute("PHYSICAL_DAMAGE") &&
                a.Enemies[0].TryGetAbility(10, out var rightAbility) && rightAbility.Level == 4 &&
                a.Enemies[0].TryGetAbility(13, out _), "right hero snapshot, gear and rank unlock");
            string initial = a.ArenaBattle.ArenaStateHash();
            fighter.Skills[0].Level++;
            fighter.Equipment[0] = 0;
            Require(initial == a.ArenaBattle.ArenaStateHash() && initial == b.ArenaBattle.ArenaStateHash(), "snapshot is independent from caller");

            a.Tick(1f);
            b.ArenaBattle.AdvanceArenaTo(30);
            Require(a.ArenaBattle.CurrentTick == 30 && a.ArenaBattle.ArenaStateHash() == b.ArenaBattle.ArenaStateHash(), "time and lockstep agree");
            int rightCasts = 0, leftCasts = 0, finished = 0;
            a.EventRaised += e =>
            {
                if (e.Kind == BattleEventKind.Finished) finished++;
                if (e.Kind == BattleEventKind.Ultimate)
                {
                    if (e.Actor.IsEnemy) rightCasts++;
                    else leftCasts++;
                }
            };
            while (a.Status == BattleStatus.Running && a.ArenaBattle.CurrentTick < 2400 &&
                   !(a.Heroes[0].CanUseUltimate && a.Enemies[0].CanUseUltimate))
                a.ArenaBattle.AdvanceArenaTo(a.ArenaBattle.CurrentTick + 1);
            b.ArenaBattle.AdvanceArenaTo(a.ArenaBattle.CurrentTick);
            Require(a.Heroes[0].CanUseUltimate && a.Enemies[0].CanUseUltimate && leftCasts == 0 && rightCasts == 0,
                "human fighters wait for manual input on both sides");
            long tick = a.ArenaBattle.CurrentTick + 1;
            Require(a.ArenaBattle.QueueArenaUltimate(tick, 1, 1) && a.ArenaBattle.QueueArenaUltimate(tick, 0, 1) &&
                b.ArenaBattle.QueueArenaUltimate(tick, 0, 1) && b.ArenaBattle.QueueArenaUltimate(tick, 1, 1), "same-id cross-team commands");
            Require(!a.ArenaBattle.QueueArenaUltimate(tick, 1, 1) && !a.ArenaBattle.QueueArenaUltimate(tick - 1, 1, 1), "duplicate and late command");
            a.ArenaBattle.AdvanceArenaTo(tick);
            b.ArenaBattle.AdvanceArenaTo(tick);
            Require(rightCasts == 1 && leftCasts == 1 && a.ArenaBattle.ArenaStateHash() == b.ArenaBattle.ArenaStateHash(),
                "reversed delivery and manual second-player ultimate");
            var recovered = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, JsonUtility.FromJson<ArenaParty>(savedParty),
                JsonUtility.FromJson<ArenaParty>(savedParty), 12479u, 90, 2);
            recovered.ArenaBattle.QueueArenaUltimate(tick, 1, 1);
            recovered.ArenaBattle.QueueArenaUltimate(tick, 0, 1);
            recovered.ArenaBattle.AdvanceArenaTo(tick);
            Require(recovered.Status == BattleStatus.Running && recovered.ArenaBattle.ArenaStateHash() == a.ArenaBattle.ArenaStateHash()
                && !recovered.ArenaBattle.QueueArenaUltimate(tick, 0, 1), "fresh session resumes the last confirmed active tick");
            for (int i = 0; i < 100 && a.Status == BattleStatus.Running; i++) a.Tick(1f);
            b.ArenaBattle.AdvanceArenaTo(2700);
            recovered.ArenaBattle.AdvanceArenaTo(2700);
            Require(a.ArenaBattle.CurrentTick == b.ArenaBattle.CurrentTick && a.ArenaBattle.ArenaStateHash() == b.ArenaBattle.ArenaStateHash() && finished == 1,
                "final state independent of frame batching");
            Require(recovered.ArenaBattle.ArenaResult == b.ArenaBattle.ArenaResult && recovered.ArenaBattle.CurrentTick == b.ArenaBattle.CurrentTick &&
                recovered.ArenaBattle.ArenaStateHash() == b.ArenaBattle.ArenaStateHash(), "terminal state after a mid-match restart");

            var weak = Party(1, 1, 1, false);
            var strong = Party(1, 30, 5, true);
            var leftWins = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, strong, weak, 8u);
            var rightWins = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, weak, strong, 8u);
            leftWins.ArenaBattle.AdvanceArenaTo(2700);
            rightWins.ArenaBattle.AdvanceArenaTo(2700);
            Require(leftWins.ArenaBattle.ArenaResult == ArenaBattleResult.LeftVictory &&
                rightWins.ArenaBattle.ArenaResult == ArenaBattleResult.RightVictory, "winning side flips with the stronger party");

            var bots = Party(1, 12, 3, true);
            var duel = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, bots, bots, 17u, 90, 2);
            int botLeft = 0, botRight = 0;
            duel.EventRaised += e =>
            {
                if (e.Kind != BattleEventKind.Ultimate) return;
                if (e.Actor.IsEnemy) botRight++; else botLeft++;
            };
            Require(!duel.ArenaBattle.QueueArenaUltimate(1, 0, 1), "bot rejects manual command");
            duel.ArenaBattle.AdvanceArenaTo(2700);
            Require(botLeft > 0 && botRight > 0 && duel.ArenaBattle.ArenaResult == ArenaBattleResult.Draw,
                "mirror bots use ultimates and finish symmetrically");

            var timeout = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, weak, weak, 3u, 1);
            timeout.ArenaBattle.AdvanceArenaTo(1000);
            Require(timeout.ArenaBattle.CurrentTick == 30 && timeout.ArenaBattle.ArenaResult == ArenaBattleResult.Draw &&
                timeout.Heroes[0].IsAlive && timeout.Enemies[0].IsAlive, "technical draw at time limit");
            CheckTeamReplay(catalog);
            Debug.Log("Arena combat verified for both players, bots, draws and deterministic lockstep.");
        }

        private static void CheckTeamReplay(FighterCatalog catalog)
        {
            var party = new ArenaParty { IsBot = true, Members = new[]
            {
                new ArenaMember { UnitId = 2, Level = 36, Rank = 4, Stars = 2 },
                new ArenaMember { UnitId = 45, Level = 36, Rank = 4, Stars = 3 },
                new ArenaMember { UnitId = 1, Level = 36, Rank = 4, Stars = 2 }
            }};
            var a = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, party, party, 0u);
            var b = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, party, party, 0u);
            for (int i = 0; i < party.Members.Length; i++)
                Require(a.Heroes[i].PositionX == -a.Enemies[i].PositionX &&
                    a.Heroes[i].PositionY == a.Enemies[i].PositionY, "mirrored multi-row formation");
            for (int i = 1; i <= 90 && a.Status == BattleStatus.Running; i++)
            {
                for (int frame = 0; frame < 64; frame++)
                {
                    a.Tick(1f / 64);
                    foreach (var hero in a.Heroes) _ = hero.CanUseUltimate;
                }
                b.ArenaBattle.AdvanceArenaTo(i * 30);
                Require(a.ArenaBattle.CurrentTick == b.ArenaBattle.CurrentTick && a.ArenaBattle.ArenaStateHash() == b.ArenaBattle.ArenaStateHash(),
                    "multi-hero replay diverged at second " + i);
            }
        }

        private static ArenaParty Party(int unitId, int level, int stars, bool bot) => new ArenaParty
        {
            IsBot = bot,
            Members = new[] { new ArenaMember { UnitId = unitId, Level = level, Stars = stars } }
        };

        private static void Require(bool condition, string step)
        {
            if (!condition) throw new InvalidOperationException("Arena verification failed: " + step);
        }
    }
}
