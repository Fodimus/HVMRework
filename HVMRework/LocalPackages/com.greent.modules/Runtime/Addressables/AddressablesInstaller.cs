using Zenject;

namespace GreenT.Modules.Addressables
{
    public class AddressablesInstaller : Installer<AddressablesInstaller>
    {
        public override void InstallBindings()
        {
            Container.Bind<AddressableAssetLoader>()
                .AsSingle();
            Container.Bind<AddressableResourceLocationProvider>()
                .AsSingle();
            Container.Bind<AddressablesService>()
                .AsSingle();
            Container.BindInterfacesAndSelfTo<AddressableAssetCache>()
                .AsSingle();
            Container.BindInterfacesAndSelfTo<AddressableKeyLoader>()
                .AsSingle();
        }
    }
}
