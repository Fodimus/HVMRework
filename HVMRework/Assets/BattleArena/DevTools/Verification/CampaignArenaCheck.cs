#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Text.RegularExpressions;
using System.Threading.Tasks;
using BattleArena.Arena.Training;
using BattleArena.Online;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        string arenaCheck;
        string arenaConfirmation;

        static int ArenaInterruptTurn()
        {
            var args=Environment.GetCommandLineArgs();
            int i=Array.IndexOf(args,"-arena-interrupt-turn");
            if(i<0) return 2;
            if(i+1<args.Length && int.TryParse(args[i+1],out int turn) && turn>=2 && turn<90) return turn;
            throw new ArgumentException("Expected an arena interruption turn between 2 and 89.");
        }

        [Serializable]
        sealed class ArenaProof
        {
            public string matchId, stateHash, verificationProfile;
            public int seat, turn, winnerSeat;
        }

        [Serializable]
        sealed class ArenaCheckpoint
        {
            public string matchId, guestId, prefixHash;
            public int seat, turn, seed, process;
        }

        // All network operations in the observer are reads. Matchmaking, input and resume use the UI.
        async Task<ArenaCheckpoint> ObserveCheckpoint(int prefixTurns)
        {
            using (var observer = new LocalGuildClient(folder, BattleArena.Infrastructure.ServiceConnections.Local()))
            {
                var identity = await observer.Me();
                var queue = await observer.ArenaQueue();
                Require(queue.status == "matched" && !string.IsNullOrEmpty(queue.matchId), "Guest has no active match.");
                var end = DateTime.UtcNow.AddSeconds(30);
                while (DateTime.UtcNow < end)
                {
                    var m = await observer.ArenaMatch(queue.matchId, 0);
                    Require(m.status == "active" && m.id == queue.matchId, "Checkpoint requires an active match.");
                    if (m.completedTurn >= prefixTurns)
                    {
                        int seat = Array.FindIndex(m.players, player => player.guestId == identity.id);
                        Require(seat >= 0 && m.events.Length == 2 * m.completedTurn, "Missing participant or paired inputs.");
                        string journal = string.Join("\n", m.events.Take(2 * prefixTurns).Select(
                            e => e.seq + "/" + e.turn + "/" + e.seat + "/" + e.action + "/" + e.unitId));
                        using (var sha = SHA256.Create())
                            return new ArenaCheckpoint { guestId = identity.id, matchId = m.id, turn = prefixTurns,
                                seat = seat, seed = m.seed, process = System.Diagnostics.Process.GetCurrentProcess().Id,
                                prefixHash = BitConverter.ToString(sha.ComputeHash(Encoding.UTF8.GetBytes(journal))).Replace("-", "") };
                    }
                    await Task.Delay(120);
                }
                throw new TimeoutException("Timed out waiting for two committed turns.");
            }
        }

        static CustomYieldInstruction ArenaWait(Func<bool> condition, float seconds)
        {
            float end = Time.realtimeSinceStartup + seconds;
            return new WaitUntil(() => condition() || Time.realtimeSinceStartup >= end);
        }

        static bool HasArenaHud() => GameObject.Find("Ally0") && GameObject.Find("Enemy0");
        static bool ArenaLobbyOpen() => GameObject.Find("TrainingCamp") && GameObject.Find("UnratedArena");

        static string ArenaLabel(string name, string panelName = "ArenaResult")
        {
            var result = GameObject.Find(panelName);
            if (!result) return "";
            var label = result.GetComponentsInChildren<Text>().FirstOrDefault(text => text.name == name);
            return label ? label.text : "";
        }

        void ArenaLog(string text, string stack, LogType type)
        {
            if (text.StartsWith("ARENA_MATCH_CONFIRMED ", StringComparison.Ordinal)) arenaConfirmation = text;
        }

        ArenaProof ReadArenaConfirmation()
        {
            var fields = Regex.Match(arenaConfirmation ?? "",
                @"^ARENA_MATCH_CONFIRMED\s+(?:id=)?([0-9a-fA-F]{32})\s+(?:seat=)?([01])\s+" +
                @"(?:turn=)?(\d+)\s+(?:(?:winnerSeat|winner)=)?(-1|0|1)\s+(?:hash=)?([0-9a-fA-F]{64})\s*$");
            Require(fields.Success, "Missing canonical server-confirmed match, seats, turn or state hash: " + arenaConfirmation);
            return new ArenaProof { matchId = fields.Groups[1].Value.ToLowerInvariant(), seat = int.Parse(fields.Groups[2].Value),
                turn = int.Parse(fields.Groups[3].Value), winnerSeat = int.Parse(fields.Groups[4].Value),
                stateHash = fields.Groups[5].Value.ToLowerInvariant(), verificationProfile = Path.GetFileName(folder) };
        }

        string PublishProof(ArenaProof proof)
        {
            string json = JsonUtility.ToJson(proof);
            File.WriteAllText(Path.Combine(folder, "arena-result.json"), json);
            string common = Path.Combine(Directory.GetParent(folder).FullName, "arena-match-results", proof.matchId);
            Directory.CreateDirectory(common);
            string target = Path.Combine(common, "seat-" + proof.seat + ".json");
            if (!File.Exists(target))
            {
                string staging = Path.Combine(common, Guid.NewGuid().ToString("N") + ".partial");
                File.WriteAllText(staging, json);
                File.Move(staging, target);
            }
            Require(File.ReadAllText(target) == json, "Conflicting confirmation for the same participant.");
            return Path.Combine(common, "seat-" + (1 - proof.seat) + ".json");
        }

        void TryArenaUltimate(int[] team)
        {
            foreach (int id in team)
            {
                string button = "Ultimate" + id;
                if (!ButtonNamed(button)) continue;
                Click(button);
                return;
            }
        }

        static string[] VisibleArenaParticipant(Transform host)
        {
            var labels=host.GetComponentsInChildren<Text>();
            var avatar=host.GetComponentsInChildren<RawImage>().Single(p=>p.name=="Avatar");
            return new[] {labels.Single(t=>t.name=="PlayerName").text, labels.Single(t=>t.name=="GuildName").text,
                labels.Single(t=>t.name=="Level").text, labels.Single(t=>t.name=="Rating").text, avatar.texture.name};
        }

        IEnumerator ArenaScenario()
        {
            Application.runInBackground = true;
            bool resuming = arenaCheck == "arena-pvp-resume";
            bool interrupt = arenaCheck == "arena-pvp-interrupt" ||
                Array.IndexOf(Environment.GetCommandLineArgs(), "-arena-interrupt-turn") >= 0;
            bool previous = arenaCheck == "arena-previous";
            bool unrated = arenaCheck.StartsWith("arena-unrated-", StringComparison.Ordinal);
            string joinButton = unrated ? "ArenaUnratedQueue" : "ArenaQueue";
            string checkpointFile = Path.Combine(folder, "arena-interrupt.json");
            ArenaCheckpoint interrupted = null;
            if (resuming)
            {
                Require(File.Exists(checkpointFile), "No interruption checkpoint in this isolated profile.");
                interrupted = JsonUtility.FromJson<ArenaCheckpoint>(File.ReadAllText(checkpointFile));
                Require(interrupted != null && interrupted.turn >= 2 &&
                    interrupted.process != System.Diagnostics.Process.GetCurrentProcess().Id,
                    "Resume must run in a new Windows process after at least two completed turns.");
            }
            yield return AwaitButton("Arena");
            Require(ButtonNamed("Arena"), "Campaign did not expose its Arena entry.");
            var before = Saved();
            var catalog = ArenaTrainingCatalog.Load();
            Require(before.teamLevel >= catalog.RequiredTeamLevel, "The isolated fixture must meet the arena team level.");
            Application.logMessageReceived += ArenaLog;
            try
            {
                Click("Arena");
                yield return ArenaWait(() => ArenaLobbyOpen() || resuming && HasArenaHud(), 20);
                Require(ArenaLobbyOpen() || resuming && HasArenaHud(), "Arena lobby did not open.");
                bool continueCamp=arenaCheck=="arena-camp-finish";
                if (arenaCheck == "arena-train" || continueCamp)
                {
                    int wins=before.arenaTrainingWins?.Count ?? 0;
                    Require((continueCamp || wins==0) && !ButtonNamed("ArenaQueue"),
                        "Training requires a new camp and locked matchmaking.");
                    int attempts=0;
                    while (wins < catalog.RequiredWins)
                    {
                        Require(++attempts<=32,"Training did not finish within the retry budget.");
                        int opponent = catalog.Opponents[wins].Id;
                        Click("ArenaTrain");
                        yield return AwaitButton("StartBattle");
                        Click("StartBattle");
                        yield return ArenaWait(HasArenaHud, 15);
                        Require(HasArenaHud(), "No opposing formations in training battle " + opponent);
                        if (wins == 0)
                        {
                            yield return new WaitForEndOfFrame();
                            Capture("arena-training-battle.png");
                        }
                        Time.timeScale = 6;
                        float deadline = Time.realtimeSinceStartup + 125;
                        while (!ButtonNamed("ArenaReturn") && Time.realtimeSinceStartup < deadline)
                        {
                            TryArenaUltimate(before.team);
                            yield return null;
                        }
                        Time.timeScale = 1;
                        var saved = Saved();
                        Require(ButtonNamed("ArenaReturn") && !string.IsNullOrEmpty(ArenaLabel("Outcome")) &&
                            saved.lastArenaTrainingResult != null && saved.lastArenaTrainingResult.opponentId == opponent &&
                            (continueCamp || saved.lastArenaTrainingResult.victory) &&
                            saved.arenaTrainingWins.Count == wins + (saved.lastArenaTrainingResult.victory ? 1 : 0),
                            "Training battle did not settle correctly for opponent " + opponent);
                        wins=saved.arenaTrainingWins.Count;
                        Click("ArenaReturn");
                        yield return ArenaWait(ArenaLobbyOpen, 15);
                        Require(ArenaLobbyOpen(), "Returning from training did not restore the arena lobby.");
                    }
                }
                var current = Saved();
                Require(current.arenaTrainingWins != null && current.arenaTrainingWins.All(r => r.victory) &&
                    current.arenaTrainingWins.Select(r => r.opponentId).OrderBy(x => x).SequenceEqual(
                        catalog.Opponents.Select(o => o.Id).OrderBy(x => x)) && !ButtonNamed("ArenaTrain"),
                    "Five distinct camp victories did not unlock the online section.");
                if (arenaCheck == "arena-train" || continueCamp || arenaCheck == "arena-restore")
                {
                    Require(GameObject.Find("Complete"), "Completed camp banner missing.");
                    Require(current.coins == before.coins && current.gems == before.gems,
                        "Unrated training unexpectedly changed the campaign wallet.");
                    yield return new WaitForEndOfFrame();
                    Capture(arenaCheck + ".png");
                    yield break;
                }

                ArenaProof expectedPrevious = null;
                if (arenaCheck == "arena-unrated-cancel")
                {
                    yield return ArenaWait(() => ButtonNamed("ArenaCancel"), 25);
                    Require(ButtonNamed("ArenaCancel") && GameObject.Find("ArenaUnratedSearch"),
                        "The restarted Player did not reconnect to its unrated search.");
                    yield return PressVisibleWindowButton("ArenaCancel");
                    yield return ArenaWait(() => ButtonNamed(joinButton), 25);
                    using (var observer = new LocalGuildClient(folder, BattleArena.Infrastructure.ServiceConnections.Local()))
                    {
                        var pending = observer.ArenaQueue();
                        yield return ArenaWait(() => pending.IsCompleted, 10);
                        Require(pending.IsCompleted && pending.GetAwaiter().GetResult().status == "idle" && ButtonNamed("ArenaQueue")
                            && ButtonNamed(joinButton), "Cancelling did not restore both matchmaking choices.");
                    }
                    yield break;
                }
                if (previous)
                {
                    string proofFile = Path.Combine(folder, "arena-result.json");
                    Require(File.Exists(proofFile), "No previous completed match for this fixture.");
                    expectedPrevious = JsonUtility.FromJson<ArenaProof>(File.ReadAllText(proofFile));
                    yield return ArenaWait(() => ButtonNamed("ArenaPrevious"), 25);
                    Click("ArenaPrevious");
                }
                else
                {
                    if (!resuming)
                    {
                        yield return ArenaWait(() => ButtonNamed("ArenaRegister") || ButtonNamed(joinButton), 25);
                        if (ButtonNamed("ArenaRegister"))
                        {
                            EnterText("ArenaName", arenaCheck.EndsWith("-right", StringComparison.Ordinal) ? "Правый отряд" : "Левый отряд");
                            Click("ArenaRegister");
                        }
                        yield return ArenaWait(() => ButtonNamed(joinButton), 25);
                        Require(ButtonNamed(joinButton), "Guest authentication did not enable matchmaking.");
                        if (arenaCheck == "arena-unrated-queue")
                        {
                            Require(ButtonNamed("ArenaQueue") && ArenaLabel("Mode","UnratedArena") == "Сетевые бои",
                                "A fresh unranked guest must see both searches before joining any league.");
                            yield return new WaitForEndOfFrame();
                            Capture("arena-matchmaking-options.png");
                        }
                        yield return PressVisibleWindowButton(joinButton);
                        if (arenaCheck == "arena-unrated-queue")
                        {
                            yield return ArenaWait(() => ButtonNamed("ArenaCancel"), 25);
                            Require(ButtonNamed("ArenaCancel") && GameObject.Find("ArenaUnratedSearch"),
                                "The Player did not show the separate unrated search.");
                            yield return new WaitForSecondsRealtime(1.1f);
                            var reel=GameObject.Find("Reel").GetComponent<BattleArena.Presentation.IllustrationMotionGraphic>();
                            Require(reel.ClipName=="Loop" && GameObject.Find("Swords").GetComponent<BattleArena.Presentation.IllustrationMotionGraphic>().ClipName=="Idle"
                                && GameObject.Find("SearchOpponent").transform.Find("Level").GetComponent<UnityEngine.UI.Text>().text=="?",
                                "Missing the searching reel, crossing swords or unknown opponent.");
                            Require(GameObject.Find("SearchPlayer").transform.Find("GuildName").GetComponent<UnityEngine.UI.Text>().text=="Без альянса",
                                "A guest without a guild has an incorrect affiliation.");
                            Capture("arena-unrated-queued.png");
                            yield return new WaitForSecondsRealtime(.28f);
                            Capture("arena-search-next-frame.png");
                            yield break;
                        }
                    }
                    string[] ownSearchCard=null,otherSearchCard=null;
                    if(arenaCheck=="arena-unrated-left" || arenaCheck=="arena-unrated-right")
                    {
                        yield return ArenaWait(()=>GameObject.Find("OpponentFound") || HasArenaHud(),120);
                        string expectedName=arenaCheck=="arena-unrated-left"?"Правый отряд":"Левый отряд";
                        var opponent=GameObject.Find("SearchOpponent");
                        Require(opponent && opponent.transform.Find("PlayerName").GetComponent<UnityEngine.UI.Text>().text==expectedName
                            && !ButtonNamed("ArenaCancel"),"Found opponent differs from the two participating players.");
                        var args=Environment.GetCommandLineArgs();
                        int guildArgument=Array.IndexOf(args,"-arena-check-opponent-guild");
                        if(guildArgument>=0)
                            Require(opponent.transform.Find("GuildName").GetComponent<UnityEngine.UI.Text>().text==args[guildArgument+1],
                                "The opponent's alliance does not match the published profile.");
                        yield return new WaitForSecondsRealtime(.27f);
                        Require(opponent.GetComponentInChildren<UnityEngine.UI.Mask>().transform.Find("Avatar").GetComponent<UnityEngine.UI.RawImage>().enabled,
                            "Opponent portrait was not revealed.");
                        ownSearchCard=VisibleArenaParticipant(GameObject.Find("SearchPlayer").transform);
                        otherSearchCard=VisibleArenaParticipant(opponent.transform);
                        Capture("arena-opponent-found.png");
                    }
                    yield return ArenaWait(HasArenaHud, 120);
                    Require(HasArenaHud(), "The two Windows players did not enter the same two-team battle.");
                    if(ownSearchCard!=null)
                    {
                        var header=GameObject.Find("BattleHeader").transform;
                        Require(ownSearchCard.SequenceEqual(VisibleArenaParticipant(header.Find("Player"))) &&
                            otherSearchCard.SequenceEqual(VisibleArenaParticipant(header.Find("EnemyPlayer"))),
                            "The battle HUD changed a player's name, guild, team level, rating or avatar.");
                    }
                    if (resuming || interrupt)
                    {
                        var query = ObserveCheckpoint(resuming ? interrupted.turn : ArenaInterruptTurn());
                        yield return ArenaWait(() => query.IsCompleted, 45);
                        Require(query.IsCompleted, "Checkpoint observer timed out.");
                        var snapshot = query.GetAwaiter().GetResult();
                        Require(HasArenaHud() && !ButtonNamed("ArenaReturn"), "The Player must still show a live battle.");
                        if (resuming)
                        {
                            Require(snapshot.matchId == interrupted.matchId && snapshot.guestId == interrupted.guestId &&
                                snapshot.seat == interrupted.seat && snapshot.seed == interrupted.seed &&
                                snapshot.prefixHash == interrupted.prefixHash, "Resume changed match identity or its committed inputs.");
                        }
                        else
                        {
                            yield return new WaitForEndOfFrame();
                            Capture("arena-interrupted-battle.png");
                            File.WriteAllText(checkpointFile, JsonUtility.ToJson(snapshot));
                            Debug.Log("ARENA_MATCH_INTERRUPTED " + snapshot.matchId + " " + snapshot.turn);
                            yield break;
                        }
                    }
                    yield return new WaitForEndOfFrame();
                    Capture(arenaCheck + "-battle.png");
                }
                float limit = Time.realtimeSinceStartup + 200;
                while (!ButtonNamed("ArenaReturn") && Time.realtimeSinceStartup < limit)
                {
                    TryArenaUltimate(before.team);
                    yield return null;
                }
                Require(ButtonNamed("ArenaReturn") && !string.IsNullOrWhiteSpace(ArenaLabel("Outcome")) &&
                    !string.IsNullOrWhiteSpace(ArenaLabel("Details")), "The match did not display a final result.");
                yield return ArenaWait(() => arenaConfirmation != null, 8);
                var proof = ReadArenaConfirmation();
                Require(proof.turn > 0, "A PvP simulation must finish after at least one agreed turn.");
                if (resuming)
                    Require(proof.matchId == interrupted.matchId && proof.seat == interrupted.seat &&
                        proof.turn > interrupted.turn, "The resumed Player finished a different battle.");
                if (previous)
                    Require(expectedPrevious != null && proof.matchId == expectedPrevious.matchId &&
                        proof.seat == expectedPrevious.seat && proof.turn == expectedPrevious.turn &&
                        proof.winnerSeat == expectedPrevious.winnerSeat && proof.stateHash == expectedPrevious.stateHash,
                        "ArenaPrevious reopened a different match or replayed a different terminal state.");
                string result = ArenaLabel("Outcome").ToLowerInvariant();
                string expected = proof.winnerSeat < 0 ? "нич" : proof.winnerSeat == proof.seat ? "побед" : "пораж";
                Require(result.Contains(expected), "The visible outcome disagrees with the local participant's result: " + result);
                string peerPath = PublishProof(proof);
                yield return ArenaWait(() => File.Exists(peerPath), 60);
                Require(File.Exists(peerPath), "The other Windows player did not confirm its screen and result.");
                var peer = JsonUtility.FromJson<ArenaProof>(File.ReadAllText(peerPath));
                Require(peer != null && peer.matchId == proof.matchId && peer.seat == 1 - proof.seat &&
                    peer.verificationProfile != proof.verificationProfile && peer.stateHash == proof.stateHash &&
                    peer.turn == proof.turn && peer.winnerSeat == proof.winnerSeat,
                    "The two Windows players disagree on the final turn, winner or state checksum.");
                var end = Saved();
                Require(end.coins == before.coins && end.gems == before.gems, "Unrated match changed the campaign wallet.");
                if (unrated)
                {
                    using (var observer = new LocalGuildClient(folder, BattleArena.Infrastructure.ServiceConnections.Local()))
                    {
                        var observed = observer.ArenaMatch(proof.matchId, 0);
                        yield return ArenaWait(() => observed.IsCompleted, 10);
                        Require(observed.IsCompleted, "Timed out retrieving the unrated result.");
                        var match = observed.GetAwaiter().GetResult();
                        Require(match.mode == "unrated" && match.status == "finished" && match.reason == "consensus" &&
                            (match.receipts?.Length ?? 0) == 0 && !match.prizeChestAwarded && ArenaLabel("Details").Contains("без рейтинга"),
                            "The unrated match had an unexpected outcome or payout.");
                        Require(end.arenaCoins == before.arenaCoins && end.teamExperience == before.teamExperience &&
                            end.teamLevel == before.teamLevel && (end.arenaChestReceipts?.Count ?? 0) == (before.arenaChestReceipts?.Count ?? 0)
                            && (end.arenaEconomyReceipts?.Count ?? 0) == (before.arenaEconomyReceipts?.Count ?? 0),
                            "Unrated matchmaking granted an economic reward.");
                    }
                }
                yield return new WaitForEndOfFrame();
                Capture(arenaCheck + "-result.png");
                Click("ArenaReturn");
                yield return AwaitButton("ArenaPrevious");
                var returned=Saved();
                Require(ArenaLobbyOpen() && ButtonNamed("ArenaPrevious") && !ButtonNamed("ArenaReturn") &&
                    returned.arenaCoins==end.arenaCoins && returned.teamExperience==end.teamExperience,
                    "Returning from the online result did not restore the arena or changed its settlement.");
                yield return new WaitForEndOfFrame();
                Capture(arenaCheck + "-return.png");
            }
            finally
            {
                Time.timeScale = 1;
                Application.logMessageReceived -= ArenaLog;
            }
        }
    }
}
#endif
