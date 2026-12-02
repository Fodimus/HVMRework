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
    public static class HeroQuestVerification
    {
        [MenuItem("Tools/Battle Arena/Verify hero progression quests")]
        public static void Run()
        {
            var campaign = CampaignCatalog.Load();
            var directory = Path.Combine(Path.GetTempPath(), "battle-arena-heroquests-" + Guid.NewGuid().ToString("N"));
            try
            {
                var service = ProfileStores.OpenProgress(campaign, directory);
                var start = service.CampaignQuestProgress.GetCampaignQuests();
                Check(start.Single(q => q.Id == 22001).Progress == 3 && start.Single(q => q.Id == 25001).Progress == 0,
                    "Starter roster and white ranks");
                var seed = ProfileStores.OpenJourney(directory, () => throw new InvalidOperationException("Profile missing"));
                seed.Change(p =>
                {
                    p.coins = 100000;
                    var thunder = p.Hero(1);
                    thunder.level = 70;
                    thunder.rank = 7;
                    var fighter = FighterCatalog.Load();
                    Check(fighter.TryGetFighter(1, out var def), "Thunder missing");
                    var active = def.AssignedSkills[0];
                    thunder.trainedSkills.Add(new LearnedSkill { skillId = active.SkillId, level = 5 });
                    var advanced = def.AssignedSkills.First(s => s.Fields.TryGetNumber("init_level", out double free) && free > 1);
                    advanced.Fields.TryGetNumber("init_level", out double initial);
                    thunder.trainedSkills.Add(new LearnedSkill { skillId = advanced.SkillId, level = (int)initial });
                });
                service = ProfileStores.OpenProgress(campaign, directory);
                Check(service.CampaignQuestProgress.GetCampaignQuests().Single(q => q.Id == 3001).Progress == 4, "Legacy purchase recovery");
                service.Train(1, 0);
                Check(service.CampaignQuestProgress.GetCampaignQuests().Single(q => q.Id == 3001).Progress == 5, "First purchase after migration");
                service.Train(1, 0);
                Check(service.CampaignQuestProgress.GetCampaignQuests().Single(q => q.Id == 3001).Claimable, "Six purchases");
                long gems = service.Profile.gems;
                var stale = ProfileStores.OpenProgress(campaign, directory);
                Check(service.CampaignQuestProgress.ClaimCampaignQuest(3001).Claimed && service.Profile.gems == gems + 60, "Gem award");
                Check(stale.CampaignQuestProgress.ClaimCampaignQuest(3001).Claimed && stale.Profile.gems == gems + 60, "Duplicate gem grant");

                seed.Change(p =>
                {
                    p.heroes.Add(new HeroProgress { unitId = 4, rank = 2 });
                    p.heroes.Add(new HeroProgress { unitId = 5, rank = 3 });
                    p.heroes.Add(new HeroProgress { unitId = 6, rank = 2 });
                    p.Hero(2).rank = 2;
                    p.attempt = new StageAttempt { team = new[] { 1 }, stageId = 1, token = "quest-test" };
                });
                service = ProfileStores.OpenProgress(campaign, directory);
                Check(!service.CampaignQuestProgress.GetCampaignQuests().Single(q => q.Id == 25001).Claimable, "Reward during a pending battle");
                seed.Change(p => p.attempt = null);
                var itemCount = service.Profile.items.FirstOrDefault(i => i.id == 169)?.count ?? 0;
                Check(service.CampaignQuestProgress.ClaimCampaignQuest(22001).Claimed, "Six unique heroes");
                Check(service.Profile.items.Single(i => i.id == 169).count == itemCount + 10, "Potion reward");
                long gold = service.Profile.coins;
                Check(service.CampaignQuestProgress.ClaimCampaignQuest(25001).Claimed && service.Profile.coins == gold + 3000, "Five green heroes");
                var next = ProfileStores.OpenProgress(campaign, directory).CampaignQuestProgress.GetCampaignQuests();
                Check(next.Single(q => q.Id == 22002).Progress == 6 && !next.Single(q => q.Id == 22002).Claimable,
                    "Next roster threshold");
                Check(next.Single(q => q.Id == 25002).Claimable, "Heroes above the requested rank count");
                Debug.Log("Hero quest verification passed: legacy skills, retry-safe currencies, rank, collection, pending battle.");
            }
            finally { if (Directory.Exists(directory)) Directory.Delete(directory, true); }
        }

        private static void Check(bool ok, string detail)
        {
            if (!ok) throw new InvalidOperationException("Hero quest verification failed: " + detail);
        }
    }
}
