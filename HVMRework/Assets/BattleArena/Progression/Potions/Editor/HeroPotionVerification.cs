using System;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using UnityEditor;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Progression.Editor
{
    public static class HeroPotionVerification
    {
        [MenuItem("Tools/Battle Arena/Verify hero experience potions")]
        public static void Run()
        {
            var campaign = CampaignCatalog.Load();
            var directory = Path.Combine(Path.GetTempPath(), "battle-arena-potions-" + Guid.NewGuid().ToString("N"));
            try
            {
                var game = ProfileStores.OpenProgress(campaign, directory);
                var empty = game.HeroPotions.GetHeroPotions(4);
                Require(empty.All(p => !p.CanUse && p.Owned == 0), "Fresh profile received unearned potions");
                Require(empty.Select(p => p.ItemId).SequenceEqual(new[] { 169, 218, 290, 440 })
                    && empty.Select(p => p.Experience).SequenceEqual(new[] { 24, 120, 600, 3000 }), "Potion table");

                var seed = ProfileStores.OpenJourney(directory, () => throw new InvalidOperationException("Lost test profile"));
                seed.Change(p =>
                {
                    p.heroes.Add(new HeroProgress { unitId = 4, level = 1 });
                    p.items.Add(new ItemQuantity { id = 169, count = 0 });
                    p.items.Add(new ItemQuantity { id = 169, count = 2 });
                });
                game.HeroPotions.UseHeroPotion(4, 169);
                var reopened = ProfileStores.OpenProgress(campaign, directory);
                Require(reopened.Profile.Hero(4).level == 3 && reopened.Profile.Hero(4).experience == 4,
                    "A 24 XP potion should leave level-one Raven at level three, 4/20");
                Require(reopened.HeroPotions.GetHeroPotions(4).Single(p => p.ItemId == 169).Owned == 1, "First consumption");
                Reject(() => reopened.HeroPotions.UseHeroPotion(4, 158)); // Titan potion.
                Reject(() => reopened.HeroPotions.UseHeroPotion(999999, 169));
                Reject(() => reopened.HeroPotions.UseHeroPotion(4, 218));
                seed.Change(p => p.attempt = new StageAttempt { token = "pending", stageId = 1, team = new[] {4} });
                Reject(() => reopened.HeroPotions.UseHeroPotion(4, 169));
                seed.Change(p =>
                {
                    p.attempt = null;
                    p.teamLevel = 14;
                    p.Hero(4).level = 16;
                    p.Hero(4).experience = 44;
                    p.AddItem(218, 4);
                });
                game.HeroPotions.UseHeroPotion(4, 218, 4);
                Require(game.Profile.Hero(4).level == 17 && game.Profile.Hero(4).experience == 54,
                    "Crossing the team cap should retain the dose remainder");
                Reject(() => game.HeroPotions.UseHeroPotion(4, 218, 4));
                game.HeroPotions.UseHeroPotion(4, 218, 3);
                Reject(() => game.HeroPotions.UseHeroPotion(4, 218, 2));
                var saved = ProfileStores.OpenProgress(campaign, directory);
                Require(saved.Profile.Hero(4).experience == 110 && saved.Profile.GetItemCount(218) == 2,
                    "A second dose should fill the bar once, including after a restart");
                seed.Change(p => p.teamLevel = 16);
                saved.HeroPotions.UseHeroPotion(4, 169);
                Require(saved.Profile.Hero(4).level == 18 && saved.Profile.Hero(4).experience == 24,
                    "Raising the team cap should preserve banked experience");
                seed.Change(p => {
                    p.teamLevel = 1; p.Hero(4).level = 9; p.Hero(4).experience = 46;
                    p.AddItem(169, 1); p.AddItem(440, 2);
                });
                saved.HeroPotions.UseHeroPotion(4, 169);
                Require(saved.Profile.Hero(4).level == 10 && saved.Profile.Hero(4).experience == 0,
                    "An exact crossing should leave an empty bar");
                saved.HeroPotions.UseHeroPotion(4, 440);
                Reject(() => saved.HeroPotions.UseHeroPotion(4, 440));
                Require(saved.Profile.Hero(4).experience == saved.HeroExperienceRequired(10) &&
                    saved.Profile.GetItemCount(440) == 1, "A large dose must respect the full bar");
                Debug.Log("Hero potions passed: team cap, overfill, stock validation, persistence and reopening the cap.");
            }
            finally { if (Directory.Exists(directory)) Directory.Delete(directory, true); }
        }

        private static void Reject(Action use)
        {
            try { use(); }
            catch (InvalidOperationException) { return; }
            throw new InvalidOperationException("An invalid potion use was accepted.");
        }

        private static void Require(bool condition, string message)
        {
            if (!condition) throw new InvalidOperationException("Hero potion verification failed: " + message);
        }
    }
}
