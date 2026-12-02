using System;

namespace GreenT.Modules.Currency
{
    internal sealed class ActionSubscription : IDisposable
    {
        private Action _unsubscribe;

        public ActionSubscription(Action unsubscribe)
        {
            _unsubscribe = unsubscribe;
        }

        public void Dispose()
        {
            _unsubscribe?.Invoke();
            _unsubscribe = null;
        }
    }

    /// <summary>
    /// Holds a single currency balance with typed C# events (no UniRx).
    /// </summary>
    public sealed class CurrencyContainer
    {
        public string Id { get; }
        public long Balance { get; private set; }

        public event Action<long> BalanceChanged;
        public event Action<long> Spent;
        public event Action<long> Added;

        public CurrencyContainer(string id, long initialBalance = 0)
        {
            Id = id ?? throw new ArgumentNullException(nameof(id));
            Balance = Math.Max(0, initialBalance);
        }

        public bool IsEnough(long amount) => amount >= 0 && Balance >= amount;

        public bool TrySpend(long amount)
        {
            if (amount < 0) throw new ArgumentOutOfRangeException(nameof(amount));
            if (Balance < amount) return false;

            Balance -= amount;
            BalanceChanged?.Invoke(Balance);
            if (amount > 0) Spent?.Invoke(amount);
            return true;
        }

        public void Add(long amount)
        {
            if (amount < 0) throw new ArgumentOutOfRangeException(nameof(amount));
            if (amount == 0) return;

            Balance = checked(Balance + amount);
            BalanceChanged?.Invoke(Balance);
            Added?.Invoke(amount);
        }

        public void Set(long amount)
        {
            long clamped = Math.Max(0, amount);
            if (Balance == clamped) return;

            Balance = clamped;
            BalanceChanged?.Invoke(Balance);
        }

        public IDisposable SubscribeBalance(Action<long> callback, bool notifyImmediately = true)
        {
            if (callback == null) throw new ArgumentNullException(nameof(callback));
            BalanceChanged += callback;
            if (notifyImmediately) callback(Balance);
            return new ActionSubscription(() => BalanceChanged -= callback);
        }

        public IDisposable SubscribeOnSpend(Action<long> callback)
        {
            if (callback == null) throw new ArgumentNullException(nameof(callback));
            Spent += callback;
            return new ActionSubscription(() => Spent -= callback);
        }

        public IDisposable SubscribeOnAdd(Action<long> callback)
        {
            if (callback == null) throw new ArgumentNullException(nameof(callback));
            Added += callback;
            return new ActionSubscription(() => Added -= callback);
        }
    }
}
