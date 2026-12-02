using System;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using UnityEditor;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Progression.Editor
{
    public static class TeamLevelRewardVerification
    {
        [MenuItem("Tools/Battle Arena/Verify team level rewards")]
        public static void Run()
        {
            var campaign = CampaignCatalog.Load();
            var directory = Path.Combine(Path.GetTempPath(), "team-reward-" + Guid.NewGuid().ToString("N"));
            Directory.CreateDirectory(directory);
            try
            {
                var progress = ProfileStores.OpenProgress(campaign, directory);
                Require(progress.TeamLevelRewards.GetPendingTeamReward() == null, "A new guest already has a level reward");
                for (int id = 1; id <= 4; id++)
                {
                    Require(campaign.TryGetStage(id, out var stage), "Missing campaign stage");
                    var attempt = progress.Enter(stage);
                    progress.Finish(stage, attempt.token, true);
                }
                var reloaded = ProfileStores.OpenProgress(campaign, directory);
                Require(reloaded.Profile.teamLevel == 3 && reloaded.TeamLevelRewards.GetPendingTeamReward()?.Level == 2, "Pending consecutive rewards after restart");
                Require(reloaded.CampaignQuestProgress.GetCampaignQuests().First(q => q.Id == 40001).Claimable, "The stage-four quest should also be available");
                long coins = reloaded.Profile.coins;
                int energy = reloaded.Profile.energy;
                reloaded.CampaignQuestProgress.ClaimCampaignQuest(40001);
                Require(reloaded.Profile.coins == coins && reloaded.Profile.energy == energy, "Quest took the team reward");
                bool rejected = false;
                try { reloaded.TeamLevelRewards.ClaimTeamLevelReward(3); }
                catch (InvalidOperationException) { rejected = true; }
                Require(rejected, "Should claim two before three");
                var two = reloaded.TeamLevelRewards.ClaimTeamLevelReward(2);
                Require(two.Claimed && two.SourceLevel == 1 && reloaded.Profile.coins == coins + 400 &&
                    reloaded.Profile.energy == energy + 4, "Acceptance for reaching level two");
                progress.TeamLevelRewards.ClaimTeamLevelReward(2);
                Require(progress.Profile.coins == coins + 400 && progress.TeamLevelRewards.GetPendingTeamReward()?.Level == 3, "Stale duplicate claim");
                var three = progress.TeamLevelRewards.ClaimTeamLevelReward(3);
                Require(three.Claimed && three.SourceLevel == 2 && progress.Profile.coins == coins + 1400 &&
                    progress.Profile.energy == energy + 8 && progress.TeamLevelRewards.GetPendingTeamReward() == null, "Acceptance for reaching level three");
                Require(ProfileStores.OpenProgress(campaign, directory).TeamLevelRewards.GetPendingTeamReward() == null, "Claim resurrected on restart");

                // A full guest crossed 8 -> 9 by claiming Conqueror on the web client.
                string fullPath=Path.Combine(directory,"conqueror-full-energy");
                var fullStore=ProfileStores.OpenJourney(fullPath,()=>PlayerJourney.Create(campaign,34, BattleArena.Infrastructure.ProfileStores.Now));
                long day=BattleArena.Portals.IslandRules.DayAt(BattleArena.Infrastructure.ProfileStores.Now);
                fullStore.Change(p=>
                {
                    p.teamLevel=p.teamRewardClaimedThrough=p.teamRewardEarnedThrough=8;
                    p.teamExperience=2;
                    p.coins=5028;
                    p.dailyQuests=new DailyQuestLedger { utcDay=day,campaignWins=10 };
                });
                var full=ProfileStores.OpenProgress(campaign,fullPath);
                full.DailyQuestProgress.ClaimDailyQuest(10,day);
                Require(full.Profile.teamLevel==9 && full.Profile.teamExperience==0 && full.Profile.coins==7028 &&
                    full.Profile.energy==34 && full.TeamLevelRewards.GetPendingTeamReward()?.Level==9,"Level 9 before explicit acceptance");
                full.TeamLevelRewards.ClaimTeamLevelReward(9);
                full=ProfileStores.OpenProgress(campaign,fullPath);
                full.TeamLevelRewards.ClaimTeamLevelReward(9);
                Require(campaign.TryGetTeamLevel(9,out var ninth) && ninth.MaxEnergy==34 &&
                    full.Profile.energy==38 && full.Profile.coins==10028,"Preserve the observed 38/34 after restart and duplicate acceptance");

                // A later quest was claimed while purchased energy was still above the cap.
                fullStore.Change(p=>
                {
                    p.teamExperience=3;
                    p.energy=155;
                    p.coins=5820;
                    p.gems=10;
                    p.dailyQuests.skillPurchases=10;
                });
                full=ProfileStores.OpenProgress(campaign,fullPath);
                full.DailyQuestProgress.ClaimDailyQuest(13,day);
                Require(full.Profile.teamLevel==10 && full.Profile.energy==155 && full.Profile.coins==6820,
                    "Raising the energy cap should preserve purchased energy before acceptance");
                full.TeamLevelRewards.ClaimTeamLevelReward(10);
                full=ProfileStores.OpenProgress(campaign,fullPath);
                Require(campaign.TryGetTeamLevel(10,out var tenth) && tenth.MaxEnergy==35 && full.Profile.energy==159 &&
                    full.Profile.coins==10820 && full.Profile.gems==10,"Observed level 10 totals with above-cap energy");

                CampaignProgress Fixture(string name, int level, int version, int lastPaid)
                {
                    string path = Path.Combine(directory, name);
                    Directory.CreateDirectory(path);
                    var profile = PlayerJourney.Create(campaign, 10, BattleArena.Infrastructure.ProfileStores.Now);
                    profile.version = version;
                    profile.teamLevel = level;
                    profile.coins = 20;
                    profile.teamRewardEarnedThrough = version == 2 ? 0 : level;
                    profile.teamRewardClaimedThrough = lastPaid;
                    File.WriteAllText(Path.Combine(path, "campaign-v1.json"), JsonUtility.ToJson(profile));
                    return ProfileStores.OpenProgress(campaign, path);
                }
                var legacy = Fixture("legacy", 3, 2, 0);
                Require(legacy.TeamLevelRewards.GetPendingTeamReward()?.Level == 2 && legacy.Profile.coins == 20 && legacy.Profile.energy == 10,
                    "Legacy upgrade should enqueue without paying");
                legacy.TeamLevelRewards.ClaimTeamLevelReward(2);
                Require(legacy.TeamLevelRewards.GetPendingTeamReward()?.Level == 3, "Legacy queue lost a level");
                var relics = Fixture("relic", 45, PlayerJourney.CurrentVersion, 44);
                var special = relics.TeamLevelRewards.ClaimTeamLevelReward(45);
                Require(special.Rewards.Any(r => r.Type == 12 && r.Amount == 50) && relics.Profile.relicCoins == 50 &&
                    relics.Profile.coins == 150020 && relics.Profile.energy == 45, "Source level 44 currencies");
                var platform = Fixture("platform", 9, PlayerJourney.CurrentVersion, 8);
                var platformReward = platform.TeamLevelRewards.ClaimTeamLevelReward(9);
#if UNITY_ANDROID && !UNITY_EDITOR
                Require(platformReward.Rewards.Any(r => r.Type == 100 && r.ItemId == 1000 && r.Amount == 1) &&
                    platform.Profile.teamRewardPairChests.Single().count == 1, "Android pair chest");
#else
                Require(platformReward.Rewards.All(r => r.Type != 100) &&
                    (platform.Profile.teamRewardPairChests == null || platform.Profile.teamRewardPairChests.Count == 0),
                    "Android-only chest appeared on desktop");
#endif
                Debug.Log("Team level rewards passed: explicit claims, consecutive queue, independent quest, migration, typed currencies and platform filter.");
            }
            finally { Directory.Delete(directory, true); }
        }

        private static void Require(bool value, string message)
        {
            if (!value) throw new InvalidOperationException("Team level reward verification failed: " + message);
        }
    }
}
