using System.IO;
using System.Linq;
using BattleArena.Editor.Commands;
using BattleArena.Infrastructure;
using NUnit.Framework;
using UnityEngine;

namespace BattleArena.Tests.Infrastructure
{
    public sealed class ConfigToolsGameDataSourceTests
    {
        static ConfigToolsGameDataSource Source() => new ConfigToolsGameDataSource(new AssetTableReader(new EditorAssetProvider()));

        [Test]
        public void ManifestIsUpToDate()
        {
            var expected = ConfigManifest.Render(ConfigManifest.Scan());
            var actual = File.ReadAllText(Path.Combine(Application.dataPath, "..", ConfigManifest.ManifestPath));
            Assert.AreEqual(expected, actual, "Tables changed since the manifest was generated: run unity run HVMRework --command ba_config_manifest.");
        }

        [Test]
        public void EveryPublishedTableIsListedUnderAConfigToolsCategory()
        {
            var source = Source();
            var tables = ConfigManifest.Scan();
            CollectionAssert.AreEquivalent(tables.Select(t => t.Key), source.Keys);
            foreach (var table in tables)
            {
                Assert.AreEqual(table.Category, source.CategoryOf(table.Key), table.Key);
                Assert.AreEqual(table.Hash, source.HashOf(table.Key), table.Key);
            }
        }

        [Test]
        public void ReadsEveryTableAndTheFighterCatalog()
        {
            var source = Source();
            var reader = new AssetTableReader(new EditorAssetProvider());
            foreach (var key in source.Keys.Where(k => k != "BattleArena/Fighters"))
                Assert.IsFalse(string.IsNullOrEmpty(reader.ReadText(key)), key);
            var fighters = source.Read<FighterCatalog>("BattleArena/Fighters");
            Assert.IsNotNull(fighters);
            Assert.Greater(fighters.Fighters.Count, 400);
        }

        [Test]
        public void UnknownTablesAreAbsent()
        {
            Assert.IsNull(Source().Read<FighterCatalog>("BattleArena/NoSuchTable"));
        }
    }
}
