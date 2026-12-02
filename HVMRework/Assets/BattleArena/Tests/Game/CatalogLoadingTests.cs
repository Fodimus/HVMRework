using System;
using System.Collections.Generic;
using System.Linq;
using System.Reflection;
using BattleArena.Infrastructure;
using BattleArena.Tables;
using NUnit.Framework;

namespace BattleArena.Tests.Game
{
    // Every catalog's static Load() must work through the ConfigTools table source the game installs.
    public sealed class CatalogLoadingTests
    {
        static IEnumerable<MethodInfo> Loaders() =>
            new[] { typeof(CampaignScene).Assembly, typeof(FighterCatalog).Assembly, typeof(BattleArena.Progression.CampaignProgress).Assembly }
                .SelectMany(assembly => assembly.GetTypes())
                .Select(type => type.GetMethod("Load", BindingFlags.Public | BindingFlags.Static, null, Type.EmptyTypes, null))
                .Where(method => method != null && method.ReturnType == method.DeclaringType)
                .OrderBy(method => method.DeclaringType.FullName, StringComparer.Ordinal);

        static IEnumerable<string> LoaderNames() => Loaders().Select(method => method.DeclaringType.FullName);

        IGameDataSource previous;

        [OneTimeSetUp]
        public void InstallGameSource()
        {
            previous = GameData.Source;
            GameData.Source = new ConfigToolsGameDataSource(new AssetTableReader(new EditorAssetProvider()));
        }

        [OneTimeTearDown]
        public void RestoreSource() => GameData.Source = previous;

        [Test]
        public void CatalogsAreFound() => Assert.GreaterOrEqual(Loaders().Count(), 29, "Fewer catalog loaders than at stage 3: a catalog lost its Load()?");

        [TestCaseSource(nameof(LoaderNames))]
        public void CatalogLoads(string catalog)
        {
            var loader = Loaders().Single(method => method.DeclaringType.FullName == catalog);
            Assert.IsNotNull(loader.Invoke(null, null), catalog);
        }
    }
}
