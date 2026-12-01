using Zenject;

namespace GreenT.Modules.Steam.Monetization
{
    /// <summary>
    /// Базовый инсталлер для Steam Monetization модуля.
    /// Регистрирует только core компоненты.
    /// Для регистрации HTTP запросов и проектной логики создайте свой инсталлер.
    /// </summary>
    public class SteamMonetizationInstaller : Installer<SteamMonetizationInstaller>
    {
        public override void InstallBindings()
        {
            // MonetizationRecorder - модульный класс для записи покупок
            Container.BindInterfacesAndSelfTo<MonetizationRecorder>().AsSingle();

            // ВАЖНО: MonetizationSystem - это ПРОЕКТНЫЙ класс (см. Examples/Monetization/MonetizationSystem.cs)
            // Вы должны создать свою реализацию MonetizationSystem в проекте и забинжить её там
            // Также нужно забинжить:
            // - ISteamPaymentAuthorizationCallback для обработки платежных callback'ов
            // - HTTP запросы (SteamCheckoutRequest, SteamConfirmRequest, и т.д.)
            // - ProductManager, PurchaseAnalyticsHelper (проектные классы)
        }
    }
}