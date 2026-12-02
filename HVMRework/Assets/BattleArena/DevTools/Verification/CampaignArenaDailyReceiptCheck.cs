#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Linq;
using UnityEngine;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        IEnumerator DailyArenaReceiptScenario()
        {
            yield return AwaitButton("Quests"); Click("Quests");
            yield return AwaitButton("DailyQuestTab"); Click("DailyQuestTab"); yield return null;
            var ledger = Saved().dailyQuests;
            Require(ledger != null && ledger.arenaBattles == 1 && ledger.arenaMatches.Count == 1 &&
                (ledger.arenaMatches.Single().StartsWith("unrated/") || ledger.arenaMatches.Single().StartsWith("ranked/")) && DailyRequirement(11).Contains("1/10"),
                "A fresh profile should have exactly one receipt from its first online fight.");
            Capture("daily-arena-one-match.png");
            Click("GoToArenaQuest11"); yield return AwaitButton("ArenaPrevious");
            Click("ArenaPrevious"); yield return AwaitButton("ArenaReturn");
            Require(ButtonNamed("ArenaReturn") && Saved().dailyQuests.arenaBattles == 1 &&
                Saved().dailyQuests.arenaMatches.SequenceEqual(ledger.arenaMatches),
                "Opening the previous fight changed the daily tally.");
        }
    }
}
#endif
