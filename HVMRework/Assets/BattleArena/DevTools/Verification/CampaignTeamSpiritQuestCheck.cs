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
    internal sealed class CampaignTeamSpiritQuestCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignTeamSpiritQuestCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareTeamSpiritQuestCheck()
        {
            if (File.Exists(Path.Combine(core.folder, "campaign-v1.json"))) return;
            var campaign = CampaignCatalog.Load();
            CampaignPlayerCheck.Require(campaign.TryGetTeamLevel(4, out var row), "Missing level-four data");
            var store = ProfileStores.OpenJourney(core.folder, () => PlayerJourney.Create(campaign, row.MaxEnergy, BattleArena.Infrastructure.ProfileStores.Now));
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

        internal IEnumerator RunTeamSpiritQuestCheck()
        {
            yield return CampaignPlayerCheck.AwaitButton("Quests");
            if (core.checkMode == "team-spirit")
            {
                CampaignPlayerCheck.Click("Quests"); yield return null;
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("ClaimQuest50001") && TeamSpiritRequirement(50001).Contains("4/5"),
                    "A level-four team should still need one level");
                CampaignPlayerCheck.Click("Back"); yield return null;
                var play = core.CampaignChapterCheck.PlayChapterStage(1);
                while (play.MoveNext()) yield return play.Current;
                var before = core.Saved();
                CampaignPlayerCheck.Require(before.teamLevel == 5 && before.teamRewardClaimedThrough == 5, "Campaign did not grant level 5");
                CampaignPlayerCheck.Click("Quests"); yield return CampaignPlayerCheck.AwaitButton("ClaimQuest50001");
                GameObject.Find("QuestList").GetComponent<ScrollRect>().verticalNormalizedPosition = .4f;
                yield return new WaitForEndOfFrame();
                core.Capture("team-spirit-ready.png");
                CampaignPlayerCheck.Click("ClaimQuest50001"); yield return null;
                var paid = core.Saved();
                CampaignPlayerCheck.Require(paid.gems == before.gems + 10 && paid.coins == before.coins &&
                    GameObject.Find("Notice").GetComponent<Text>().text.Contains("+10"), "Journal receipt or wallet");
            }
            else
            {
                CampaignPlayerCheck.Click("Quests"); yield return null;
            }
            var saved = core.Saved();
            CampaignPlayerCheck.Require(saved.teamLevel == 5 && saved.claimedCampaignQuests.Count(id => id == 50001) == 1 &&
                !CampaignPlayerCheck.ButtonNamed("ClaimQuest50001") && TeamSpiritRequirement(50002).Contains("5/10") &&
                GameObject.Find("CrystalBalance").GetComponent<Text>().text == $"Кристаллы: {saved.gems:N0}",
                "Restored journal, second target or wallet");
            GameObject.Find("QuestList").GetComponent<ScrollRect>().verticalNormalizedPosition = .4f;
            yield return new WaitForEndOfFrame();
            core.Capture(core.checkMode + "-next.png");
        }

        internal 
        static string TeamSpiritRequirement(int questId) =>
            GameObject.Find("Quest" + questId).transform.Find("Requirement").GetComponent<Text>().text;
    }
}
#endif
