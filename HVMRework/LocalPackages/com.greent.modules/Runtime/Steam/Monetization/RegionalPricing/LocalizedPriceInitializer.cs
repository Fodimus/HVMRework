using System.Collections.Generic;
using System.Threading;
using Cysharp.Threading.Tasks;
using GreenT.Modules.Configs;

namespace GreenT.Modules.Steam.Monetization.RegionalPricing
{
    public class LocalizedPriceInitializer : StructureInitializer<IEnumerable<LocalizedPrice>>
    {
        private readonly IRegionPriceResolver _priceResolver;
        private readonly IManager<LocalizedPrice> _manager;

        public LocalizedPriceInitializer(
            IManager<LocalizedPrice> manager,
            IRegionPriceResolver priceResolver,
            IEnumerable<IStructureInitializer> others = null)
            : base(others)
        {
            _manager = manager;
            _priceResolver = priceResolver;
        }

        public override UniTask<bool> Initialize(IEnumerable<LocalizedPrice> products, CancellationToken cancellationToken)
        {
            cancellationToken.ThrowIfCancellationRequested();
            _manager.AddRange(products);
            _priceResolver.Initialize();
            isInitialized = true;
            return UniTask.FromResult(true);
        }
    }
}
