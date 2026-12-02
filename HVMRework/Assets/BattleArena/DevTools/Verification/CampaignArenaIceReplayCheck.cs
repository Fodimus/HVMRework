#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using BattleArena.Combat;
using BattleArena.Online;
using UnityEngine;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        IEnumerator ArenaIceReplayScenario()
        {
            Application.runInBackground = true;
            var proof = JsonUtility.FromJson<ArenaProof>(File.ReadAllText(Path.Combine(folder, "arena-result.json")));
            string peerFile = Path.Combine(Directory.GetParent(folder).FullName, "arena-match-results",
                proof.matchId, "seat-" + (1 - proof.seat) + ".json");
            var peer = JsonUtility.FromJson<ArenaProof>(File.ReadAllText(peerFile));
            Require(proof.verificationProfile == Path.GetFileName(folder) && peer.verificationProfile != proof.verificationProfile &&
                peer.seat == 1 - proof.seat && peer.turn == proof.turn && peer.matchId == proof.matchId &&
                peer.stateHash == proof.stateHash && peer.winnerSeat == proof.winnerSeat, "The two original Windows receipts disagree.");

            yield return AwaitButton("Arena");
            Click("Arena");
            yield return AwaitButton("ArenaPrevious");
            Click("ArenaPrevious");
            yield return AwaitButton("ArenaReturn");
            var original = FindFirstObjectByType<CampaignGame>()?.battle;
            Require(original != null && original.IsArena && original.ArenaResult != ArenaBattleResult.Running &&
                original.ArenaStateHash() == proof.stateHash, "Opening the saved online encounter gave a different result.");
            yield return new WaitForEndOfFrame();
            Capture("ice-arena-reopened.png");

            NetworkArenaMatch packet;
            using (var client = new LocalGuildClient(folder, BattleArena.Infrastructure.ServiceConnections.Local()))
            {
                var read = client.ArenaMatch(proof.matchId, 0);
                yield return ArenaWait(() => read.IsCompleted, 12);
                Require(read.IsCompleted, "Timed out reading the committed match.");
                packet = read.GetAwaiter().GetResult();
            }
            Require(packet.id == proof.matchId && packet.status == "finished" && packet.reason == "consensus" &&
                packet.winnerSeat == proof.winnerSeat && packet.completedTurn == proof.turn &&
                packet.players.Length == 2 && packet.players.All(p => p.heroes.Length == 5 && p.heroes.Count(h => h.unitId == 518) == 1) &&
                packet.events.Length == 2 * proof.turn, "The two squads or the authoritative journal are incomplete.");

            var battle = BattleSession.CreateArena(FighterCatalog.Load(), packet.players[0].ToParty(),
                packet.players[1].ToParty(), (uint)packet.seed, 90, rulesVersion: packet.RulesVersion);
            var living = new HashSet<BattleFighter>();
            var levels = new HashSet<int>();
            var hitSides = new HashSet<bool>();
            int spawned = 0, removed = 0, hits = 0;
            var ticks = new List<string> { "tick\tevent\tside\tactorSlot\ttargetSlot\tvalue" };
            battle.EventRaised += e =>
            {
                if (e.Kind == BattleEventKind.Summoned || e.Kind == BattleEventKind.Despawned)
                {
                    Require(e.SkillId == 5182 && e.Actor.UnitId == 518 && e.Target.UnitId == 1013 &&
                        e.Actor.IsEnemy == e.Target.IsEnemy && e.Target.Summoner == e.Actor, "Wrong summon identity or side.");
                    if (e.Kind == BattleEventKind.Summoned)
                    {
                        int side = e.Actor.IsEnemy ? 1 : 0;
                        int level = packet.players[side].heroes.Single(h => h.unitId == 518).skills.Single(s => s.skillId == 5182).level;
                        Require(e.Target.Level == level && living.Add(e.Target), "Wrong summon level or duplicate birth.");
                        levels.Add(level);
                        spawned++;
                    }
                    else { Require(living.Remove(e.Target), "Unmatched despawn."); removed++; }
                }
                else if (e.Kind == BattleEventKind.Damage && e.SkillId == 100013)
                {
                    Require(living.Contains(e.Actor) && e.Actor.IsEnemy != e.Target.IsEnemy && e.Amount > 0, "Invalid skeleton strike.");
                    hitSides.Add(e.Actor.IsEnemy);
                    hits++;
                }
                else return;
                ticks.Add(FormattableString.Invariant($"{battle.CurrentTick}\t{e.Kind}\t{(e.Actor.IsEnemy ? 1 : 0)}\t{e.Actor.Slot}\t{e.Target.Slot}\t{e.Amount:R}"));
            };
            for (int i = 0; i < packet.events.Length; i++)
            {
                var e = packet.events[i];
                Require(e.seq == i + 1 && e.turn == i / 2 + 1 && e.seat == i % 2, "Invalid input ordering.");
                if (e.action == "ultimate")
                    Require(battle.QueueArenaUltimate(30L * (e.turn - 1) + 1, e.seat, e.unitId), "Unusable recorded input.");
                else Require(e.action == "advance", "Unknown recorded input.");
                if (e.seat == 1)
                {
                    if (proof.seat == 0) battle.AdvanceArenaTo(30L * e.turn);
                    else for (int j = 0; j < 30; j++) battle.Tick(1f / 30);
                }
            }
            int winner = battle.ArenaResult == ArenaBattleResult.LeftVictory ? 0 : battle.ArenaResult == ArenaBattleResult.RightVictory ? 1 : -1;
            string hash = battle.ArenaStateHash();
            Require(battle.CurrentTick == original.CurrentTick && battle.ArenaResult == original.ArenaResult &&
                winner == proof.winnerSeat && hash == proof.stateHash && living.Count == 0 && spawned == removed &&
                spawned >= 4 && levels.Count == 2 && hitSides.Count == 2, "Summons, terminal tick, winner or state hash differ from the saved match.");
            ticks.Add(string.Join("\t", battle.CurrentTick.ToString(CultureInfo.InvariantCulture), "Result",
                winner.ToString(CultureInfo.InvariantCulture), spawned.ToString(CultureInfo.InvariantCulture),
                hits.ToString(CultureInfo.InvariantCulture), hash));
            File.WriteAllLines(Path.Combine(folder, "ice-arena-replay.tsv"), ticks);
            Debug.Log($"ICE_ARENA_REPLAY {proof.matchId} seat={proof.seat} turn={proof.turn} tick={battle.CurrentTick} winner={winner} spawned={spawned} removed={removed} hits={hits} hash={hash}");
        }
    }
}
#endif
