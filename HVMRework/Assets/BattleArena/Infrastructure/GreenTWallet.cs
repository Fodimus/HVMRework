using System;
using BattleArena.Ports;
using GreenT.Modules.Currency;

namespace BattleArena.Infrastructure
{
    // The wallet over GreenT Currency: one container per game currency.
    public sealed class GreenTWallet : IWallet
    {
        readonly ICurrencyService currencies;

        public GreenTWallet(SimpleCurrencyService currencies)
        {
            this.currencies = currencies ?? throw new ArgumentNullException(nameof(currencies));
            foreach (var id in Currencies.All)
                if (!currencies.HasCurrency(id)) currencies.Register(id);
        }

        public long Balance(string currency) => currencies.GetBalance(currency);

        public void Publish(string currency, long amount) => currencies.Set(currency, amount);
    }
}
