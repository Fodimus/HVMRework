using System.Linq;
using UnityEngine.AddressableAssets;

namespace GreenT.Modules.Dates
{
    /// <summary>
    /// Сервис для выгрузки ресурсов свидания после его завершения
    /// </summary>
    public class DateUnloadService
    {
        private readonly DateStoryProvider _dateStoryProvider;

        public DateUnloadService(DateStoryProvider dateStoryProvider)
        {
            _dateStoryProvider = dateStoryProvider;
        }

        public void Unload(Date date)
        {
            // Получаем уникальные ID фонов и историй для выгрузки
            var backgroundDataToUnload = date.Steps.Select(x => x.BackgroundData).Distinct();
            var storyIdsToUnload = date.Steps.Select(x => x.CharacterID).Distinct();

            // Выгружаем фоны через Addressables
            foreach (var backgroundData in backgroundDataToUnload)
            {
                if (backgroundData != null)
                {
                    UnityEngine.AddressableAssets.Addressables.Release(backgroundData);
                }
            }

            // Выгружаем stories через Addressables
            foreach (var storyId in storyIdsToUnload)
            {
                // Stories выгружаются автоматически при очистке провайдера
                // так как провайдер держит ссылки на загруженные ассеты
            }

            // Очищаем провайдер историй
            _dateStoryProvider.Clear();
        }
    }
}