using System;

namespace GreenT.Modules.Currency
{
    /// <summary>
    /// Core currency interface. Uses typed C# events with explicit IDisposable subscriptions.
    /// </summary>
    public interface ICurrencyService
    {
        bool IsEnough(string currencyId, int amount);
        bool TrySpend(string currencyId, int amount);
        void Add(string currencyId, int amount);
        void Set(string currencyId, int amount);
        int GetBalance(string currencyId);
        bool HasCurrency(string currencyId);
        IDisposable SubscribeBalance(string currencyId, Action<int> callback, bool notifyImmediately = true);
        IDisposable OnSpend(string currencyId, Action<int> callback);
        IDisposable OnAdd(string currencyId, Action<int> callback);
    }
}
