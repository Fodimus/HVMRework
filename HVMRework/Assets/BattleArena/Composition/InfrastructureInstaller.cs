using BattleArena.Infrastructure;
using BattleArena.Ports;
using BattleArena.Progression;
using GreenT.Modules.Addressables;
using GreenT.Modules.Currency;
using GreenT.Modules.Localization;
using GreenT.Modules.Steam;
using Zenject;
using GreenTClockSource = GreenT.Modules.Time.IClock;
using GreenTSystemClock = GreenT.Modules.Time.SystemClock;

namespace BattleArena.Composition
{
    // Binds the game's external ports to their GreenT-backed implementations. The only place that chooses
    // implementations; tests rebind the same ports (BattleArena.Testing.TestEnvironment).
    public sealed class InfrastructureInstaller : Installer<EnvironmentKind, InfrastructureInstaller>
    {
        public const string InterfaceLanguage = "ru";
        private readonly EnvironmentKind environment;

        public InfrastructureInstaller(EnvironmentKind environment) => this.environment = environment;

        public override void InstallBindings()
        {
            Container.Bind<EnvironmentKind>().FromInstance(environment);

            Container.Bind<GreenTClockSource>().To<GreenTSystemClock>().AsSingle();
            Container.Bind<IClock>().To<GreenTClock>().AsSingle();

            MemoryCheckpoints.Log("install-bindings");
            AddressablesInstaller.Install(Container);
            Container.Bind<IAssetProvider>().To<GreenTAssetProvider>().AsSingle();
            Container.Bind<GameAssetsBridge>().AsSingle().NonLazy();

            Container.Bind<ITableAssetReader>().To<AssetTableReader>().AsSingle();
            Container.Bind<BattleArena.Tables.IGameDataSource>().To<ConfigToolsGameDataSource>().AsSingle();
            Container.Bind<GameDataBridge>().AsSingle().NonLazy();

            Container.Bind<IDocumentStorageFactory>().To<GreenTDocumentStorageFactory>().AsSingle();
            Container.Bind<IDocumentFormat<PlayerJourney>>().To<JourneyFormat>().AsSingle();
            Container.Bind<IProfileLocation>().FromMethod(_ => new CommandLineProfileLocation()).AsSingle();
            Container.Bind<IGameServiceConnection>().FromMethod(_ => new GreenTGameServiceConnection(GameServiceEndpoint.FromCommandLine())).AsSingle();

            LocalizationInstaller.Install(Container, InterfaceLanguage);
            Container.Bind<ILocalization>().To<GreenTLocalization>().AsSingle();

            CurrencyInstaller.Install(Container);
            Container.Bind<IWallet>().To<GreenTWallet>().AsSingle();
            Container.Bind<IDialogueService>().To<DatesDialogueService>().AsSingle();

            // GreenT Analytics: development builds log the events, other builds drop them until a key is configured.
            if (environment == EnvironmentKind.Development) Container.Bind<GreenT.Modules.Analytics.IAnalyticSender<GameAnalyticsEvent>>().To<LogAnalyticSender>().AsSingle();
            else Container.Bind<GreenT.Modules.Analytics.IAnalyticSender<GameAnalyticsEvent>>().To<SilentAnalyticSender>().AsSingle();
            Container.Bind<IAnalytics>().To<GreenTAnalytics>().AsSingle();

            // Steamworks.NET is not part of the project, so the GreenT dummy bridge stands in for Steam.
            Container.Bind<User>().FromInstance(new User());
            Container.Bind<ISteamBridge>().To<DummySteamBridge>().AsSingle();
            Container.Bind<IPlatformServices>().To<SteamPlatformServices>().AsSingle();
            MemoryCheckpoints.Log("bindings-installed");
        }
    }
}
