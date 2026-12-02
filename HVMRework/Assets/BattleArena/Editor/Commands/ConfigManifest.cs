using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using Unity.Pipeline.Commands;
using UnityEditor;
using UnityEngine;

namespace BattleArena.Editor.Commands
{
    // Generates the GreenT ConfigTools manifest of every published game table (BattleArena/GameConfig):
    // one folder per RequestType category, one file per table with its key ("url"), source path ("comment")
    // and SHA-256 ("hash"). Run it after an importer changes a table; a test fails while the manifest is stale.
    public static class ConfigManifest
    {
        public const string ManifestPath = "Assets/BattleArena/Content/BattleArena/GameConfig.json";
        const string ManifestKey = "BattleArena/GameConfig";

        static readonly (string Prefix, string Category)[] Folders =
        {
            ("BattleArena/Presentation/", "Presentation"),
            ("BattleArena/Audio/", "Audio"),
            ("BattleArena/Localization/", "Localization"),
        };

        static readonly Dictionary<string, string> Categories = new Dictionary<string, string>(StringComparer.Ordinal)
        {
            ["CampaignChapterNotices"] = "Campaign", ["CampaignDialogues"] = "Campaign", ["CampaignEnemyRanks"] = "Campaign",
            ["CampaignStages"] = "Campaign", ["NavigationMaps"] = "Campaign", ["IslandBattles"] = "Campaign",
            ["LegacyIslandBattles"] = "Campaign", ["IslandRules"] = "Campaign",
            ["CampaignQuests"] = "Quests", ["CampaignTrophyRoad"] = "Quests", ["DailyChestMilestones"] = "Quests",
            ["DailyQuests"] = "Quests", ["HeroProgressionQuests"] = "Quests", ["IntroQuests"] = "Quests",
            ["Fighters"] = "Heroes", ["HeroAppearances/Catalog"] = "Heroes", ["HeroCollection"] = "Heroes",
            ["HeroExperience"] = "Heroes", ["HeroRankBonuses"] = "Heroes", ["HeroRelicSkills"] = "Heroes",
            ["SkillProgression"] = "Heroes", ["TitanNames"] = "Heroes", ["TitanMaps/Maps"] = "Heroes",
            ["Pets"] = "Pets", ["PetAssignments"] = "Pets", ["PetSquadRatings"] = "Pets",
            ["ItemsCatalog"] = "Equipment", ["EquipmentCrafting"] = "Equipment", ["EquipmentEnchanting"] = "Equipment",
            ["CombatTimings"] = "Combat",
            ["ArenaMarket"] = "Shop", ["CityMarket"] = "Shop", ["DungeonShop"] = "Shop", ["WorkshopOffers"] = "Shop",
            ["ArenaTraining"] = "Arena", ["ChestDock/Types"] = "Arena", ["TournamentCatalog"] = "Arena",
            ["GuildBoss"] = "Guild",
            ["BossRaidChestLoot"] = "Events", ["BossRaids"] = "Events", ["CityEvents"] = "Events", ["Dungeon"] = "Events",
            ["GuardianIsland"] = "Events", ["LoginCalendar"] = "Events", ["TimePortal"] = "Events",
            ["TimePortalEconomy"] = "Events", ["TrialPortal"] = "Events",
        };

        public sealed class Table
        {
            public string Key, Category, Path, Hash;
        }

        [CliCommand("ba_config_manifest", "Regenerate the GreenT ConfigTools manifest of all game tables (Content/BattleArena/GameConfig.json). Not undoable via Ctrl+Z.")]
        internal static ExitCode Generate(CommandContext cmd)
        {
            var tables = Scan();
            var text = Render(tables);
            bool changed = !File.Exists(ManifestPath) || File.ReadAllText(ManifestPath) != text;
            if (changed)
            {
                File.WriteAllText(ManifestPath, text, new UTF8Encoding(false));
                AssetDatabase.ImportAsset(ManifestPath);
            }
            cmd.Result.Write(new
            {
                manifest = ManifestPath,
                changed,
                tables = tables.Count,
                categories = tables.GroupBy(t => t.Category).ToDictionary(g => g.Key, g => g.Count()),
            });
            return ExitCode.Success;
        }

        // Every published table under Assets/BattleArena/**/Content/BattleArena, with its category and hash.
        public static List<Table> Scan()
        {
            var game = Path.Combine(Application.dataPath, "BattleArena");
            var tables = new List<Table>();
            foreach (var file in Directory.GetFiles(game, "*", SearchOption.AllDirectories))
            {
                var extension = Path.GetExtension(file);
                if (extension != ".json" && extension != ".battlefighters") continue;
                var normalized = file.Replace('\\', '/');
                int resources = normalized.IndexOf("/Content/BattleArena/", StringComparison.Ordinal);
                if (resources < 0 || normalized.Contains("/Tests/") || ContentMigration.IsIgnoredByUnity(normalized)) continue;
                var key = normalized.Substring(resources + "/Content/".Length);
                key = key.Substring(0, key.Length - extension.Length);
                if (key == ManifestKey) continue;
                tables.Add(new Table
                {
                    Key = key,
                    Category = CategoryOf(key),
                    Path = "Assets" + normalized.Substring(Application.dataPath.Replace('\\', '/').Length),
                    Hash = Sha256(file),
                });
            }
            return tables.OrderBy(t => t.Category, StringComparer.Ordinal).ThenBy(t => t.Key, StringComparer.Ordinal).ToList();
        }

        public static string CategoryOf(string key)
        {
            foreach (var (prefix, category) in Folders)
                if (key.StartsWith(prefix, StringComparison.Ordinal)) return category;
            var name = key.Substring("BattleArena/".Length);
            return Categories.TryGetValue(name, out var found) ? found
                : throw new InvalidOperationException($"Table {key} has no ConfigTools category. Add it to ConfigManifest.Categories.");
        }

        public static string Render(IReadOnlyList<Table> tables)
        {
            var json = new StringBuilder("{\n");
            var groups = tables.GroupBy(t => t.Category).ToList();
            for (int g = 0; g < groups.Count; g++)
            {
                json.Append("  \"").Append(groups[g].Key).Append("\": {\n    \"files\": [\n");
                var files = groups[g].ToList();
                for (int i = 0; i < files.Count; i++)
                {
                    var t = files[i];
                    json.Append("      { \"name\": \"").Append(t.Key.Substring("BattleArena/".Length))
                        .Append("\", \"url\": \"").Append(t.Key)
                        .Append("\", \"hash\": \"").Append(t.Hash)
                        .Append("\", \"comment\": \"").Append(t.Path).Append("\" }")
                        .Append(i + 1 < files.Count ? ",\n" : "\n");
                }
                json.Append("    ]\n  }").Append(g + 1 < groups.Count ? ",\n" : "\n");
            }
            return json.Append("}\n").ToString();
        }

        static string Sha256(string file)
        {
            using (var sha = SHA256.Create())
            using (var stream = File.OpenRead(file))
                return string.Concat(sha.ComputeHash(stream).Select(b => b.ToString("x2")));
        }
    }
}
