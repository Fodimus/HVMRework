using GreenT.Modules.Steam.Achievements;
using Zenject;

namespace GreenT.Modules.Steam
{
    /// <summary>
    /// Базовый инсталлер для Steam модуля.
    /// </summary>
    public class SteamBridgeInstaller : Installer<SteamBridgeInstaller>
    {
        public override void InstallBindings()
        {
            BindServices();
            BindAuthorizations();
            BindMix();
            SteamAchievementInstaller.Install(Container);
        }

        private void BindServices()
        {
            Container.BindInterfacesAndSelfTo<SteamBridge>().AsSingle();
            Container.BindInterfacesAndSelfTo<SteamSDKService>().AsSingle();
            Container.BindInterfacesAndSelfTo<SteamWarningMessageHandler>().AsSingle();
        }

        private void BindAuthorizations()
        {
            Container.BindInterfacesAndSelfTo<SteamPaymentAuthorization>().AsSingle();
            Container.BindInterfacesAndSelfTo<SteamAuthTicketForWebApi>().AsSingle();
        }

        private void BindMix()
        {
            Container.BindInterfacesAndSelfTo<SteamCallbackRunner>().AsSingle().NonLazy();
            Container.BindInterfacesAndSelfTo<SteamNativeMethods>().AsSingle();
        }
    }
}
