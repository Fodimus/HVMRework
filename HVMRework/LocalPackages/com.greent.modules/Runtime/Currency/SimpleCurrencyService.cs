using System;
using System.Collections.Generic;
using UnityEngine;

namespace GreenT.Modules.Currency
{
    /// <summary>
    /// Dictionary-based currency service with typed C# events and restorable currency support.
    /// </summary>
    public sealed class SimpleCurrencyService : ICurrencyService, IDisposable
    {
        private readonly Dictionary<string, CurrencyContainer> _containers = new();
        private readonly Dictionary<string, RestorableCurrencyContainer> _restorables = new();

        public IReadOnlyDictionary<string, CurrencyContainer> Containers => _containers;
        public IReadOnlyDictionary<string, RestorableCurrencyContainer> Restorables => _restorables;

        public CurrencyContainer Register(string currencyId, long initialBalance = 0)
        {
            if (_containers.TryGetValue(currencyId, out var existing))
            {
                Debug.LogWarning($"[Currency] '{currencyId}' already registered.");
                return existing;
            }

            var container = new CurrencyContainer(currencyId, initialBalance);
            _containers[currencyId] = container;
            return container;
        }

        public RestorableCurrencyContainer RegisterRestorable(RestorableCurrencyConfig config, Func<DateTime> utcNow = null)
        {
            if (config == null) throw new ArgumentNullException(nameof(config));
            var container = Register(config.CurrencyId, config.StartAmount);
            if (_restorables.TryGetValue(config.CurrencyId, out var existing))
                return existing;

            var restorable = new RestorableCurrencyContainer(container, config, utcNow);
            _restorables[config.CurrencyId] = restorable;
            return restorable;
        }

        public bool TryGetRestorable(string currencyId, out RestorableCurrencyContainer restorable)
            => _restorables.TryGetValue(currencyId, out restorable);

        public bool IsEnough(string currencyId, long amount)
            => TryGet(currencyId, out var c) && c.IsEnough(amount);

        public bool TrySpend(string currencyId, long amount)
            => TryGet(currencyId, out var c) && c.TrySpend(amount);

        public void Add(string currencyId, long amount)
        {
            if (TryGet(currencyId, out var c))
                c.Add(amount);
        }

        public void Set(string currencyId, long amount)
        {
            if (TryGet(currencyId, out var c))
                c.Set(amount);
        }

        public long GetBalance(string currencyId)
            => TryGet(currencyId, out var c) ? c.Balance : 0;

        public bool HasCurrency(string currencyId) => _containers.ContainsKey(currencyId);

        public IDisposable SubscribeBalance(string currencyId, Action<long> callback, bool notifyImmediately = true)
            => TryGet(currencyId, out var c) ? c.SubscribeBalance(callback, notifyImmediately) : null;

        public IDisposable OnSpend(string currencyId, Action<long> callback)
            => TryGet(currencyId, out var c) ? c.SubscribeOnSpend(callback) : null;

        public IDisposable OnAdd(string currencyId, Action<long> callback)
            => TryGet(currencyId, out var c) ? c.SubscribeOnAdd(callback) : null;

        private bool TryGet(string currencyId, out CurrencyContainer container)
        {
            if (_containers.TryGetValue(currencyId, out container))
                return true;
            Debug.LogWarning($"[Currency] Unknown currency: '{currencyId}'");
            return false;
        }

        public void Dispose()
        {
            foreach (var restorable in _restorables.Values)
                restorable.Dispose();
            _restorables.Clear();
        }
    }
}
