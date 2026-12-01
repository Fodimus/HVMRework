using System.Linq;

namespace GreenT.Modules.Steam.Monetization.RegionalPricing
{
    /// <summary>
    /// Предоставляет данные LocalizedPrice по paymentId.
    /// Проект сам маппит свои лоты на paymentId и запрашивает цену/поинты через этот сервис.
    /// </summary>
    public class LocalizedPriceService
    {
        private readonly LocalizedPriceManager _localizedPriceManager;

        public LocalizedPriceService(LocalizedPriceManager localizedPriceManager)
        {
            _localizedPriceManager = localizedPriceManager;
        }

        public LocalizedPrice GetByPaymentId(string paymentId)
        {
            return _localizedPriceManager.Collection
                .FirstOrDefault(p => p.id == paymentId);
        }
    }
}
