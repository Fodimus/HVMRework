#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Linq;
using UnityEngine;

namespace BattleArena.Verification
{
    internal sealed class CampaignArenaDailyReceiptCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignArenaDailyReceiptCheck(CampaignPlayerCheck core) => this.core = core;
        internal IEnumerator DailyArenaReceiptScenario()
        {
            yield return CampaignPlayerCheck.AwaitButton("Quests"); CampaignPlayerCheck.Click("Quests");
            yield return CampaignPlayerCheck.AwaitButton("DailyQuestTab"); CampaignPlayerCheck.Click("DailyQuestTab"); yield return null;
            var ledger = core.Saved().dailyQuests;
            CampaignPlayerCheck.Require(ledger != null && ledger.arenaBattles == 1 && ledger.arenaMatches.Count == 1 &&
                (ledger.arenaMatches.Single().StartsWith("unrated/") || ledger.arenaMatches.Single().StartsWith("ranked/")) && CampaignDailyQuestCheck.DailyRequirement(11).Contains("1/10"),
                "A fresh profile should have exactly one receipt from its first online fight.");
            core.Capture("daily-arena-one-match.png");
            CampaignPlayerCheck.Click("GoToArenaQuest11"); yield return CampaignPlayerCheck.AwaitButton("ArenaPrevious");
            CampaignPlayerCheck.Click("ArenaPrevious"); yield return CampaignPlayerCheck.AwaitButton("ArenaReturn");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("ArenaReturn") && core.Saved().dailyQuests.arenaBattles == 1 &&
                core.Saved().dailyQuests.arenaMatches.SequenceEqual(ledger.arenaMatches),
                "Opening the previous fight changed the daily tally.");
        }
    }
}
#endif
