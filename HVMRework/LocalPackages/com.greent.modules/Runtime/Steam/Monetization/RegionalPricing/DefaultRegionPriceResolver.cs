namespace GreenT.Modules.Steam.Monetization.RegionalPricing
{
    public class DefaultRegionPriceResolver : BasePriceResolver
    {
        private readonly string _setupRegion;

        public DefaultRegionPriceResolver(string setupRegion, LocalizedPriceManager localizedPriceManager) :
            base(localizedPriceManager)
        {
            _setupRegion = setupRegion;
        }

        public override void Initialize()
        {
            Setup(_setupRegion);
        }
    }
}
