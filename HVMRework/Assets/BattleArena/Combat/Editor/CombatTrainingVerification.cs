using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEditor;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Combat.Editor
{
    public static class CombatTrainingVerification
    {
        [MenuItem("Tools/Battle Arena/Verify purchased skill effects")]
        public static void Run()
        {
            var fighters = FighterCatalog.Load();
            var campaign = CampaignCatalog.Load();
            var directory = Path.Combine(Path.GetTempPath(), "battle-arena-train-" + Guid.NewGuid().ToString("N"));
            Directory.CreateDirectory(directory);
            try
            {
                var progress = ProfileStores.OpenProgress(campaign, directory);
                foreach (var heroId in new[] { 1, 2, 45 })
                {
                    Verify(fighters.TryGetFighter(heroId, out var definition), "Missing starter");
                    int skillId = definition.AssignedSkills[0].SkillId;
                    var before = Cast(fighters, campaign, progress.Profile, heroId, skillId);
                    long oldCoins = progress.Profile.coins;
                    int oldPoints = progress.Profile.skillPoints;
                    progress.Train(heroId, 0);
                    progress = ProfileStores.OpenProgress(campaign, directory);
                    Verify(progress.Profile.coins == oldCoins - 100 && progress.Profile.skillPoints == oldPoints - 1 &&
                        progress.Profile.Hero(heroId).SkillLevelOverride(skillId) == 2, "Purchase after reopening save");
                    var after = Cast(fighters, campaign, progress.Profile, heroId, skillId);
                    Verify(before.Level == 1 && after.Level == 2 && before.Count == after.Count &&
                        after.First > before.First, "Purchased skill did not change the actual first impact for " + heroId);
                    if (heroId == 1)
                        Verify(before.Stuns == 0 && after.Stuns == 1, "Thunder no longer crosses the level-2 stun threshold");
                    Debug.Log($"Skill {skillId}: level 1/2 first impact {before.First}/{after.First}, " +
                        $"impacts {before.Count}/{after.Count}, stuns {before.Stuns}/{after.Stuns}.");
                }
            }
            finally { Directory.Delete(directory, true); }
        }

        private sealed class ImpactSample
        {
            public int Level, Count, Stuns;
            public float First;
        }

        private static ImpactSample Cast(FighterCatalog catalog, CampaignCatalog campaign, PlayerJourney profile,
            int unitId, int skillId)
        {
            // A level-2 opponent distinguishes Thunder's two guaranteed-control thresholds. Extra HP
            // keeps each damage event clear of the overkill cap; the real opponent deals ordinary hits.
            var stage = new CampaignStage { Id = 1, EnergyGainMultiplier = 1.5f, TimeoutSeconds = 180,
                Waves = new[] { new CampaignWave { Id = 1, Enemies = new[] { new CampaignEnemy {
                    UnitId = 168, Level = 2, Stars = 1, Slot = 1, HealthMultiplier = 50, DamageMultiplier = 1 } } } } };
            var battle = new BattleSession(catalog, campaign, stage, new[] { unitId }, id => profile.Hero(id).level,
                id => profile.Hero(id).equipment, id => profile.Hero(id).rank, (id, skill) => profile.Hero(id).SkillLevelOverride(skill));
            var fighter = battle.Heroes.Single();
            Verify(fighter.TryGetAbility(skillId, out var ability), "The learned skill is absent in the battle");
            var result = new ImpactSample { Level = ability.Level };
            battle.EventRaised += e =>
            {
                if (e.SkillId != skillId || e.Actor != fighter) return;
                if (e.Kind == BattleEventKind.Stun) result.Stuns++;
                if (e.Kind != BattleEventKind.Damage && e.Kind != BattleEventKind.Heal) return;
                if (result.Count++ == 0) result.First = e.Amount;
            };
            for (int frame = 0; frame < 3600 && !fighter.CanUseUltimate && battle.Status == BattleStatus.Running; frame++)
                battle.Tick(1f / 30);
            Verify(battle.TryUseUltimate(unitId), "Natural energy did not enable the manual ultimate");
            battle.Tick(3);
            int expectedCount = unitId == 2 ? 5 : unitId == 45 ? 4 : 1;
            Verify(result.Count == expectedCount && result.First > 0, "Missing damage/healing impulses");
            return result;
        }

        private static void Verify(bool valid, string message)
        {
            if (!valid) throw new InvalidOperationException("Purchase simulation verification failed: " + message);
        }
    }
}
