#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Online;
using UnityEngine;

namespace BattleArena.Verification
{
    internal sealed class CampaignTournamentHistoryCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignTournamentHistoryCheck(CampaignPlayerCheck core) => this.core = core;
        internal IEnumerator StartSecondTournamentCheck()
        {
            var prior = core.Saved();
            CampaignPlayerCheck.Require(prior.enteredTournamentCups.Count == 1 && prior.rewardedTournamentCups.Count == 1,
                "This profile needs a completed cup.");
            yield return CampaignPlayerCheck.AwaitButton("Tournament");
            CampaignPlayerCheck.Click("Tournament");
            yield return CampaignPlayerCheck.AwaitButton("TournamentJoin");
            CampaignPlayerCheck.Click("TournamentJoin");
            yield return CampaignArenaCheck.ArenaWait(CampaignArenaCheck.HasArenaHud, 40);
            var game = global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>();
            CampaignPlayerCheck.Require(CampaignArenaCheck.HasArenaHud() && game.battle != null, "New tournament did not start.");
            yield return CampaignArenaCheck.ArenaWait(() => game.battle.ArenaBattle.CurrentTick >= 30, 30);
            if (core.checkMode == "tournament-next-left")
            {
                CampaignPlayerCheck.Click("ArenaForfeit");
                yield return null;
                CampaignPlayerCheck.Click("ArenaForfeit");
            }
            yield return CampaignPlayerCheck.AwaitButton("ArenaReturn");
            CampaignPlayerCheck.Click("ArenaReturn");
            yield return CampaignPlayerCheck.AwaitButton("TournamentHistory");
            var now = core.Saved();
            CampaignPlayerCheck.Require(now.enteredTournamentCups.Count == 2 && now.enteredTournamentCups.Distinct().Count() == 2 &&
                now.tournamentTickets == prior.tournamentTickets - 1 && now.tournamentCoins == prior.tournamentCoins &&
                CampaignTournamentCheck.TournamentText("TournamentPhase") == "Этап 1 из 5" && CampaignPlayerCheck.ButtonNamed("TournamentHistory"),
                "A second entry must debit one ticket and keep the first cup available.");
        }

        internal IEnumerator TournamentHistoryRestoreScenario()
        {
            string file = Path.Combine(core.folder, "tournament-result.json");
            CampaignPlayerCheck.Require(File.Exists(file), "History verification requires a previously completed tournament on this profile.");
            var expected = JsonUtility.FromJson<TournamentReceipt>(File.ReadAllText(file));
            var before = core.Saved();
            int number = before.enteredTournamentCups.IndexOf(expected.cupId) + 1;
            CampaignPlayerCheck.Require(number > 0 && before.rewardedTournamentCups.Contains(expected.cupId), "Missing original cup receipts.");
            using (var observer = new LocalGuildClient(core.folder, BattleArena.Infrastructure.ServiceConnections.Local()))
            {
                var state = observer.TournamentClient.TournamentState();
                yield return CampaignArenaCheck.ArenaWait(() => state.IsCompleted, 12);
                CampaignPlayerCheck.Require(state.IsCompleted, "Current tournament request timed out.");
                var current = state.GetAwaiter().GetResult();
                CampaignPlayerCheck.Require(current.status != "matched", "This read-only history check needs a guest outside a running live match.");
                yield return CampaignPlayerCheck.AwaitButton("Tournament");
                CampaignPlayerCheck.Click("Tournament");
                yield return CampaignArenaCheck.ArenaWait(() => CampaignPlayerCheck.ButtonNamed("TournamentHistory"), 30);
                CampaignPlayerCheck.Click("TournamentHistory");
                for (int i = 0; i < before.enteredTournamentCups.Count && CampaignTournamentCheck.TournamentText("ArchiveCupNumber") != $"Кубок №{number}"; i++)
                {
                    yield return CampaignPlayerCheck.AwaitButton("TournamentHistoryPrevious");
                    CampaignPlayerCheck.Click("TournamentHistoryPrevious");
                }
                yield return CampaignArenaCheck.ArenaWait(() => CampaignPlayerCheck.ButtonNamed("TournamentHistoryReplay1"), 30);
                CampaignPlayerCheck.Require(CampaignTournamentCheck.TournamentText("ArchiveCupNumber") == $"Кубок №{number}" &&
                    Enumerable.Range(1, 5).All(i => CampaignPlayerCheck.ButtonNamed("TournamentHistoryReplay" + i)) &&
                    !CampaignPlayerCheck.ButtonNamed("TournamentJoin") && !CampaignPlayerCheck.ButtonNamed("TournamentClaim") && !CampaignPlayerCheck.ButtonNamed("ArenaForfeit"),
                    "Past cup must show five read-only replays.");
                var request = observer.TournamentClient.TournamentCup(expected.cupId);
                yield return CampaignArenaCheck.ArenaWait(() => request.IsCompleted, 12);
                CampaignPlayerCheck.Require(request.IsCompleted, "Historical cup request timed out.");
                var archive = request.GetAwaiter().GetResult();
                CampaignPlayerCheck.Require(archive.status == "finished" && archive.cupId == expected.cupId &&
                    archive.rounds.Select(r => r.matchId).SequenceEqual(expected.matches) && archive.standings.Length == 2,
                    "This archived cup differs from its original receipt.");
                for (int i = 0; i < 2; i++)
                {
                    var row = archive.standings[i];
                    bool own = row.guestId == expected.guestId;
                    CampaignPlayerCheck.Require((own || row.guestId == expected.otherGuestId) &&
                        row.points == (own ? expected.points : expected.otherPoints) && row.coins == (own ? expected.prize : expected.otherPrize) &&
                        CampaignTournamentCheck.TournamentText("ArchiveStanding" + i) == $"{row.place}.   {row.displayName}" &&
                        CampaignTournamentCheck.TournamentText("ArchivePoints" + i) == row.points.ToString() && CampaignTournamentCheck.TournamentText("ArchivePrize" + i) == row.coins.ToString(),
                        "Archived names, points or prizes differ from the original participant receipt.");
                }
                yield return new WaitForEndOfFrame();
                core.Capture("tournament-history.png");
                CampaignPlayerCheck.Click("TournamentHistoryReplay1");
                yield return CampaignArenaCheck.ArenaWait(() => CampaignPlayerCheck.ButtonNamed("TournamentReplayExit"), 30);
                CampaignPlayerCheck.Require(CampaignArenaCheck.HasArenaHud() && CampaignPlayerCheck.ButtonNamed("TournamentReplayExit") && !CampaignPlayerCheck.ButtonNamed("ArenaForfeit"), "Archived replay is not read-only.");
                CampaignPlayerCheck.Click("TournamentReplayExit");
                yield return CampaignPlayerCheck.AwaitButton("TournamentHistoryReplay1");
                CampaignPlayerCheck.Require(CampaignTournamentCheck.TournamentText("ArchiveCupNumber") == $"Кубок №{number}", "Exiting a replay lost the selected history page.");
                CampaignPlayerCheck.Click("Back");
                yield return CampaignArenaCheck.ArenaWait(() => CampaignPlayerCheck.ButtonNamed("TournamentHistory"), 30);
                CampaignPlayerCheck.Require(GameObject.Find("TournamentHub"), "Exiting history did not restore the current tournament.");
                var latest = observer.TournamentClient.TournamentState();
                yield return CampaignArenaCheck.ArenaWait(() => latest.IsCompleted, 12);
                CampaignPlayerCheck.Require(latest.IsCompleted, "Current tournament query timed out after reading history.");
                var returned = latest.GetAwaiter().GetResult();
                CampaignPlayerCheck.Require(current.cupId == returned.cupId && current.status == returned.status && current.phase == returned.phase &&
                    current.matchId == returned.matchId && current.ready == returned.ready, "History or replay changed the live tournament.");
                var after = core.Saved();
                CampaignPlayerCheck.Require(after.tournamentTickets == before.tournamentTickets && after.tournamentCoins == before.tournamentCoins &&
                    after.enteredTournamentCups.SequenceEqual(before.enteredTournamentCups) &&
                    after.rewardedTournamentCups.SequenceEqual(before.rewardedTournamentCups) &&
                    after.claimedCampaignQuests.SequenceEqual(before.claimedCampaignQuests), "Archive navigation charged a ticket or reissued a prize.");
            }
        }
    }
}
#endif
