using System.Globalization;
using System.IO;
using BattleArena.Tables;
using NUnit.Framework;
using UnityEngine;

namespace BattleArena.Tests.Domain
{
    // Golden replay: every match of the arena archive (seed, both squads, per-turn commands, the winner and the
    // SHA-256 both Windows clients agreed on) must replay to the same state hash and winner, together with the
    // standalone combat checks of Tools/ArenaReplay. The same sources run outside Unity through Verify.ps1.
    public sealed class ArenaArchiveReplayTests
    {
        [Test]
        public void ArchiveMatchesReplayToTheRecordedHashesAndWinners()
        {
            var game = Path.Combine(Application.dataPath, "BattleArena");
            var archive = Path.GetFullPath(Path.Combine(Application.dataPath, "..", "Docs", "Наблюдения", "Арена", "архив-боёв.json"));
            var source = GameData.Source;
            var culture = CultureInfo.CurrentCulture;
            try
            {
                VerifyReplays.Main(new[] { game, archive });
            }
            finally
            {
                GameData.Source = source;
                CultureInfo.CurrentCulture = culture;
            }
        }
    }
}
