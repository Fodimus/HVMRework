using System;
using BattleArena.Composition;
using BattleArena.Infrastructure;
using BattleArena.Ports;
using BattleArena.Testing;
using NUnit.Framework;
using Zenject;

namespace BattleArena.Tests.Composition
{
    // Container.Validate for every environment: each binding resolves, and every port gets the intended implementation.
    public sealed class ContainerValidationTests
    {
        static readonly Type[] Ports =
        {
            typeof(IClock), typeof(IDocumentStorageFactory), typeof(IDocumentFormat<BattleArena.Progression.PlayerJourney>),
            typeof(IProfileLocation), typeof(ILocalization), typeof(IGameServiceConnection),
            typeof(IAnalytics), typeof(IPlatformServices), typeof(GreenT.Modules.Currency.ICurrencyService),
        };

        static DiContainer Compose(EnvironmentKind environment, bool validateOnly)
        {
            var container = new DiContainer(validateOnly)
            {
                Settings = new ZenjectSettings(ValidationErrorResponses.Throw, RootResolveMethods.All),
            };
            if (environment == EnvironmentKind.Test)
            {
                InfrastructureInstaller.Install(container, EnvironmentKind.Development);
                TestEnvironment.Override(container);
            }
            else InfrastructureInstaller.Install(container, environment);
            return container;
        }

        [TestCase(EnvironmentKind.Production)]
        [TestCase(EnvironmentKind.Development)]
        [TestCase(EnvironmentKind.Verification)]
        [TestCase(EnvironmentKind.Test)]
        public void ContainerValidates(EnvironmentKind environment)
        {
            var container = Compose(environment, validateOnly: true);
            Assert.DoesNotThrow(() => container.ResolveRoots());
        }

        [TestCase(EnvironmentKind.Production)]
        [TestCase(EnvironmentKind.Development)]
        [TestCase(EnvironmentKind.Verification)]
        [TestCase(EnvironmentKind.Test)]
        public void EveryPortResolves(EnvironmentKind environment)
        {
            var container = Compose(environment, validateOnly: false);
            foreach (var port in Ports)
                Assert.IsNotNull(container.Resolve(port), port.Name);
        }

        [Test]
        public void EnvironmentsChooseTheirImplementations()
        {
            Assert.IsInstanceOf<NullAnalytics>(Compose(EnvironmentKind.Production, false).Resolve<IAnalytics>());
            Assert.IsInstanceOf<LogAnalytics>(Compose(EnvironmentKind.Development, false).Resolve<IAnalytics>());
            Assert.IsInstanceOf<NullAnalytics>(Compose(EnvironmentKind.Verification, false).Resolve<IAnalytics>());

            var test = Compose(EnvironmentKind.Test, false);
            Assert.IsInstanceOf<FakeClock>(test.Resolve<IClock>());
            Assert.IsInstanceOf<InMemoryDocumentStorageFactory>(test.Resolve<IDocumentStorageFactory>());
            Assert.IsInstanceOf<RecordingAnalytics>(test.Resolve<IAnalytics>());
            Assert.IsInstanceOf<FakePlatformServices>(test.Resolve<IPlatformServices>());
            Assert.IsInstanceOf<ScriptedGameService>(test.Resolve<IGameServiceConnection>());

            var production = Compose(EnvironmentKind.Production, false);
            Assert.IsInstanceOf<GreenTDocumentStorageFactory>(production.Resolve<IDocumentStorageFactory>());
            Assert.IsInstanceOf<GreenTClock>(production.Resolve<IClock>());
            Assert.IsInstanceOf<GreenTGameServiceConnection>(production.Resolve<IGameServiceConnection>());
            Assert.IsFalse(production.Resolve<IPlatformServices>().IsAvailable, "Without Steamworks.NET the platform is the dummy bridge.");
        }

        [Test]
        public void RuntimeResolvesTheEnvironmentFromBuildAndCommandLine()
        {
            Assert.AreEqual(EnvironmentKind.Production, EnvironmentResolver.Resolve(new[] { "-arena-verification-profile", "x" }, false));
            Assert.AreEqual(EnvironmentKind.Development, EnvironmentResolver.Resolve(new string[0], true));
            Assert.AreEqual(EnvironmentKind.Verification, EnvironmentResolver.Resolve(new[] { "-arena-verification-profile", "x" }, true));
        }
    }
}
