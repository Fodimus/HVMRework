using System.Collections.Generic;
using System.Linq;
using UnityEngine;

namespace GreenT.Modules.Steam.Monetization.RegionalPricing
{
    /// <summary>
    /// Базовый резолвер региональных цен.
    /// Хранит словарь цен для текущего региона.
    /// Проект получает цены через Prices[paymentID] и сам применяет их к своим лотам.
    /// </summary>
    public abstract class BasePriceResolver : IRegionPriceResolver
    {
        public string CurrentRegion { get; private set; }
        public IDictionary<string, decimal> Prices { get; } = new Dictionary<string, decimal>();

        public abstract void Initialize();

        private readonly LocalizedPriceManager _localizedPriceManager;

        protected BasePriceResolver(LocalizedPriceManager localizedPriceManager)
        {
            _localizedPriceManager = localizedPriceManager;
        }

        public decimal GetPriceConvertedToUS(string paymentID)
        {
            var prices = GetPrices("US");
            return prices[paymentID];
        }

        protected void Setup(string region)
        {
            var prices = GetPrices(region);
            foreach (var kvp in prices)
                Prices[kvp.Key] = kvp.Value;
            CurrentRegion = region;
            Debug.Log($"[RegionalPricing] Region set to {region}");
        }

        private Dictionary<string, decimal> GetPrices(string region)
        {
            return _localizedPriceManager
                .Collection
                .Select(item => (item.id, GetPriceByRegion(region, item)))
                .ToDictionary(x => x.id, x => x.Item2);
        }

        private decimal GetPriceByRegion(string region, LocalizedPrice localizedPrice)
        {
            return region switch
            {
                "US" => localizedPrice.US,
                "RU" => localizedPrice.RU,
                "ES" => localizedPrice.ES,
                "PT" => localizedPrice.PT,
                "DE" => localizedPrice.DE,
                "FR" => localizedPrice.FR,
                "IT" => localizedPrice.IT,
                "PL" => localizedPrice.PL,
                "BR" => localizedPrice.BR,
                "IN" => localizedPrice.IN,
                "MX" => localizedPrice.MX,
                "HK" => localizedPrice.HK,
                "TW" => localizedPrice.TW,
                "CA" => localizedPrice.CA,
                "UA" => localizedPrice.UA,
                "AU" => localizedPrice.AU,
                "VN" => localizedPrice.VN,
                "TH" => localizedPrice.TH,
                "JP" => localizedPrice.JP,
                "KZ" => localizedPrice.KZ,
                "LT" => localizedPrice.LT,
                "nutaku" => localizedPrice.nutaku,
                "erolabs" => localizedPrice.erolabs,
                _ => localizedPrice.US
            };
        }
    }
}
