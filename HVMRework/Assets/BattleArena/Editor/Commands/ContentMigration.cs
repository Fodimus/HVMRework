using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using Unity.Pipeline.Commands;
using UnityEditor;
using UnityEditor.AddressableAssets;
using UnityEditor.AddressableAssets.Settings;
using UnityEditor.AddressableAssets.Settings.GroupSchemas;
using UnityEngine;

namespace BattleArena.Editor.Commands
{
    // Moves game content out of Resources into Addressables. Addresses equal the former Resources keys
    // (the path under Content/ without extension), so loading code only swaps Resources for IAssetProvider.
    public static class ContentMigration
    {
        public const string GameRoot = "Assets/BattleArena";
        // Zenject loads ProjectContext from Resources before Addressables exist, so this folder stays.
        static readonly string[] KeptResources = { "Assets/BattleArena/Composition/Resources" };

        [CliCommand("ba_assets_move", "Move every Assets/BattleArena/**/Resources folder (except the ProjectContext one) to a sibling Content folder with AssetDatabase.MoveAsset, keeping GUIDs. Not undoable via Ctrl+Z.")]
        internal static ExitCode MoveResources(CommandContext cmd)
        {
            var moved = new List<string>();
            foreach (var folder in ResourceFolders())
            {
                var target = folder.Substring(0, folder.Length - "Resources".Length) + "Content";
                if (AssetDatabase.IsValidFolder(target))
                {
                    cmd.Log.Error($"{target} already exists; merge it by hand before moving {folder}.");
                    return ExitCode.Failed;
                }
                var error = AssetDatabase.MoveAsset(folder, target);
                if (!string.IsNullOrEmpty(error))
                {
                    cmd.Log.Error($"{folder}: {error}");
                    return ExitCode.Failed;
                }
                moved.Add(folder + " -> " + target);
            }
            AssetDatabase.SaveAssets();
            cmd.Result.Write(new { moved });
            return ExitCode.Success;
        }

        [CliCommand("ba_addressables_assign", "Create the Addressables settings if needed and give every asset under Assets/BattleArena/**/Content an entry whose address is its path under Content without extension, grouped by folder. Idempotent. Not undoable via Ctrl+Z.")]
        internal static ExitCode AssignAddresses(CommandContext cmd)
        {
            try { return Assign(cmd); }
            catch (Exception error)
            {
                cmd.Log.Error(error.ToString());
                return ExitCode.Failed;
            }
        }

        static ExitCode Assign(CommandContext cmd)
        {
            var settings = AddressableAssetSettingsDefaultObject.GetSettings(true)
                ?? throw new InvalidOperationException("Addressables settings could not be created.");
            settings.BuildAddressablesWithPlayerBuild = AddressableAssetSettings.PlayerBuildOption.DoNotBuildWithPlayer;
            int created = 0, updated = 0;
            var groups = new Dictionary<string, int>();
            var skipped = new List<string>();
            foreach (var (path, address) in ContentAssets())
            {
                var guid = AssetDatabase.AssetPathToGUID(path);
                if (string.IsNullOrEmpty(guid))
                {
                    skipped.Add(path + " (not imported)");
                    continue;
                }
                var group = Group(settings, GroupName(address));
                var entry = settings.FindAssetEntry(guid);
                if (entry == null) created++;
                else if (entry.address != address || entry.parentGroup != group) updated++;
                else { Count(groups, group.Name); continue; }
                entry = settings.CreateOrMoveEntry(guid, group, false, false);
                if (entry == null)
                {
                    skipped.Add(path + " (rejected by Addressables)");
                    continue;
                }
                entry.SetAddress(address, false);
                Count(groups, group.Name);
            }
            if (skipped.Count > 0)
            {
                foreach (var path in skipped.Take(20)) cmd.Log.Error("Not addressable: " + path);
                return ExitCode.Failed;
            }
            settings.SetDirty(AddressableAssetSettings.ModificationEvent.BatchModification, null, true, true);
            AssetDatabase.SaveAssets();
            cmd.Result.Write(new { created, updated, entries = groups.Values.Sum(), groups });
            return ExitCode.Success;
        }

        // Every Content asset with the address it must have.
        public static IEnumerable<(string Path, string Address)> ContentAssets()
        {
            var root = Application.dataPath.Replace('\\', '/');
            foreach (var file in Directory.GetFiles(Path.Combine(Application.dataPath, "BattleArena"), "*", SearchOption.AllDirectories))
            {
                if (file.EndsWith(".meta", StringComparison.Ordinal)) continue;
                var normalized = file.Replace('\\', '/');
                int content = normalized.IndexOf("/Content/", StringComparison.Ordinal);
                if (content < 0 || normalized.Contains("/Tests/") || IsIgnoredByUnity(normalized)) continue;
                var address = normalized.Substring(content + "/Content/".Length);
                address = address.Substring(0, address.Length - Path.GetExtension(address).Length);
                yield return ("Assets" + normalized.Substring(root.Length), address);
            }
        }

        // Unity skips folders ending in "~" and hidden files or folders starting with ".".
        public static bool IsIgnoredByUnity(string path) =>
            path.Split('/').Any(part => part.EndsWith("~", StringComparison.Ordinal) || part.StartsWith(".", StringComparison.Ordinal));

        // BattleArena/Presentation/Actors/X -> "Presentation Actors"; BattleArena/Portraits/X -> "Portraits";
        // top-level tables (BattleArena/ItemsCatalog) -> "Tables".
        public static string GroupName(string address)
        {
            var parts = address.Split('/');
            if (parts.Length <= 2) return "Tables";
            if (parts[1] == "Presentation" && parts.Length > 3) return "Presentation " + parts[2];
            return parts[1];
        }

        static IEnumerable<string> ResourceFolders() =>
            Directory.GetDirectories(Path.Combine(Application.dataPath, "BattleArena"), "Resources", SearchOption.AllDirectories)
                .Select(folder => "Assets" + folder.Replace('\\', '/').Substring(Application.dataPath.Replace('\\', '/').Length))
                .Where(folder => !KeptResources.Contains(folder) && !folder.Contains("/Tests/"))
                .OrderBy(folder => folder, StringComparer.Ordinal)
                .ToList();

        static AddressableAssetGroup Group(AddressableAssetSettings settings, string name)
        {
            var group = settings.FindGroup(name)
                ?? settings.CreateGroup(name, false, false, false, null, typeof(BundledAssetGroupSchema), typeof(ContentUpdateGroupSchema))
                ?? throw new InvalidOperationException("Addressables refused to create group " + name);
            var bundle = group.GetSchema<BundledAssetGroupSchema>()
                ?? throw new InvalidOperationException("Group " + name + " has no bundle schema");
            // LZ4: measured no slower than uncompressed bundles and a third of the size (stage 4 decision log).
            // Interface art loads one asset at a time and synchronously, so each asset gets its own bundle: opening a
            // folder-sized bundle for its first asset took up to 3.4 s (final measurement). Tables stay together.
            // The game loads by address only: GUIDs and labels in the catalog, long internal ids and readable bundle
            // names only cost managed memory (the catalog held about 12 MB of the Player's heap, final measurement).
            var mode = BundleModeOf(name);
            if (bundle.BundleMode != mode
                || bundle.Compression != BundledAssetGroupSchema.BundleCompressionMode.LZ4 || !bundle.IncludeInBuild
                || bundle.IncludeGUIDInCatalog || bundle.IncludeLabelsInCatalog || !bundle.IncludeAddressInCatalog
                || bundle.InternalIdNamingMode != BundledAssetGroupSchema.AssetNamingMode.Dynamic
                || bundle.BundleNaming != BundledAssetGroupSchema.BundleNamingStyle.OnlyHash)
            {
                bundle.BundleMode = mode;
                bundle.Compression = BundledAssetGroupSchema.BundleCompressionMode.LZ4;
                bundle.IncludeInBuild = true;
                bundle.IncludeAddressInCatalog = true;
                bundle.IncludeGUIDInCatalog = false;
                bundle.IncludeLabelsInCatalog = false;
                bundle.InternalIdNamingMode = BundledAssetGroupSchema.AssetNamingMode.Dynamic;
                bundle.BundleNaming = BundledAssetGroupSchema.BundleNamingStyle.OnlyHash;
                EditorUtility.SetDirty(bundle);
            }
            return group;
        }

        // Groups of many small assets that screens load in bulk (tables, icon and portrait lists, appearance data) share
        // one bundle per group: each loaded bundle costs about 0.1 MB of native memory, and a hero list loads hundreds.
        // Large scene art stays one bundle per asset, so a screen opens only the bundles it shows.
        static readonly HashSet<string> PackedGroups = new HashSet<string> { "Tables", "HeroAppearances", "Portraits", "SkillIcons", "ItemIcons" };

        public static BundledAssetGroupSchema.BundlePackingMode BundleModeOf(string group) => PackedGroups.Contains(group)
            ? BundledAssetGroupSchema.BundlePackingMode.PackTogether
            : BundledAssetGroupSchema.BundlePackingMode.PackSeparately;

        static void Count(Dictionary<string, int> counts, string name) => counts[name] = counts.TryGetValue(name, out var n) ? n + 1 : 1;
    }
}
