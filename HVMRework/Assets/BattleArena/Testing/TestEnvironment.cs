using System;
using BattleArena.Ports;
using Zenject;

namespace BattleArena.Testing
{
    // The "Test" environment: rebinds every external port of the production composition to an in-memory double.
    public static class TestEnvironment
    {
        public static readonly DateTimeOffset DefaultNow = new DateTimeOffset(2026, 12, 2, 12, 0, 0, TimeSpan.Zero);

        public static void Override(DiContainer container, string profileDirectory = "TestProfile")
        {
            container.Rebind<IClock>().FromInstance(new FakeClock(DefaultNow));
            container.Rebind<IDocumentStorageFactory>().To<InMemoryDocumentStorageFactory>().AsSingle();
            container.Rebind<IProfileLocation>().FromInstance(new FixedProfileLocation(profileDirectory));
            container.Rebind<IAnalytics>().To<RecordingAnalytics>().AsSingle();
            container.Rebind<IPlatformServices>().To<FakePlatformServices>().AsSingle();
            container.Rebind<IGameServiceConnection>().To<ScriptedGameService>().AsSingle();
        }
    }
}
