using System;
using System.IO;
using System.Linq;
using BattleArena.Editor.Commands;
using BattleArena.Infrastructure;
using NUnit.Framework;
using UnityEditor;
using UnityEditor.AddressableAssets;
using UnityEngine;

namespace BattleArena.Tests.Infrastructure
{
    // Content lives in Addressables under the keys the code used for the former Resources folders.
    public sealed class ContentAddressingTests
    {
        [Test]
        public void EveryContentAssetHasItsAddress()
        {
            var settings = AddressableAssetSettingsDefaultObject.Settings;
            Assert.IsNotNull(settings, "Addressables settings are missing: run ba_addressables_assign.");
            var problems = ContentMigration.ContentAssets()
                .Select(asset => (asset, entry: settings.FindAssetEntry(AssetDatabase.AssetPathToGUID(asset.Path))))
                .Where(pair => pair.entry == null || pair.entry.address != pair.asset.Address
                    || pair.entry.parentGroup.Name != ContentMigration.GroupName(pair.asset.Address))
                .Select(pair => pair.asset.Path + (pair.entry == null ? " has no entry" : " -> " + pair.entry.address))
                .Take(20)
                .ToList();
            Assert.IsEmpty(problems, "Run ba_addressables_assign.\n" + string.Join("\n", problems));
        }

        [Test]
        public void GroupsUseTheirBundleLayout()
        {
            var settings = AddressableAssetSettingsDefaultObject.Settings;
            var wrong = settings.groups
                .Where(group => group != null && group.entries.Count > 0)
                .Select(group => (group.Name, schema: group.GetSchema<UnityEditor.AddressableAssets.Settings.GroupSchemas.BundledAssetGroupSchema>()))
                .Where(g => g.schema == null || g.schema.BundleMode != ContentMigration.BundleModeOf(g.Name)
                    || g.schema.Compression != UnityEditor.AddressableAssets.Settings.GroupSchemas.BundledAssetGroupSchema.BundleCompressionMode.LZ4)
                .Select(g => g.Name)
                .ToList();
            Assert.IsEmpty(wrong, "Run ba_addressables_assign: " + string.Join(", ", wrong));
        }

        [Test]
        public void ResourcesHoldOnlyTheProjectContext()
        {
            var game = Path.Combine(Application.dataPath, "BattleArena");
            var folders = Directory.GetDirectories(game, "Resources", SearchOption.AllDirectories)
                .Select(folder => folder.Replace('\\', '/'))
                .ToList();
            CollectionAssert.AreEqual(new[] { "Composition/Resources" },
                folders.Select(folder => folder.Substring(game.Replace('\\', '/').Length + 1)).ToArray());

            long bytes = Directory.GetDirectories(Application.dataPath, "Resources", SearchOption.AllDirectories)
                .SelectMany(folder => Directory.GetFiles(folder, "*", SearchOption.AllDirectories))
                .Where(file => !file.EndsWith(".meta", StringComparison.Ordinal))
                .Sum(file => new FileInfo(file).Length);
            Assert.Less(bytes, 5L * 1024 * 1024, "Resources must stay under 5 MB.");
        }

        [Test]
        public void EditorProviderFindsContentByAddress()
        {
            var assets = new EditorAssetProvider();
            Assert.IsNotNull(assets.Load<TextAsset>(ConfigToolsGameDataSource.ManifestKey));
            Assert.IsNotNull(assets.Load<FighterCatalogAsset>("BattleArena/Fighters"));
            Assert.IsNull(assets.Load<Texture2D>("BattleArena/NoSuchArt"));
        }
    }
}
