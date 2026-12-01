using System.Collections.Generic;

namespace GreenT.Modules.Steam.Monetization.RegionalPricing
{
    public interface IRegionPriceResolver
    {
        string CurrentRegion { get; }
        IDictionary<string, decimal> Prices { get; }
        void Initialize();
        decimal GetPriceConvertedToUS(string paymentID);
    }
}
