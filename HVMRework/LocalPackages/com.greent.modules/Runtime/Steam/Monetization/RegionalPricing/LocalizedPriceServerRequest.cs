using System.Threading;
using Cysharp.Threading.Tasks;
using GreenT.Modules.Net;

namespace GreenT.Modules.Steam.Monetization.RegionalPricing
{
    public class LocalizedPriceServerRequest
    {
        private readonly string _url;
        private readonly LocalizedPriceInitializer _initializer;

        public LocalizedPriceServerRequest(string url, LocalizedPriceInitializer initializer)
        {
            _url = url;
            _initializer = initializer;
        }

        public async UniTask<bool> Fetch(CancellationToken cancellationToken = default)
        {
            var prices = await HttpRequestExecutor.GetCollectionFromRequest<LocalizedPrice>(_url, cancellationToken: cancellationToken);
            return await _initializer.Initialize(prices, cancellationToken);
        }
    }
}
