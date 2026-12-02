using System;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEditor;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Quests.Editor
{
    public static class CampaignQuestVerification
    {
        [MenuItem("Tools/Battle Arena/Verify campaign quest rewards")]
        public static void Run()
        {
            var campaign = CampaignCatalog.Load();
            var catalog = CampaignQuestCatalog.Load();
            var directory = Path.Combine(Path.GetTempPath(), "battle-arena-quests-" + Guid.NewGuid().ToString("N"));
            Directory.CreateDirectory(directory);
            try
            {
                var progress = ProfileStores.OpenProgress(campaign, directory);
                var original = progress.CampaignQuestProgress.GetCampaignQuests();
                Require(original.Select(q => q.Id).SequenceEqual(new[] { 40001, 3001, 22001, 25001, 50001, 30001, 60001 }), "Starting quest lines");
                Require(original.All(q => !q.Claimable), "Fresh guest could claim campaign rewards");
                var explorer = original[0];
                Require(explorer.StageId == 4 && explorer.Title == "Исследователь: часть 1" &&
                    explorer.Rewards.Single().ItemId == 127 && explorer.Rewards.Single().Amount == 10, "First reward");
                Require(catalog.FindByRewardItem(127).Any(q => q.Id == 40001) &&
                    catalog.FindByRewardItem(-1).Count == 0, "Reward lookup");
                RequireBlocked(progress, 40001);
                for (int stageId = 1; stageId <= 4; stageId++)
                {
                    Require(campaign.TryGetStage(stageId, out var stage), "Missing stage " + stageId);
                    var attempt = progress.Enter(stage);
                    progress.Finish(stage, attempt.token, true);
                    Require(progress.CampaignQuestProgress.GetCampaignQuests()[0].Claimable == (stageId == 4), "Stage eligibility " + stageId);
                }
                RequireBlocked(progress, 40002);
                var other = ProfileStores.OpenProgress(campaign, directory);
                long before = CountStones(progress.Profile);
                var receipt = progress.CampaignQuestProgress.ClaimCampaignQuest(40001);
                Require(receipt.Claimed && CountStones(progress.Profile) == before + 10, "Claim did not grant ten stones");
                var repeat = other.CampaignQuestProgress.ClaimCampaignQuest(40001);
                Require(repeat.Claimed && CountStones(other.Profile) == before + 10, "Repeated or stale claim duplicated reward");
                var loaded = ProfileStores.OpenProgress(campaign, directory);
                Require(loaded.CampaignQuestProgress.GetCampaignQuests()[0].Id == 40002 && !loaded.CampaignQuestProgress.GetCampaignQuests()[0].Claimable &&
                    CountStones(loaded.Profile) == before + 10, "Claim did not survive reopening save");
                var oldProfile = new PlayerJourney { teamLevel = 1, claimedCampaignQuests = null };
                oldProfile.completedStages.Add(4);
                Require(catalog.Current(oldProfile)[0].Claimable, "Legacy cleared stage should be recognized");
                Require(catalog.Current(oldProfile).First(q => q.LineId == 30).RequirementText.Contains("Храм Грома"),
                    "Hard line should explain its prerequisite");
                Debug.Log("Campaign quest verification passed: stage 4, 10 Raven stones, retry, persistence and legacy migration.");
            }
            finally { Directory.Delete(directory, true); }
        }

        private static long CountStones(PlayerJourney profile) => profile.items.FirstOrDefault(i => i.id == 127)?.count ?? 0;

        private static void RequireBlocked(CampaignProgress progress, int id)
        {
            try { progress.CampaignQuestProgress.ClaimCampaignQuest(id); }
            catch (InvalidOperationException) { return; }
            throw new InvalidOperationException("Unexpected quest claim: " + id);
        }

        private static void Require(bool condition, string message)
        {
            if (!condition) throw new InvalidOperationException("Campaign quest verification failed: " + message);
        }
    }
}
