using System;
using System.Threading;
using Cysharp.Threading.Tasks;
using UnityEngine;

namespace GreenT.Modules.Steam.Monetization.RegionalPricing
{
    public class RegionPriceResolver : BasePriceResolver, IDisposable
    {
        private string _steamRegion;
        private readonly SteamRegionRequest _regionRequest;
        private readonly CancellationTokenSource _lifetimeCts = new();
        private bool _disposed;

        public RegionPriceResolver(SteamRegionRequest regionRequest, LocalizedPriceManager localizedPriceManager)
            : base(localizedPriceManager)
        {
            _regionRequest = regionRequest;
        }

        public void OnAuth()
        {
            if (_disposed) return;
            FetchRegionAsync(_lifetimeCts.Token).Forget();
        }

        public async UniTask FetchRegionAsync(CancellationToken cancellationToken = default)
        {
            using var linked = CancellationTokenSource.CreateLinkedTokenSource(_lifetimeCts.Token, cancellationToken);
            try
            {
                var response = await _regionRequest.Post(linked.Token);
                if (response?.Data != null)
                    _steamRegion = response.Data.country;
            }
            catch (OperationCanceledException)
            {
                // Expected on dispose/cancel.
            }
            catch (Exception ex)
            {
                Debug.LogWarning($"[Steam] Failed to resolve region pricing: {ex.Message}");
            }
        }

        public override void Initialize()
        {
            Setup(_steamRegion);
        }

        public void Dispose()
        {
            if (_disposed) return;
            _disposed = true;
            _lifetimeCts.Cancel();
            _lifetimeCts.Dispose();
        }
    }
}
