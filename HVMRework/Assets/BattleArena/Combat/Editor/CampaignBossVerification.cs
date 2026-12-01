using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using UnityEditor;
using UnityEngine;

namespace BattleArena.Combat.Editor
{
    public static class CampaignBossVerification
    {
        [MenuItem("Tools/Battle Arena/Verify campaign boss units")]
        public static void Run()
        {
            var campaign = CampaignCatalog.Load();
            var fighters = FighterCatalog.Load();
            Require(campaign.TryGetStage(1, out var first) && campaign.TryGetStage(3, out _), "Missing campaign stages");
            var darkLord = first.Waves[2].Enemies.Single(e => e.IsBoss);
            Require(darkLord.UnitId == 19 && darkLord.Slot == 1 && !darkLord.ShowAsBoss &&
                darkLord.VisualSizePercent == 120 && darkLord.StartingEnergy == 400 &&
                darkLord.HealthMultiplier == 1.6f && darkLord.DamageMultiplier == .5f, "First boss position");
            var marked = campaign.Stages.Where(s => s.Waves.Any(w => w.Enemies.Any(e => e.ShowAsBoss))).ToArray();
            Require(marked.Select(s => s.Id).OrderBy(id => id).SequenceEqual(new[] {3, 5, 9, 13, 18}), "GUI boss stages");
            var hunter = marked.Single(s => s.Id == 3).Waves[2].Enemies.Single(e => e.ShowAsBoss);
            Require(hunter.UnitId == 10 && hunter.Slot == 4 && hunter.IsBoss && hunter.VisualScale == 1.4f &&
                hunter.HealthMultiplier == 2.4f && hunter.StartingEnergy == 400, "First marked boss");
            var demon = marked.Single(s => s.Id == 18).Waves[2].Enemies.Single(e => e.ShowAsBoss);
            Require(demon.UnitId == 524 && demon.VisualSizePercent == 160, "Chapter one final wave");
            Require(campaign.Stages.SelectMany(s => s.Waves).SelectMany(w => w.Enemies)
                .Count(e => e.VisualSizePercent > 0) == 9, "Assigned wave size modifiers");
            var wave = new CampaignStage { Id = first.Id, Waves = new[] { first.Waves[2] } };
            var battle = new BattleSession(fighters, campaign, wave, new[] { 1 });
            var spawned = battle.Enemies.Single(e => e.IsBoss);
            Require(spawned.UnitId == 19 && spawned.VisualScale == 1.2f && spawned.Energy == 400 &&
                battle.Enemies.Where(e => !e.IsBoss).All(e => e.VisualScale == 1), "Runtime boss and regular spawn");

            var normal = FirstHits(fighters, campaign, darkLord, 1);
            var scaled = FirstHits(fighters, campaign, darkLord, darkLord.DamageMultiplier);
            Require(normal[191] > 1 && Math.Abs(.5f * normal[191] - scaled[191]) <= 1 &&
                normal[190] > 1 && normal[190] == scaled[190], "PD wave modifier changed the magical ultimate");
            Debug.Log($"Campaign boss verification passed: stage 3 Hunter, stage 18 Demon. " +
                $"Dark Lord physical 191 {normal[191]}/{scaled[191]}, magic 190 {normal[190]}/{scaled[190]}.");
        }

        static Dictionary<int, float> FirstHits(FighterCatalog fighters, CampaignCatalog campaign, CampaignEnemy boss, float physical)
        {
            // Large HP and full starting energy isolate the two real skills before either side dies.
            var enemy = new CampaignEnemy { UnitId = boss.UnitId, Level = boss.Level, Stars = boss.Stars,
                Slot = boss.Slot, IsBoss = true, HealthMultiplier = 100, StartingEnergy = 1000, DamageMultiplier = physical };
            var stage = new CampaignStage { Id = 1, TimeoutSeconds = 120,
                Waves = new[] { new CampaignWave { Id = 1, Enemies = new[] { enemy } } } };
            var battle = new BattleSession(fighters, campaign, stage, new[] { 1 }, _ => 25);
            var hits = new Dictionary<int, float>();
            battle.EventRaised += e =>
            {
                if (e.Kind == BattleEventKind.Damage && e.Actor == battle.Enemies[0] &&
                    (e.SkillId == 190 || e.SkillId == 191) && !hits.ContainsKey(e.SkillId))
                    hits.Add(e.SkillId, e.Amount);
            };
            for (int i = 0; i < 3600 && hits.Count < 2 && battle.Status == BattleStatus.Running; i++)
                battle.Tick(1f / 30);
            Require(hits.Count == 2, "Missing physical attack 191 or magical ultimate 190");
            return hits;
        }

        static void Require(bool condition, string message)
        {
            if (!condition) throw new InvalidOperationException("Campaign boss verification: " + message);
        }
    }
}
