using System.Linq;
using System.Threading;
using Cysharp.Threading.Tasks;

namespace GreenT.Modules.Dates
{
    /// <summary>
    /// Loads backgrounds and character story assets for a date via Addressables (UniTask).
    /// </summary>
    public class DateLoadService
    {
        private readonly DateBackgroundDataLoader _backgroundDataLoader;
        private readonly DateStoryLoader _dateStoryLoader;
        private readonly DateStoryProvider _dateStoryProvider;

        public DateLoadService(
            DateBackgroundDataLoader backgroundDataLoader,
            DateStoryLoader dateStoryLoader,
            DateStoryProvider dateStoryProvider)
        {
            _backgroundDataLoader = backgroundDataLoader;
            _dateStoryLoader = dateStoryLoader;
            _dateStoryProvider = dateStoryProvider;
        }

        public async UniTask LoadDate(Date date, CancellationToken cancellationToken = default)
        {
            await LoadDateBackgrounds(date, cancellationToken);
            await LoadDateStories(date, cancellationToken);
        }

        private async UniTask LoadDateBackgrounds(Date date, CancellationToken cancellationToken)
        {
            foreach (var step in date.Steps)
            {
                cancellationToken.ThrowIfCancellationRequested();
                var backgroundData = await _backgroundDataLoader.Load(step.BackgroundID, cancellationToken);
                step.SetBackgroundData(backgroundData);
            }
        }

        private async UniTask LoadDateStories(Date date, CancellationToken cancellationToken)
        {
            foreach (var characterId in date.Steps.Select(x => x.CharacterID).Distinct())
            {
                cancellationToken.ThrowIfCancellationRequested();
                var story = await _dateStoryLoader.Load((date.ID, characterId), cancellationToken);
                _dateStoryProvider.Add(story);
            }
        }
    }
}
