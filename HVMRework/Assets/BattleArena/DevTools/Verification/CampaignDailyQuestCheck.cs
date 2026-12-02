#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignDailyQuestCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignDailyQuestCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareDailyQuestCheck()
        {
            if (File.Exists(Path.Combine(core.folder, "campaign-v1.json"))) return;
            var campaign = CampaignCatalog.Load();
            CampaignPlayerCheck.Require(campaign.TryGetTeamLevel(1, out var start), "First level missing");
            CampaignPlayerCheck.Require(campaign.TryGetStage(1, out var stage), "First stage missing");
            var store = ProfileStores.OpenJourney(core.folder, () => PlayerJourney.Create(campaign, start.MaxEnergy, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p =>
            {
                p.coins = 500000;
                p.energy = 100;
                p.introductoryBattleWon = true;
                p.completedStages.Add(1);
                p.Hero(1).equipment = new[] {102};
                p.Hero(1).level = 12;
            });
            var service = ProfileStores.OpenProgress(campaign, core.folder);
            for (int i = 0; i < 9; i++)
            {
                var attempt = service.Enter(stage);
                service.Finish(stage, attempt.token, true);
                service.Train(1,0);
            }
            store.Change(p =>
            {
                p.teamLevel = 4;
                p.teamExperience = 0;
                p.teamRewardClaimedThrough = p.teamRewardEarnedThrough = 4;
            });
        }

        internal IEnumerator RunDailyQuestCheck()
        {
            string receiptFile = Path.Combine(core.folder,"daily-ui-gold.txt");
            yield return CampaignPlayerCheck.AwaitButton("Quests");
            CampaignPlayerCheck.Click("Quests"); yield return null;
            CampaignPlayerCheck.Click("DailyQuestTab"); yield return null;
            if(core.checkMode == "daily-quests")
            {
                CampaignPlayerCheck.Require(DailyRequirement(10).Contains("9/10") && DailyRequirement(13).Contains("9/10") &&
                    !CampaignPlayerCheck.ButtonNamed("ClaimQuest10") && !CampaignPlayerCheck.ButtonNamed("ClaimQuest13"), "Initial daily progress");
                CampaignPlayerCheck.Click("Back"); yield return null;
                var fight = core.CampaignChapterCheck.PlayChapterStage(1);
                while(fight.MoveNext()) yield return fight.Current;
                CampaignPlayerCheck.Require(core.Saved().dailyQuests.campaignWins == 10 && core.Saved().teamLevel == 4 && core.Saved().teamExperience == 3,
                    "Tenth campaign win did not advance daily progress");
                CampaignPlayerCheck.Click("Skills"); yield return null;
                CampaignPlayerCheck.Click("Train0"); yield return null;
                CampaignPlayerCheck.Require(core.Saved().dailyQuests.skillPurchases == 10, "Tenth successful skill purchase");
                CampaignPlayerCheck.Click("Back"); yield return null;
                CampaignPlayerCheck.Click("Quests"); yield return null;
                CampaignPlayerCheck.Click("DailyQuestTab"); yield return null;
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("ClaimQuest10") && CampaignPlayerCheck.ButtonNamed("ClaimQuest13"), "Journal did not expose both awards");
                yield return new WaitForEndOfFrame();
                core.Capture("daily-quests-ready.png");
                long gold = core.Saved().coins;
                CampaignPlayerCheck.Click("ClaimQuest10"); yield return null;
                CampaignPlayerCheck.Require(core.Saved().coins == gold + 2000 && core.Saved().teamExperience == 2 && core.Saved().teamLevel == 5 &&
                    CampaignPlayerCheck.ButtonNamed("AcceptTeamReward"), "Conqueror receipt or team level 5");
                core.CampaignQuestPlayerCheck.AcceptEarnedTeamReward(); yield return null;
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("ClaimQuest10") && CampaignPlayerCheck.ButtonNamed("ClaimQuest13"), "Journal did not restore after the level reward");
                gold = core.Saved().coins;
                CampaignPlayerCheck.Click("ClaimQuest13"); yield return null;
                CampaignPlayerCheck.Require(core.Saved().coins == gold + 1000 && core.Saved().teamExperience == 0 && core.Saved().teamLevel == 6 &&
                    CampaignPlayerCheck.ButtonNamed("AcceptTeamReward"), "Skill receipt or team level 6");
                core.CampaignQuestPlayerCheck.AcceptEarnedTeamReward(); yield return null;
                File.WriteAllText(receiptFile,core.Saved().coins.ToString(System.Globalization.CultureInfo.InvariantCulture));
            }
            var saved=core.Saved();
            CampaignPlayerCheck.Require(saved.coins.ToString(System.Globalization.CultureInfo.InvariantCulture) == File.ReadAllText(receiptFile) &&
                saved.dailyQuests.claimed.OrderBy(id=>id).SequenceEqual(new[] {10,13}) && saved.teamLevel==6 &&
                DailyRequirement(10)=="Награда получена" && DailyRequirement(13)=="Награда получена" &&
                !CampaignPlayerCheck.ButtonNamed("ClaimQuest10") && !CampaignPlayerCheck.ButtonNamed("ClaimQuest13"), "Daily receipt, wallet or restored journal");
            yield return new WaitForEndOfFrame();
            core.Capture(core.checkMode+"-complete.png");
            CampaignPlayerCheck.Click("PermanentQuestTab"); yield return null;
            CampaignPlayerCheck.Require(GameObject.Find("Quest40001") && !GameObject.Find("Quest10"), "Permanent journal was replaced");
        }

        internal 
        static string DailyRequirement(int id) =>
            GameObject.Find("Quest"+id).transform.Find("Requirement").GetComponent<Text>().text;
    }
}
#endif
