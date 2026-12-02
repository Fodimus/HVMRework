using System;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using BattleArena.Quests;
using UnityEditor;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Collection.Evolution.Editor
{
    public static class HeroEvolutionVerification
    {
        [Serializable]
        private sealed class RawPrices { public RawTier[] evolve_levels; }
        [Serializable]
        private sealed class RawTier { public int id, upgrade_fragments, upgrade_price; }

        [MenuItem("Tools/Battle Arena/Verify hero star evolution")]
        public static void Run()
        {
            var rules = HeroCollectionRules.Load();
            var source = Path.Combine(Application.dataPath, "BattleArena/Collection/Source~/evolve_levels.json");
            var prices = JsonUtility.FromJson<RawPrices>(File.ReadAllText(source)).evolve_levels.ToDictionary(p => p.id);
            int quotes = 0;
            foreach (var hero in rules.Heroes)
            {
                Require(!rules.TryGetEvolution(hero.UnitId, hero.InitialStars - 1, out _), "Below initial stars");
                for (int current = hero.InitialStars; current < rules.MaximumStars; current++)
                {
                    var target = prices[current + 1];
                    Require(rules.TryGetEvolution(hero.UnitId, current, out var quote)
                        && quote.SoulStoneId == hero.SoulStoneId && quote.TargetStars == current + 1
                        && quote.StonesRequired == target.upgrade_fragments && quote.GoldRequired == target.upgrade_price,
                        $"Source prices at unit {hero.UnitId}, tier {current + 1}");
                    quotes++;
                }
                Require(!rules.TryGetEvolution(hero.UnitId, rules.MaximumStars, out _), "Past final stars");
            }
            Require(quotes == 3616, "Source quote coverage");
            Require(HeroStoneOrigins.GetText(666).Contains("акциях") && HeroStoneOrigins.GetText(689).Contains("16-го")
                && HeroStoneOrigins.GetText(718).Contains("предложении") && HeroStoneOrigins.GetText(4) == string.Empty,
                "Quantum origins must come from individual evidence");
            Require(rules.Heroes.Count(h => HeroStoneOrigins.GetText(h.UnitId).Length > 0) == 8, "Observed origin coverage");
            string directory = Path.Combine(Path.GetTempPath(), "battle-arena-evolve-" + Guid.NewGuid().ToString("N"));
            try
            {
                var campaign = CampaignCatalog.Load();
                var service = ProfileStores.OpenProgress(campaign, directory);
                var store = ProfileStores.OpenJourney(directory, () => throw new InvalidOperationException("Missing profile"));
                var questCatalog = CampaignQuestCatalog.Load();
                var road = questCatalog.FindByRewardItem(127).Where(q => q.LineId == 40)
                    .OrderBy(q => q.Id).TakeWhile(q => q.Id <= 40013).ToArray();
                Require(road.Length == 12 && road.Last().StageId == 55, "Raven's early quantum sources");
                // Isolate the real quest redemption and purchase paths from the time taken to play 55 battles.
                store.Change(p => p.completedStages.AddRange(Enumerable.Range(1, 55)));
                service.CampaignQuestProgress.ClaimCampaignQuest(40001);
                store.Change(p =>
                {
                    p.items.Single(i => i.id == 127).count = 3;
                    p.items.Add(new ItemQuantity { id = 127, count = 7 });
                });
                service.HeroRecruitment.PurchaseHero(4, 0);
                foreach (var quest in road.Skip(1).Take(road.Length - 2)) service.CampaignQuestProgress.ClaimCampaignQuest(quest.Id);
                Require(service.Profile.GetItemCount(127) == 48, "After stage 51");
                store.Change(p =>
                {
                    p.coins = 40000;
                    p.items.Single(i => i.id == 127).count = 19;
                    p.items.Add(new ItemQuantity { id = 127, count = 29 });
                    Require(!p.TrySpendItem(127, 50) && p.items.Where(i => i.id == 127)
                        .Select(i => i.count).SequenceEqual(new long[] {19, 29}), "Insufficient split stock mutated in memory");
                });
                Reject(() => service.HeroRecruitment.PurchaseHero(4, 1));
                var afterShortage = store.Load();
                Require(afterShortage.coins == 40000 && afterShortage.Hero(4).stars == 1
                    && afterShortage.GetItemCount(127) == 48, "Missing stones changed wallet, hero or bag");
                service.CampaignQuestProgress.ClaimCampaignQuest(40013);
                Require(service.Profile.GetItemCount(127) == 52, "After stage 55");
                store.Change(p =>
                {
                    p.coins = 39999;
                    p.Hero(4).level = 10;
                    p.Hero(4).experience = 2;
                });
                Reject(() => service.HeroRecruitment.PurchaseHero(4, 1));
                Require(store.Load().GetItemCount(127) == 52, "Failed price check consumed quanta");
                store.Change(p => p.coins = 40000);
                service.HeroRecruitment.PurchaseHero(4, 1);
                Reject(() => service.HeroRecruitment.PurchaseHero(4, 1));
                var saved = ProfileStores.OpenProgress(campaign, directory).Profile;
                var raven = saved.Hero(4);
                Require(raven.stars == 2 && raven.rank == 1 && raven.level == 10 && raven.experience == 2
                    && saved.coins == 0 && saved.items.Single(i => i.id == 127).count == 2, "Committed evolution");
                Debug.Log($"Hero evolution passed: {quotes} published quotes and Raven's 52 quanta through stage 55.");
            }
            finally { if (Directory.Exists(directory)) Directory.Delete(directory, true); }
        }

        private static void Reject(Action action)
        {
            try { action(); } catch (InvalidOperationException) { return; }
            throw new InvalidOperationException("An invalid evolution was accepted.");
        }

        private static void Require(bool ok, string detail)
        {
            if (!ok) throw new InvalidOperationException("Hero evolution check failed: " + detail);
        }
    }
}
