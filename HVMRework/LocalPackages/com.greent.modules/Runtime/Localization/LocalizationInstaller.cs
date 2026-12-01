using Zenject;

namespace GreenT.Modules.Localization
{
    public sealed class LocalizationInstaller : Installer<string, LocalizationInstaller>
    {
        readonly string initialLanguage;
        public LocalizationInstaller(string initialLanguage) => this.initialLanguage = initialLanguage;
        public override void InstallBindings()
        {
            Container.BindInterfacesAndSelfTo<LocalizationProvider>().AsSingle().WithArguments(initialLanguage);
            Container.BindInterfacesAndSelfTo<LocalizationService>().AsSingle();
            Container.BindInterfacesAndSelfTo<LocalizationStructureInitializer>().AsSingle();
        }
    }
}
