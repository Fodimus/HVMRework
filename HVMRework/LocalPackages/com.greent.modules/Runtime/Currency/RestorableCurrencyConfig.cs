using System;

namespace GreenT.Modules.Currency
{
    /// <summary>
    /// Configuration for a restorable (auto-regenerating) currency (e.g. campaign energy).
    /// </summary>
    [Serializable]
    public class RestorableCurrencyConfig
    {
        public string CurrencyId;
        public int StartAmount;
        public int MaxAmount;
        public int RegenAmount;
        public float RegenInterval;

        public RestorableCurrencyConfig() { }

        public RestorableCurrencyConfig(string currencyId, int startAmount, int maxAmount, int regenAmount, float regenInterval)
        {
            CurrencyId = currencyId;
            StartAmount = startAmount;
            MaxAmount = maxAmount;
            RegenAmount = regenAmount;
            RegenInterval = regenInterval;
        }
    }
}
