#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Online;
using UnityEngine;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        IEnumerator StartSecondTournamentCheck()
        {
            var prior = Saved();
            Require(prior.enteredTournamentCups.Count == 1 && prior.rewardedTournamentCups.Count == 1,
                "This profile needs a completed cup.");
            yield return AwaitButton("Tournament");
            Click("Tournament");
            yield return AwaitButton("TournamentJoin");
            Click("TournamentJoin");
            yield return ArenaWait(HasArenaHud, 40);
            var game = FindFirstObjectByType<CampaignGame>();
            Require(HasArenaHud() && game.CampaignCombatEnergyCheck.CombatCheckBattle != null, "New tournament did not start.");
            yield return ArenaWait(() => game.CampaignCombatEnergyCheck.CombatCheckBattle.CurrentTick >= 30, 30);
            if (checkMode == "tournament-next-left")
            {
                Click("ArenaForfeit");
                yield return null;
                Click("ArenaForfeit");
            }
            yield return AwaitButton("ArenaReturn");
            Click("ArenaReturn");
            yield return AwaitButton("TournamentHistory");
            var now = Saved();
            Require(now.enteredTournamentCups.Count == 2 && now.enteredTournamentCups.Distinct().Count() == 2 &&
                now.tournamentTickets == prior.tournamentTickets - 1 && now.tournamentCoins == prior.tournamentCoins &&
                TournamentText("TournamentPhase") == "Этап 1 из 5" && ButtonNamed("TournamentHistory"),
                "A second entry must debit one ticket and keep the first cup available.");
        }

        IEnumerator TournamentHistoryRestoreScenario()
        {
            string file = Path.Combine(folder, "tournament-result.json");
            Require(File.Exists(file), "History verification requires a previously completed tournament on this profile.");
            var expected = JsonUtility.FromJson<TournamentReceipt>(File.ReadAllText(file));
            var before = Saved();
            int number = before.enteredTournamentCups.IndexOf(expected.cupId) + 1;
            Require(number > 0 && before.rewardedTournamentCups.Contains(expected.cupId), "Missing original cup receipts.");
            using (var observer = new LocalGuildClient(folder))
            {
                var state = observer.TournamentState();
                yield return ArenaWait(() => state.IsCompleted, 12);
                Require(state.IsCompleted, "Current tournament request timed out.");
                var current = state.GetAwaiter().GetResult();
                Require(current.status != "matched", "This read-only history check needs a guest outside a running live match.");
                yield return AwaitButton("Tournament");
                Click("Tournament");
                yield return ArenaWait(() => ButtonNamed("TournamentHistory"), 30);
                Click("TournamentHistory");
                for (int i = 0; i < before.enteredTournamentCups.Count && TournamentText("ArchiveCupNumber") != $"Кубок №{number}"; i++)
                {
                    yield return AwaitButton("TournamentHistoryPrevious");
                    Click("TournamentHistoryPrevious");
                }
                yield return ArenaWait(() => ButtonNamed("TournamentHistoryReplay1"), 30);
                Require(TournamentText("ArchiveCupNumber") == $"Кубок №{number}" &&
                    Enumerable.Range(1, 5).All(i => ButtonNamed("TournamentHistoryReplay" + i)) &&
                    !ButtonNamed("TournamentJoin") && !ButtonNamed("TournamentClaim") && !ButtonNamed("ArenaForfeit"),
                    "Past cup must show five read-only replays.");
                var request = observer.TournamentCup(expected.cupId);
                yield return ArenaWait(() => request.IsCompleted, 12);
                Require(request.IsCompleted, "Historical cup request timed out.");
                var archive = request.GetAwaiter().GetResult();
                Require(archive.status == "finished" && archive.cupId == expected.cupId &&
                    archive.rounds.Select(r => r.matchId).SequenceEqual(expected.matches) && archive.standings.Length == 2,
                    "This archived cup differs from its original receipt.");
                for (int i = 0; i < 2; i++)
                {
                    var row = archive.standings[i];
                    bool own = row.guestId == expected.guestId;
                    Require((own || row.guestId == expected.otherGuestId) &&
                        row.points == (own ? expected.points : expected.otherPoints) && row.coins == (own ? expected.prize : expected.otherPrize) &&
                        TournamentText("ArchiveStanding" + i) == $"{row.place}.   {row.displayName}" &&
                        TournamentText("ArchivePoints" + i) == row.points.ToString() && TournamentText("ArchivePrize" + i) == row.coins.ToString(),
                        "Archived names, points or prizes differ from the original participant receipt.");
                }
                yield return new WaitForEndOfFrame();
                Capture("tournament-history.png");
                Click("TournamentHistoryReplay1");
                yield return ArenaWait(() => ButtonNamed("TournamentReplayExit"), 30);
                Require(HasArenaHud() && ButtonNamed("TournamentReplayExit") && !ButtonNamed("ArenaForfeit"), "Archived replay is not read-only.");
                Click("TournamentReplayExit");
                yield return AwaitButton("TournamentHistoryReplay1");
                Require(TournamentText("ArchiveCupNumber") == $"Кубок №{number}", "Exiting a replay lost the selected history page.");
                Click("Back");
                yield return ArenaWait(() => ButtonNamed("TournamentHistory"), 30);
                Require(GameObject.Find("TournamentHub"), "Exiting history did not restore the current tournament.");
                var latest = observer.TournamentState();
                yield return ArenaWait(() => latest.IsCompleted, 12);
                Require(latest.IsCompleted, "Current tournament query timed out after reading history.");
                var returned = latest.GetAwaiter().GetResult();
                Require(current.cupId == returned.cupId && current.status == returned.status && current.phase == returned.phase &&
                    current.matchId == returned.matchId && current.ready == returned.ready, "History or replay changed the live tournament.");
                var after = Saved();
                Require(after.tournamentTickets == before.tournamentTickets && after.tournamentCoins == before.tournamentCoins &&
                    after.enteredTournamentCups.SequenceEqual(before.enteredTournamentCups) &&
                    after.rewardedTournamentCups.SequenceEqual(before.rewardedTournamentCups) &&
                    after.claimedCampaignQuests.SequenceEqual(before.claimedCampaignQuests), "Archive navigation charged a ticket or reissued a prize.");
            }
        }
    }
}
#endif
