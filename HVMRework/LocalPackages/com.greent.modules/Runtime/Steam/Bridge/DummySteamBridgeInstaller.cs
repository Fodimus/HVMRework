using Zenject;

namespace GreenT.Modules.Steam
{
    public class DummySteamBridgeInstaller : Installer<DummySteamBridgeInstaller>
    {
        public override void InstallBindings()
        {
            Container.BindInterfacesAndSelfTo<DummySteamBridge>().AsSingle();

            //иначе чит на ачивки ругается, можно зафейкать, но нет в этом особого смысла щас. 
            SteamAchievementInstaller.Install(Container);
        }
    }
}