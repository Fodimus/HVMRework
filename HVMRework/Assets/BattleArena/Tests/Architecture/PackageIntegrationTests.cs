using System.IO;
using Cysharp.Threading.Tasks;
using GreenT.Modules.Currency;
using NUnit.Framework;
using UnityEngine;
using Zenject;

namespace BattleArena.Tests.Architecture
{
    // Proves that the refactoring's foundation packages are installed, compile together and work through DI.
    public sealed class PackageIntegrationTests : ZenjectUnitTestFixture
    {
        static readonly string[] RequiredPackages =
        {
            "com.modesttree.zenject", "com.greent.modules", "com.cysharp.unitask", "com.unity.addressables",
        };

        [Test]
        public void ManifestDeclaresFoundationPackages()
        {
            var manifest = File.ReadAllText(Path.Combine(Application.dataPath, "..", "Packages", "manifest.json"));
            foreach (var package in RequiredPackages)
                StringAssert.Contains("\"" + package + "\"", manifest, package + " is missing from Packages/manifest.json");
        }

        [Test]
        public void GreenTCurrencyInstallerBindsTheServiceInterface()
        {
            CurrencyInstaller.Install(Container);

            Container.Resolve<SimpleCurrencyService>().Register("gold", 10);
            var currency = Container.Resolve<ICurrencyService>();

            Assert.IsTrue(currency.TrySpend("gold", 4));
            Assert.AreEqual(6, currency.GetBalance("gold"));
            Assert.IsFalse(currency.TrySpend("gold", 7));
        }

        [Test]
        public void UniTaskCompletesSynchronousWork()
        {
            var task = UniTask.FromResult(42);
            Assert.AreEqual(42, task.GetAwaiter().GetResult());
        }
    }
}
