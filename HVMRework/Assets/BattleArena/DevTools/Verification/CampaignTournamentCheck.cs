#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Online;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignTournamentCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignTournamentCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PrepareTournamentCheck()
        {
            if (core.checkMode == "tournament-restore" || core.checkMode == "tournament-history-restore" ||
                File.Exists(Path.Combine(core.folder, "campaign-v1.json"))) return;
            var campaign = CampaignCatalog.Load();
            int level = core.checkMode == "tournament-locked" ? 36 : 37;
            CampaignPlayerCheck.Require(campaign.TryGetTeamLevel(level, out var row), "Missing tournament fixture team level.");
            var store = ProfileStores.OpenJourney(core.folder, () => PlayerJourney.Create(campaign, row.MaxEnergy, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p =>
            {
                p.teamLevel = p.teamRewardEarnedThrough = p.teamRewardClaimedThrough = level;
                p.introductoryBattleWon = true;
                p.completedStages.AddRange(new[] { 1, 2, 3, 4 });
                foreach (var hero in p.heroes) { hero.level = 30; hero.stars = 3; }
            });
            var progress = ProfileStores.OpenProgress(campaign, core.folder);
            progress.CampaignQuestProgress.ClaimCampaignQuest(40001);
            progress.HeroRecruitment.PurchaseHero(4, 0);
        }

        internal 
        static string TournamentText(string name)
        {
            var label = GameObject.Find(name)?.GetComponent<Text>();
            return label ? label.text : "";
        }

        internal 
        static void CheckTournamentWallet(PlayerJourney p, string cupId, int prize)
        {
            CampaignPlayerCheck.Require(p.tournamentTickets == 4 && p.tournamentCoins == prize &&
                p.claimedCampaignQuests.Count(q => q == 9001) == 1 &&
                p.enteredTournamentCups.SequenceEqual(new[] { cupId }) &&
                (prize > 0 ? p.rewardedTournamentCups.SequenceEqual(new[] { cupId }) : p.rewardedTournamentCups.Count == 0),
                $"Tournament wallet or receipts differ: tickets={p.tournamentTickets}, coins={p.tournamentCoins}, cup={cupId}.");
        }

        internal 
        static void CheckTournamentTable(NetworkTournament table, TournamentReceipt receipt, int phase)
        {
            bool final = phase == 5;
            CampaignPlayerCheck.Require(table.cupId == receipt.cupId && table.phase == phase &&
                table.matchId == receipt.matches[phase - 1] && table.status == (final ? "finished" : "between") &&
                table.standings?.Length == 2, $"Different cup, phase, opponents or latest match after phase {phase}.");
            CampaignPlayerCheck.Require(table.rounds?.Length == phase && table.rounds.Select(r => r.phase).SequenceEqual(Enumerable.Range(1, phase)) &&
                table.rounds.Select(r => r.matchId).SequenceEqual(receipt.matches.Take(phase)) &&
                table.rounds[0].stateHash == receipt.hashes[0], "Server tournament history differs from the phase receipts.");
            CampaignPlayerCheck.Require(TournamentText("TournamentPhase") == $"Этап {phase} из 5", "Phase in the Windows table differs from the match.");
            for (int i = 0; i < 2; i++)
            {
                var row = table.standings[i];
                bool own = row.guestId == receipt.guestId;
                CampaignPlayerCheck.Require(own || row.guestId == receipt.otherGuestId, "Unknown guest entered the tournament.");
                int score = own ? receipt.points : receipt.otherPoints;
                int other = own ? receipt.otherPoints : receipt.points;
                int place = score < other ? 2 : 1;
                int coins = final ? (place == 1 ? 5 : 3) : 0;
                CampaignPlayerCheck.Require(row.points == score && row.place == place && row.coins == coins &&
                    TournamentText("TournamentStanding" + i) == $"{place}.   {row.displayName}" &&
                    TournamentText("Score" + i) == score + " очк.", $"Result or visible standing for {row.displayName} in phase {phase}.");
            }
            CampaignPlayerCheck.Require(table.standings.Select(s => s.guestId).Distinct().Count() == 2 &&
                TournamentText("TournamentTickets") == "Билеты  4" &&
                TournamentText("TournamentCoins") == $"Монеты турнира  {(final ? receipt.prize : 0)}", "Tournament wallet labels or seats.");
            if (final)
            {
                int place = receipt.points < receipt.otherPoints ? 2 : 1;
                CampaignPlayerCheck.Require(TournamentText("TournamentFinal") == $"Итог · место {place} · награда {receipt.prize} монет",
                    "The final card differs from the independently counted rounds.");
            }
        }

        internal string TournamentPeerReceipt(TournamentReceipt proof)
        {
            string json = JsonUtility.ToJson(proof, true);
            File.WriteAllText(Path.Combine(core.folder, "tournament-result.json"), json);
            string shared = Path.Combine(Directory.GetParent(core.folder).FullName, "tournament-results", proof.cupId);
            Directory.CreateDirectory(shared);
            string own = Path.Combine(shared, proof.guestId + ".json");
            string staging = own + "." + Guid.NewGuid().ToString("N") + ".tmp";
            File.WriteAllText(staging, json);
            File.Move(staging, own);
            return Path.Combine(shared, proof.otherGuestId + ".json");
        }

        internal IEnumerator RunTournamentCheck()
        {
            Application.runInBackground = true;
            bool restore = core.checkMode == "tournament-restore";
            yield return CampaignPlayerCheck.AwaitButton("Tournament");
            var initial = core.Saved();
            CampaignPlayerCheck.Click("Tournament");
            yield return CampaignArenaCheck.ArenaWait(() => GameObject.Find("TournamentTable"), 15);
            CampaignPlayerCheck.Require(GameObject.Find("TournamentTable"), "Tournament table did not open.");
            if (core.checkMode == "tournament-locked")
            {
                CampaignPlayerCheck.Require(initial.teamLevel == 36 && TournamentText("TournamentUnlock").Contains("37") &&
                    !CampaignPlayerCheck.ButtonNamed("TournamentClaim") && !CampaignPlayerCheck.ButtonNamed("TournamentJoin") && !CampaignPlayerCheck.ButtonNamed("ArenaRegister") &&
                    initial.tournamentTickets == 0 && initial.tournamentCoins == 0, "Level 36 has access or an incorrect explanation.");
                yield return new WaitForEndOfFrame();
                core.Capture("tournament-locked.png");
                yield break;
            }
            CampaignPlayerCheck.Require(initial.teamLevel >= 37 && initial.team.Length > 0 && initial.team.All(id => initial.Hero(id).level >= 20),
                "Tournament check requires an eligible, isolated squad.");
            if (!restore)
            {
                CampaignPlayerCheck.Require(initial.tournamentTickets == 0 && initial.tournamentCoins == 0 && !initial.claimedCampaignQuests.Contains(9001) &&
                    initial.enteredTournamentCups.Count == 0 && initial.rewardedTournamentCups.Count == 0, "A fresh tournament profile is required.");
                yield return CampaignPlayerCheck.AwaitButton("TournamentClaim");
                CampaignPlayerCheck.Click("TournamentClaim");
                yield return null;
                var paid = core.Saved();
                CampaignPlayerCheck.Require(paid.tournamentTickets == 5 && paid.tournamentCoins == 0 && paid.claimedCampaignQuests.Count(q => q == 9001) == 1 &&
                    !CampaignPlayerCheck.ButtonNamed("TournamentClaim") && TournamentText("TournamentTickets") == "Билеты  5", "Claim #9001 must visibly issue exactly five tickets once.");
                yield return CampaignPlayerCheck.AwaitButton("ArenaRegister");
                CampaignPlayerCheck.EnterText("ArenaName", core.checkMode == "tournament-left" ? "Западная башня" : "Восточная башня");
                CampaignPlayerCheck.Click("ArenaRegister");
                yield return CampaignArenaCheck.ArenaWait(() => CampaignPlayerCheck.ButtonNamed("TournamentJoin"), 30);
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("TournamentJoin"), "Registered guest cannot enter the tournament.");
            }
            string localReceipt = Path.Combine(core.folder, "tournament-result.json");
            var receipt = restore ? JsonUtility.FromJson<TournamentReceipt>(File.ReadAllText(localReceipt)) : new TournamentReceipt
                { profile = Path.GetFileName(core.folder), process = System.Diagnostics.Process.GetCurrentProcess().Id };
            using (var observer = new LocalGuildClient(core.folder, BattleArena.Infrastructure.ServiceConnections.Local()))
            {
                var identity = observer.Me();
                yield return CampaignArenaCheck.ArenaWait(() => identity.IsCompleted, 12);
                CampaignPlayerCheck.Require(identity.IsCompleted, "Tournament identity observer timed out.");
                var guest = identity.GetAwaiter().GetResult();
                if (restore)
                {
                    CampaignPlayerCheck.Require(receipt.process != System.Diagnostics.Process.GetCurrentProcess().Id && receipt.guestId == guest.id &&
                        receipt.profile == Path.GetFileName(core.folder), "Restore requires the completed profile in a different process.");
                    CheckTournamentWallet(initial, receipt.cupId, receipt.prize);
                    var replay = CheckTournamentReplay(observer, receipt);
                    while (replay.MoveNext()) yield return replay.Current;
                    yield break;
                }
                receipt.guestId = guest.id;
                var game = global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>();
                Application.logMessageReceived += core.CampaignArenaCheck.ArenaLog;
                float oldScale = Time.timeScale;
                try
                {
                    Time.timeScale = 3;
                    for (int phase = 1; phase <= 5; phase++)
                    {
                        core.arenaConfirmation = null;
                        yield return CampaignPlayerCheck.AwaitButton("TournamentJoin");
                        CampaignPlayerCheck.Click("TournamentJoin");
                        yield return CampaignArenaCheck.ArenaWait(CampaignArenaCheck.HasArenaHud, 120);
                        CampaignPlayerCheck.Require(CampaignArenaCheck.HasArenaHud() && game.battle?.ArenaBattle.IsArena == true, $"Two tournament formations missing in phase {phase}.");
                        string entered = core.Saved().enteredTournamentCups.Single();
                        if (phase == 1) receipt.cupId = entered;
                        CheckTournamentWallet(core.Saved(), receipt.cupId, 0);
                        var session = game.battle;
                        int[] casts = { 0, 0 };
                        void Observe(BattleEvent e)
                        {
                            if (e.Kind == BattleEventKind.Ultimate) casts[e.Actor.IsEnemy ? 1 : 0]++;
                        }
                        session.EventRaised += Observe;
                        try
                        {
                            if (phase == 1)
                            {
                                yield return new WaitForEndOfFrame();
                                core.Capture("tournament-battle.png");
                                float end = Time.realtimeSinceStartup + 300;
                                while (!CampaignPlayerCheck.ButtonNamed("ArenaReturn") && Time.realtimeSinceStartup < end)
                                {
                                    core.CampaignArenaCheck.TryArenaUltimate(initial.team);
                                    yield return new WaitForSecondsRealtime(.1f);
                                }
                                CampaignPlayerCheck.Require(casts.All(n => n > 0), "Both sides must actually cast a manual ultimate in phase 1.");
                            }
                            else
                            {
                                // One completed turn requires real input from both Windows processes.
                                yield return CampaignArenaCheck.ArenaWait(() => session.ArenaBattle.CurrentTick >= BattleSession.ArenaTicksPerSecond, 30);
                                CampaignPlayerCheck.Require(session.ArenaBattle.CurrentTick >= BattleSession.ArenaTicksPerSecond, "No paired phase input.");
                                if ((phase % 2 == 0) == (core.checkMode == "tournament-left"))
                                {
                                    CampaignPlayerCheck.Click("ArenaForfeit");
                                    yield return null;
                                    CampaignPlayerCheck.Click("ArenaForfeit");
                                }
                            }
                        }
                        finally { session.EventRaised -= Observe; }
                        yield return CampaignArenaCheck.ArenaWait(() => CampaignPlayerCheck.ButtonNamed("ArenaReturn") && core.arenaConfirmation != null, 35);
                        CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("ArenaReturn") && core.arenaConfirmation != null, $"Phase {phase} did not settle.");
                        var result = core.CampaignArenaCheck.ReadArenaConfirmation();
                        var request = observer.ArenaServiceClient.ArenaMatch(result.matchId, 0, true);
                        yield return CampaignArenaCheck.ArenaWait(() => request.IsCompleted, 12);
                        CampaignPlayerCheck.Require(request.IsCompleted, "Tournament match observer timed out.");
                        var match = request.GetAwaiter().GetResult();
                        CampaignPlayerCheck.Require(match.id == result.matchId && match.status == "finished" && match.completedTurn == result.turn && result.turn >= 1 &&
                            match.winnerSeat == result.winnerSeat && match.players.Length == 2 && match.players[result.seat].guestId == guest.id &&
                            match.reason == (phase == 1 ? "consensus" : "forfeit"), $"Server disagrees with phase {phase}.");
                        if (phase == 1)
                        {
                            receipt.seat = result.seat;
                            receipt.otherGuestId = match.players[1 - result.seat].guestId;
                            CampaignPlayerCheck.Require(receipt.otherGuestId != receipt.guestId && match.reported.All(r => r) &&
                                Enumerable.Range(0, 2).All(seat => match.events.Any(e => e.seat == seat && e.action == "ultimate")),
                                "The first tournament phase requires two independent players and two recorded ultimate orders.");
                        }
                        else
                        {
                            bool surrenderedHere = (phase % 2 == 0) == (core.checkMode == "tournament-left");
                            CampaignPlayerCheck.Require(receipt.seat == result.seat && match.players[1 - result.seat].guestId == receipt.otherGuestId &&
                                result.winnerSeat == (surrenderedHere ? 1 - result.seat : result.seat), "Incorrect surrender or guest order.");
                        }
                        string outcome = result.winnerSeat < 0 ? "Ничья" : result.winnerSeat == result.seat ? "Победа" : "Поражение";
                        CampaignPlayerCheck.Require(CampaignArenaCheck.ArenaLabel("Outcome") == outcome && !receipt.matches.Contains(match.id), "Incorrect or duplicate phase outcome.");
                        receipt.matches[phase - 1] = match.id;
                        receipt.winners[phase - 1] = result.winnerSeat;
                        receipt.hashes[phase - 1] = result.stateHash;
                        receipt.points += result.winnerSeat < 0 ? 1 : result.winnerSeat == result.seat ? 2 : 0;
                        receipt.otherPoints += result.winnerSeat < 0 ? 1 : result.winnerSeat != result.seat ? 2 : 0;
                        if (phase == 5)
                        {
                            receipt.prize = receipt.points >= receipt.otherPoints ? 5 : 3;
                            receipt.otherPrize = receipt.otherPoints >= receipt.points ? 5 : 3;
                        }
                        CampaignPlayerCheck.Click("ArenaReturn");
                        yield return CampaignArenaCheck.ArenaWait(() => TournamentText("TournamentPhase") == $"Этап {phase} из 5", 30);
                        var status = observer.TournamentClient.TournamentState();
                        yield return CampaignArenaCheck.ArenaWait(() => status.IsCompleted, 12);
                        CampaignPlayerCheck.Require(status.IsCompleted, "Tournament standings observer timed out.");
                        CheckTournamentTable(status.GetAwaiter().GetResult(), receipt, phase);
                        CheckTournamentWallet(core.Saved(), receipt.cupId, receipt.prize);
                    }
                }
                finally { Time.timeScale = oldScale; Application.logMessageReceived -= core.CampaignArenaCheck.ArenaLog; }
            }
            yield return new WaitForEndOfFrame();
            core.Capture("tournament-final.png");
            string peerPath = TournamentPeerReceipt(receipt);
            yield return CampaignArenaCheck.ArenaWait(() => File.Exists(peerPath), 60);
            CampaignPlayerCheck.Require(File.Exists(peerPath), "Other Windows process did not publish its tournament result.");
            var peer = JsonUtility.FromJson<TournamentReceipt>(File.ReadAllText(peerPath));
            CampaignPlayerCheck.Require(peer.profile != receipt.profile && peer.process != receipt.process && peer.cupId == receipt.cupId &&
                peer.guestId == receipt.otherGuestId && peer.otherGuestId == receipt.guestId && peer.seat == 1 - receipt.seat &&
                peer.matches.SequenceEqual(receipt.matches) && peer.hashes.SequenceEqual(receipt.hashes) && peer.winners.SequenceEqual(receipt.winners) &&
                peer.points == receipt.otherPoints && peer.otherPoints == receipt.points && peer.prize == receipt.otherPrize &&
                peer.otherPrize == receipt.prize, "Players disagree on the five match journals or prizes.");
        }

        internal IEnumerator CheckTournamentReplay(LocalGuildClient observer, TournamentReceipt receipt)
        {
            yield return CampaignArenaCheck.ArenaWait(() => CampaignPlayerCheck.ButtonNamed("TournamentReplay1"), 30);
            CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("TournamentClaim") && !string.IsNullOrEmpty(TournamentText("TournamentFinal")), "Finished cup not restored.");
            var before = observer.TournamentClient.TournamentState();
            yield return CampaignArenaCheck.ArenaWait(() => before.IsCompleted, 12);
            CampaignPlayerCheck.Require(before.IsCompleted, "Restored tournament request timed out.");
            CheckTournamentTable(before.GetAwaiter().GetResult(), receipt, 5);
            string replayLog = null;
            void ObserveReplay(string message, string stack, LogType kind)
            {
                if (message.StartsWith("TOURNAMENT_REPLAY_OK ", StringComparison.Ordinal)) replayLog = message;
            }
            Application.logMessageReceived += ObserveReplay;
            try
            {
                CampaignPlayerCheck.Click("TournamentReplay1");
                yield return CampaignArenaCheck.ArenaWait(() => CampaignPlayerCheck.ButtonNamed("TournamentReplayExit"), 30);
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("TournamentReplayExit") && CampaignArenaCheck.HasArenaHud(), "First match replay did not open on the battlefield.");
                yield return new WaitForEndOfFrame();
                core.Capture("tournament-replay.png");
                yield return CampaignArenaCheck.ArenaWait(() => replayLog != null && CampaignPlayerCheck.ButtonNamed("ArenaReturn"), 140);
                CampaignPlayerCheck.Require(replayLog == $"TOURNAMENT_REPLAY_OK {receipt.matches[0]} {receipt.hashes[0]}" && CampaignPlayerCheck.ButtonNamed("ArenaReturn"),
                    "Restored replay did not reproduce the complete phase-one state hash: " + replayLog);
                CampaignPlayerCheck.Click("ArenaReturn");
                yield return CampaignArenaCheck.ArenaWait(() => CampaignPlayerCheck.ButtonNamed("TournamentReplay1"), 30);
                var after = observer.TournamentClient.TournamentState();
                yield return CampaignArenaCheck.ArenaWait(() => after.IsCompleted, 12);
                CampaignPlayerCheck.Require(after.IsCompleted, "Tournament refresh timed out after replay.");
                CheckTournamentTable(after.GetAwaiter().GetResult(), receipt, 5);
                CheckTournamentWallet(core.Saved(), receipt.cupId, receipt.prize);
                yield return new WaitForEndOfFrame();
                core.Capture("tournament-restored.png");
            }
            finally { Application.logMessageReceived -= ObserveReplay; }
        }
    }

    [Serializable]
internal         sealed class TournamentReceipt
        {
            public string cupId, guestId, otherGuestId, profile;
            public int process, seat, points, otherPoints, prize, otherPrize;
            public string[] matches = new string[5], hashes = new string[5];
            public int[] winners = new int[5];
        }
}
#endif
