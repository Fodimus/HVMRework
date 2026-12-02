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
    public static class TeamSpiritQuestVerification
    {
        [MenuItem("Tools/Battle Arena/Verify team spirit quests")]
        public static void Run()
        {
            string folder = Path.Combine(Path.GetTempPath(), "battle-arena-team-quests-" + Guid.NewGuid().ToString("N"));
            try
            {
                var campaign = CampaignCatalog.Load();
                var progress = ProfileStores.OpenProgress(campaign, folder);
                var store = ProfileStores.OpenJourney(folder, () => throw new InvalidOperationException("Missing fixture"));
                var start = progress.CampaignQuestProgress.GetCampaignQuests().Single(q => q.LineId == 50);
                Check(start.Progress == 1 && start.Target == 5 && !start.Claimable, "Fresh team progress");
                campaign.TryGetTeamLevel(4, out var levelFour);
                campaign.TryGetStage(1, out var stage);
                store.Change(p =>
                {
                    p.teamLevel = 4;
                    p.teamExperience = levelFour.ExperienceRequired - 1;
                    p.completedStages.Add(1);
                    p.introductoryBattleWon = true;
                    p.teamRewardEarnedThrough = p.teamRewardClaimedThrough = 4;
                    p.claimedCampaignQuests = null;
                });
                Reject(() => progress.CampaignQuestProgress.ClaimCampaignQuest(50001));
                var attempt = progress.Enter(stage);
                progress.Finish(stage, attempt.token, true);
                Check(progress.Profile.teamLevel == 5 && progress.TeamLevelRewards.GetPendingTeamReward()?.Level == 5, "Real stage XP and level reward");
                long baseGems = progress.Profile.gems;
                var second = ProfileStores.OpenProgress(campaign, folder);
                Reject(() => progress.CampaignQuestProgress.ClaimCampaignQuest(50002));
                var pending = progress.Enter(stage);
                Reject(() => progress.CampaignQuestProgress.ClaimCampaignQuest(50001));
                progress.Finish(stage, pending.token, false);
                long baseGold = progress.Profile.coins;
                var first = progress.CampaignQuestProgress.ClaimCampaignQuest(50001);
                Check(first.Claimed && first.Title == "Командный дух: часть 1" && progress.Profile.gems == baseGems + 10 &&
                    progress.Profile.coins == baseGold && progress.TeamLevelRewards.GetPendingTeamReward()?.Level == 5, "Independent crystal receipt");
                second.CampaignQuestProgress.ClaimCampaignQuest(50001);
                Check(second.Profile.gems == baseGems + 10 && second.Profile.claimedCampaignQuests.Count(id => id == 50001) == 1,
                    "Stale claim paid again");
                var next = second.CampaignQuestProgress.GetCampaignQuests().Single(q => q.LineId == 50);
                Check(next.Id == 50002 && next.Progress == 5 && !next.Claimable, "Next threshold");
                store.Change(p => p.teamLevel = 350);
                for (int id = 50002; id <= 50070; id++)
                {
                    var receipt = progress.CampaignQuestProgress.ClaimCampaignQuest(id);
                    Check(receipt.Target == (id - 50000) * 5 && receipt.Rewards.Single().Type == 10, "Published tier " + id);
                }
                var restored = ProfileStores.OpenProgress(campaign, folder);
                var last = restored.CampaignQuestProgress.GetCampaignQuests().Single(q => q.LineId == 50);
                Check(last.Id == 50070 && last.Claimed && restored.Profile.gems == baseGems + 13705, "Completed 70-stage ledger");
                Debug.Log("Team spirit passed: stage XP to level 5, recoverable legacy profile, separate reward queue, 70 tiers and 13705 crystals.");
            }
            finally { if (Directory.Exists(folder)) Directory.Delete(folder, true); }
        }

        static void Reject(Action action)
        {
            try { action(); } catch (InvalidOperationException) { return; }
            throw new InvalidOperationException("An unavailable team spirit quest was redeemed.");
        }

        static void Check(bool condition, string message)
        {
            if (!condition) throw new InvalidOperationException("Team spirit verification: " + message);
        }
    }
}
