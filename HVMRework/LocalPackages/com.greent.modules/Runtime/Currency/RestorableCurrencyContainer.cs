using System;
using System.Threading;
using Cysharp.Threading.Tasks;
using GreenT.Modules.Saves.Serialization;
using UnityEngine;

namespace GreenT.Modules.Currency
{
    /// <summary>
    /// Currency container with automatic time-based regeneration using an owned UniTask loop.
    /// Works both online (UniTask loop) and offline (UTC DateTime comparison on load).
    /// </summary>
    public sealed class RestorableCurrencyContainer : ISavableState, IDisposable
    {
        public CurrencyContainer Currency { get; }
        public RestorableCurrencyConfig Config { get; }

        public float TimeUntilNextRegen { get; private set; }
        public bool IsRegenerating { get; private set; }

        public event Action<float> TimeUntilNextRegenChanged;
        public event Action<bool> RegeneratingChanged;

        private readonly Func<DateTime> _utcNow;
        private DateTime _lastRegenTime;
        private CancellationTokenSource _regenCts;
        private bool _disposed;

        public RestorableCurrencyContainer(
            CurrencyContainer currency,
            RestorableCurrencyConfig config,
            Func<DateTime> utcNow = null)
        {
            Currency = currency ?? throw new ArgumentNullException(nameof(currency));
            Config = config ?? throw new ArgumentNullException(nameof(config));
            if (config.RegenInterval <= 0f)
                throw new ArgumentOutOfRangeException(nameof(config), "RegenInterval must be positive.");

            _utcNow = utcNow ?? (() => DateTime.UtcNow);
            _lastRegenTime = _utcNow();
        }

        public void StartRegen()
        {
            if (_disposed) throw new ObjectDisposedException(nameof(RestorableCurrencyContainer));
            ApplyElapsed();
            StopRegen();
            _regenCts = new CancellationTokenSource();
            RunRegenLoopAsync(_regenCts.Token).Forget();
        }

        public void StopRegen()
        {
            if (_regenCts != null)
            {
                _regenCts.Cancel();
                _regenCts.Dispose();
                _regenCts = null;
            }

            SetRegenerating(false);
        }

        public void ApplyElapsed()
        {
            var now = _utcNow();
            if (Currency.Balance >= Config.MaxAmount)
            {
                _lastRegenTime = now;
                SetRegenerating(false);
                SetTimeUntilNext(0f);
                return;
            }

            SetRegenerating(true);
            double elapsed = (now - _lastRegenTime).TotalSeconds;
            if (elapsed < 0d)
            {
                _lastRegenTime = now;
                SetTimeUntilNext(Config.RegenInterval);
                return;
            }

            if (elapsed >= Config.RegenInterval)
            {
                int ticks = (int)(elapsed / Config.RegenInterval);
                long toAdd = Math.Min((long)ticks * Config.RegenAmount, Config.MaxAmount - Currency.Balance);
                if (toAdd > 0)
                    Currency.Add(toAdd);

                _lastRegenTime = _lastRegenTime.AddSeconds(ticks * Config.RegenInterval);
                elapsed = (now - _lastRegenTime).TotalSeconds;
            }

            if (Currency.Balance >= Config.MaxAmount)
            {
                _lastRegenTime = now;
                SetRegenerating(false);
                SetTimeUntilNext(0f);
            }
            else
            {
                SetTimeUntilNext(Mathf.Max(0f, Config.RegenInterval - (float)elapsed));
            }
        }

        private async UniTaskVoid RunRegenLoopAsync(CancellationToken token)
        {
            try
            {
                while (!token.IsCancellationRequested)
                {
                    ApplyElapsed();
                    await UniTask.Delay(TimeSpan.FromSeconds(1), DelayType.UnscaledDeltaTime, PlayerLoopTiming.Update, token);
                }
            }
            catch (OperationCanceledException)
            {
                // Expected on StopRegen / Dispose.
            }
        }

        private void SetTimeUntilNext(float value)
        {
            if (Mathf.Approximately(TimeUntilNextRegen, value)) return;
            TimeUntilNextRegen = value;
            TimeUntilNextRegenChanged?.Invoke(value);
        }

        private void SetRegenerating(bool value)
        {
            if (IsRegenerating == value) return;
            IsRegenerating = value;
            RegeneratingChanged?.Invoke(value);
        }

        #region ISavableState

        public string UniqueKey() => $"RestorableCurrency_{Config.CurrencyId}";

        public Memento SaveState() => new RestorableMemento(this);

        public void LoadState(Memento memento)
        {
            if (memento is RestorableMemento m)
            {
                Currency.Set(m.Balance);
                _lastRegenTime = DateTime.FromBinary(m.LastRegenTimeBinary);
                ApplyElapsed();
            }
        }

        [Serializable]
        public class RestorableMemento : Memento
        {
            public long Balance;
            public long LastRegenTimeBinary;

            public RestorableMemento(RestorableCurrencyContainer source) : base(source)
            {
                Balance = source.Currency.Balance;
                LastRegenTimeBinary = source._lastRegenTime.ToBinary();
            }
        }

        #endregion

        public void Dispose()
        {
            if (_disposed) return;
            _disposed = true;
            StopRegen();
            TimeUntilNextRegenChanged = null;
            RegeneratingChanged = null;
        }
    }
}
