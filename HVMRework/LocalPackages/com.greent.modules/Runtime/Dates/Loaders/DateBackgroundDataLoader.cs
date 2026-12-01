using GreenT.Modules.Addressables;
using GreenT.Modules.Dates.Infrastructure.AssetLoading;

namespace GreenT.Modules.Dates
{
    /// <summary>
    /// Загрузчик фоновых данных свиданий (DateBackgroundData) через Addressables.
    /// </summary>
    public class DateBackgroundDataLoader : DateAssetLoader<string, DateBackgroundData>
    {
        private const string LabelFormat = "date/background/{0}";

        public DateBackgroundDataLoader(AddressablesService addressablesService)
            : base(addressablesService)
        {
        }

        protected override string GetLabel(string key)
        {
            return string.Format(LabelFormat, key);
        }
    }
}
