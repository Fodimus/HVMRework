using GreenT.Modules.Addressables;
using GreenT.Modules.Dates.Infrastructure.AssetLoading;

namespace GreenT.Modules.Dates
{
    /// <summary>
    /// Загрузчик историй свиданий (DateCharacterStories) через Addressables.
    /// </summary>
    public class DateStoryLoader : DateAssetLoader<(int dateId, int characterId), DateCharacterStories>
    {
        private const string LabelFormat = "date/{0}/story/{1}";

        public DateStoryLoader(AddressablesService addressablesService)
            : base(addressablesService)
        {
        }

        protected override string GetLabel((int dateId, int characterId) key)
        {
            return string.Format(LabelFormat, key.dateId, key.characterId);
        }
    }
}
