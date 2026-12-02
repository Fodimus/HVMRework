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
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareDailyQuestCheck()
        {
            if (File.Exists(Path.Combine(folder, "campaign-v1.json"))) return;
            var campaign = CampaignCatalog.Load();
            Require(campaign.TryGetTeamLevel(1, out var start), "First level missing");
            Require(campaign.TryGetStage(1, out var stage), "First stage missing");
            var store = ProfileStores.OpenJourney(folder, () => PlayerJourney.Create(campaign, start.MaxEnergy, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p =>
            {
                p.coins = 500000;
                p.energy = 100;
                p.introductoryBattleWon = true;
                p.completedStages.Add(1);
                p.Hero(1).equipment = new[] {102};
                p.Hero(1).level = 12;
            });
            var service = ProfileStores.OpenProgress(campaign, folder);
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

        IEnumerator RunDailyQuestCheck()
        {
            string receiptFile = Path.Combine(folder,"daily-ui-gold.txt");
            yield return AwaitButton("Quests");
            Click("Quests"); yield return null;
            Click("DailyQuestTab"); yield return null;
            if(checkMode == "daily-quests")
            {
                Require(DailyRequirement(10).Contains("9/10") && DailyRequirement(13).Contains("9/10") &&
                    !ButtonNamed("ClaimQuest10") && !ButtonNamed("ClaimQuest13"), "Initial daily progress");
                Click("Back"); yield return null;
                var fight = PlayChapterStage(1);
                while(fight.MoveNext()) yield return fight.Current;
                Require(Saved().dailyQuests.campaignWins == 10 && Saved().teamLevel == 4 && Saved().teamExperience == 3,
                    "Tenth campaign win did not advance daily progress");
                Click("Skills"); yield return null;
                Click("Train0"); yield return null;
                Require(Saved().dailyQuests.skillPurchases == 10, "Tenth successful skill purchase");
                Click("Back"); yield return null;
                Click("Quests"); yield return null;
                Click("DailyQuestTab"); yield return null;
                Require(ButtonNamed("ClaimQuest10") && ButtonNamed("ClaimQuest13"), "Journal did not expose both awards");
                yield return new WaitForEndOfFrame();
                Capture("daily-quests-ready.png");
                long gold = Saved().coins;
                Click("ClaimQuest10"); yield return null;
                Require(Saved().coins == gold + 2000 && Saved().teamExperience == 2 && Saved().teamLevel == 5 &&
                    ButtonNamed("AcceptTeamReward"), "Conqueror receipt or team level 5");
                AcceptEarnedTeamReward(); yield return null;
                Require(!ButtonNamed("ClaimQuest10") && ButtonNamed("ClaimQuest13"), "Journal did not restore after the level reward");
                gold = Saved().coins;
                Click("ClaimQuest13"); yield return null;
                Require(Saved().coins == gold + 1000 && Saved().teamExperience == 0 && Saved().teamLevel == 6 &&
                    ButtonNamed("AcceptTeamReward"), "Skill receipt or team level 6");
                AcceptEarnedTeamReward(); yield return null;
                File.WriteAllText(receiptFile,Saved().coins.ToString(System.Globalization.CultureInfo.InvariantCulture));
            }
            var saved=Saved();
            Require(saved.coins.ToString(System.Globalization.CultureInfo.InvariantCulture) == File.ReadAllText(receiptFile) &&
                saved.dailyQuests.claimed.OrderBy(id=>id).SequenceEqual(new[] {10,13}) && saved.teamLevel==6 &&
                DailyRequirement(10)=="Награда получена" && DailyRequirement(13)=="Награда получена" &&
                !ButtonNamed("ClaimQuest10") && !ButtonNamed("ClaimQuest13"), "Daily receipt, wallet or restored journal");
            yield return new WaitForEndOfFrame();
            Capture(checkMode+"-complete.png");
            Click("PermanentQuestTab"); yield return null;
            Require(GameObject.Find("Quest40001") && !GameObject.Find("Quest10"), "Permanent journal was replaced");
        }

        static string DailyRequirement(int id) =>
            GameObject.Find("Quest"+id).transform.Find("Requirement").GetComponent<Text>().text;
    }
}
#endif
