using System;

namespace GreenT.Modules.Currency
{
    /// <summary>
    /// Core currency interface. Uses typed C# events with explicit IDisposable subscriptions.
    /// </summary>
    public interface ICurrencyService
    {
        bool IsEnough(string currencyId, long amount);
        bool TrySpend(string currencyId, long amount);
        void Add(string currencyId, long amount);
        void Set(string currencyId, long amount);
        long GetBalance(string currencyId);
        bool HasCurrency(string currencyId);
        IDisposable SubscribeBalance(string currencyId, Action<long> callback, bool notifyImmediately = true);
        IDisposable OnSpend(string currencyId, Action<long> callback);
        IDisposable OnAdd(string currencyId, Action<long> callback);
    }
}
