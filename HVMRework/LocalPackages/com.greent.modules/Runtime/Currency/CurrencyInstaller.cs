using Zenject;

namespace GreenT.Modules.Currency
{
    public sealed class CurrencyInstaller : Installer<CurrencyInstaller>
    {
        public override void InstallBindings()
        {
            Container.BindInterfacesAndSelfTo<SimpleCurrencyService>().AsSingle();
        }
    }
}
