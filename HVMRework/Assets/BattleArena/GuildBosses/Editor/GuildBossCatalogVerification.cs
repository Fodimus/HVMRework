using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Presentation;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.SceneManagement;
using UnityEngine.UI;

namespace BattleArena.GuildBosses.Editor
{
    public static class GuildBossCatalogVerification
    {
        [MenuItem("Tools/Battle Arena/Verify guild Hydra catalog and attacks")]
        public static void Run()
        {
            var catalog = GuildBossCatalog.Load();
            Require(catalog.UnitId == 15001 && catalog.RequiredTeamLevel == 10 && catalog.Levels.Count == 39, "catalog");
            Require(!catalog.TryGetLevel(0, out _) && !catalog.TryGetLevel(40, out _), "level bounds");
            Require(catalog.Abilities.Count == 14 && catalog.Abilities.All(a => a.MinimumLevel == 1)
                && catalog.Abilities.All(a => a.Id != 11), "ability pool");
            var encounter = catalog.BuildEncounter(120);
            Require(encounter.TimeoutSeconds == 120 && encounter.Waves.Length == 39, "one timer and all levels");
            for (int i = 0; i < catalog.Levels.Count; ++i)
            {
                var row = catalog.Levels[i];
                var wave = encounter.Waves[i];
                var npc = wave.Enemies.Single();
                Require(wave.Id == row.Level && wave.Background == "bg_ch_2_st_6" && npc.UnitId == 15001 && npc.IsBoss,
                    "level or actor " + row.Level);
                Require(npc.Level == row.AbilityLevel && npc.FixedStats.Health == row.Health &&
                    npc.FixedStats.Attack == row.Damage && npc.FixedStats.Magic == row.Damage &&
                    npc.FixedStats.Armor == row.Armor && npc.FixedStats.Resistance == row.Resistance &&
                    npc.FixedStats.AbilityLevel == row.AbilityLevel && Math.Abs(npc.VisualScale - row.Scale) < .0001f,
                    "level stats " + row.Level);
                Require(row.Skin == (row.Level < 6 ? 0 : row.Level < 12 ? 1 : 2) &&
                    npc.FigureForm == row.Skin, "skin thresholds");
            }
            Require(catalog.Levels[38].Health == 80000000 && catalog.Levels[38].Damage == 1466667, "last level");
            var fighters = FighterCatalog.Load();
            var campaign = CampaignCatalog.Load();
            var battle = new BattleSession(fighters, campaign, encounter, new[] { 1, 2, 45 }, _ => 55);
            var hydra = battle.Enemies.Single();
            Require(hydra.MaxHealth == 60000 && hydra.GetAttribute("PHYSICAL_DAMAGE") == 800 &&
                hydra.GetAttribute("PHYSICAL_ARMOR") == 10 && hydra.GetAttribute("MAGIC_RESISTANCE") == 10,
                "first level at runtime");
            Require(hydra.TryGetAbility(150011, out var first) && first.Level == 11 && first.Number("base_value") == 1800,
                "first level attack growth");
            var hit = new HashSet<int>();
            battle.EventRaised += e =>
            {
                if (e.Kind == BattleEventKind.Damage && e.Actor == hydra && e.SkillId == 150011 && e.Amount > 0)
                    hit.Add(e.Target.UnitId);
            };
            for (int i = 0; i < 240 && hit.Count < 3 && battle.Status == BattleStatus.Running; ++i)
                battle.Tick(1f / 30);
            Require(hit.SetEquals(new[] { 1, 2, 45 }), "the Hydra's attack must reach all three heroes in range");
            var partial = new BattleSession(fighters, campaign, catalog.BuildBattle(2, 10000), new[] { 1 });
            var second = partial.Enemies.Single();
            Require(second.MaxHealth == 110000 && second.Health == 10000 && second.GetAttribute("PHYSICAL_DAMAGE") == 1380
                && second.TryGetAbility(150011, out var next) && next.Level == 20 && next.Number("base_value") == 2700,
                "second level and partial HP");
            var advance = catalog.BuildEncounter(120);
            advance.Waves[0].Enemies[0].FixedStats.StartingHealth = 1;
            var resumed = new BattleSession(fighters, campaign, advance, new[] { 1, 2, 45 }, _ => 100);
            for (int i = 0; i < 480 && resumed.Status == BattleStatus.Running && resumed.WaveNumber == 1; ++i)
                resumed.Tick(1f / 30);
            Require(resumed.WaveNumber == 2 && resumed.Enemies.Single().MaxHealth == 110000, "advance in a single battle");
            VerifyFigures(catalog, campaign, fighters);
            Debug.Log("Guild Hydra verification passed: 39 levels, area hit on three heroes, skill levels 11/20, " +
                "level transition and three animated forms displayed.");
        }

        static void VerifyFigures(GuildBossCatalog catalog, CampaignCatalog campaign, FighterCatalog fighters)
        {
            var scene = EditorSceneManager.NewPreviewScene();
            try
            {
                // Inspect the actual idle and attack sheet selected by the normal figure presenter.
                var figure = typeof(CampaignView).GetMethod("Figure", System.Reflection.BindingFlags.NonPublic |
                    System.Reflection.BindingFlags.Instance);
                var host = new GameObject("Guild Hydra figure test", typeof(RectTransform));
                SceneManager.MoveGameObjectToScene(host, scene);
                var view = host.AddComponent<CampaignView>();
                foreach (int level in new[] { 1, 6, 12 })
                {
                    var row = catalog.Levels[level - 1];
                    var boss = new BattleSession(fighters, campaign, catalog.BuildBattle(level, row.Health),
                        new[] { 1 }).Enemies.Single();
                    var group = new GameObject("level " + level, typeof(RectTransform));
                    group.transform.SetParent(host.transform, false);
                    var anim = figure.Invoke(view, new object[] { (RectTransform)group.transform, boss.UnitId,
                        boss.FigureForm, true, 100f, 100f, 90f, 0f });
                    var image = group.GetComponentInChildren<RawImage>();
                    string prefix = row.Skin == 0 ? "15001" : "15001_" + row.Skin;
                    Require(anim != null && image && image.texture && image.texture.name == prefix + "_idle" &&
                        image.texture.width == 1024 && image.texture.height == 512, "idle image, level " + level);
                    anim.GetType().GetMethod("StartAction").Invoke(anim, new object[] { 150011, 3f });
                    Require(image.texture.name == prefix + "_atk", "attack image, level " + level);
                }
            }
            finally { EditorSceneManager.ClosePreviewScene(scene); }
        }

        static void Require(bool value, string rule)
        {
            if (!value) throw new InvalidOperationException("Guild Hydra: " + rule);
        }
    }
}
