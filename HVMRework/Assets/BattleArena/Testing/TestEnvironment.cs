using System;
using System.Collections.Generic;
using BattleArena.Ports;
using BattleArena.Progression;
using BattleArena.Tables;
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
            container.Rebind<IAssetProvider>().To<InMemoryAssetProvider>().AsSingle();
            container.Rebind<IGameDataSource>().To<DictionaryGameDataSource>().AsSingle();
            container.Rebind<IDocumentFormat<PlayerJourney>>().To<JsonNetJourneyFormat>().AsSingle();
            container.Rebind<ILocalization>().FromInstance(new DictionaryLocalization("ru", new Dictionary<string, string>()));
            container.Rebind<IWallet>().To<InMemoryWallet>().AsSingle();
            container.Rebind<IDialogueService>().FromInstance(new FixedDialogues());
        }
    }
}
