#if DEVELOPMENT_BUILD || UNITY_EDITOR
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
        private void PrepareTeamSpiritQuestCheck()
        {
            if (File.Exists(Path.Combine(folder, "campaign-v1.json"))) return;
            var campaign = CampaignCatalog.Load();
            Require(campaign.TryGetTeamLevel(4, out var row), "Missing level-four data");
            var store = ProfileStores.OpenJourney(folder, () => PlayerJourney.Create(campaign, row.MaxEnergy, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p =>
            {
                p.teamLevel = 4;
                p.teamExperience = row.ExperienceRequired - 1;
                p.teamRewardEarnedThrough = p.teamRewardClaimedThrough = 4;
                p.introductoryBattleWon = true;
                p.completedStages.Add(1);
                p.Hero(1).equipment = new[] {102};
            });
        }

        private IEnumerator RunTeamSpiritQuestCheck()
        {
            yield return AwaitButton("Quests");
            if (checkMode == "team-spirit")
            {
                Click("Quests"); yield return null;
                Require(!ButtonNamed("ClaimQuest50001") && TeamSpiritRequirement(50001).Contains("4/5"),
                    "A level-four team should still need one level");
                Click("Back"); yield return null;
                var play = PlayChapterStage(1);
                while (play.MoveNext()) yield return play.Current;
                var before = Saved();
                Require(before.teamLevel == 5 && before.teamRewardClaimedThrough == 5, "Campaign did not grant level 5");
                Click("Quests"); yield return AwaitButton("ClaimQuest50001");
                GameObject.Find("QuestList").GetComponent<ScrollRect>().verticalNormalizedPosition = .4f;
                yield return new WaitForEndOfFrame();
                Capture("team-spirit-ready.png");
                Click("ClaimQuest50001"); yield return null;
                var paid = Saved();
                Require(paid.gems == before.gems + 10 && paid.coins == before.coins &&
                    GameObject.Find("Notice").GetComponent<Text>().text.Contains("+10"), "Journal receipt or wallet");
            }
            else
            {
                Click("Quests"); yield return null;
            }
            var saved = Saved();
            Require(saved.teamLevel == 5 && saved.claimedCampaignQuests.Count(id => id == 50001) == 1 &&
                !ButtonNamed("ClaimQuest50001") && TeamSpiritRequirement(50002).Contains("5/10") &&
                GameObject.Find("CrystalBalance").GetComponent<Text>().text == $"Кристаллы: {saved.gems:N0}",
                "Restored journal, second target or wallet");
            GameObject.Find("QuestList").GetComponent<ScrollRect>().verticalNormalizedPosition = .4f;
            yield return new WaitForEndOfFrame();
            Capture(checkMode + "-next.png");
        }

        static string TeamSpiritRequirement(int questId) =>
            GameObject.Find("Quest" + questId).transform.Find("Requirement").GetComponent<Text>().text;
    }
}
#endif
