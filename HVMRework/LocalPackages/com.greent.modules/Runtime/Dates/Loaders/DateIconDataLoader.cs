using GreenT.Modules.Addressables;
using GreenT.Modules.Dates.Infrastructure.AssetLoading;

namespace GreenT.Modules.Dates
{
    /// <summary>
    /// Загрузчик иконок свиданий (DateIconData) через Addressables.
    /// </summary>
    public class DateIconDataLoader : DateAssetLoader<int, DateIconData>
    {
        private const string LabelFormat = "date/icon/{0}";

        public DateIconDataLoader(AddressablesService addressablesService)
            : base(addressablesService)
        {
        }

        protected override string GetLabel(int key)
        {
            return string.Format(LabelFormat, key);
        }
    }
}
