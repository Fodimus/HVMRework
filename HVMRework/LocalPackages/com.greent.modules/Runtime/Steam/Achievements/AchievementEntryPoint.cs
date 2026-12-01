using System;

namespace GreenT.Modules.Steam.Achievements
{
    public class AchievementEntryPoint : IDisposable
    {
        private readonly BindCallbackService _bindCallbackService;
        private readonly AchievementStats _achievementStats;
        private readonly IGameStarter _gameStarter;

        private bool _subscribed;
        private bool _tracked;

        public AchievementEntryPoint(
            BindCallbackService bindCallbackService,
            AchievementStats achievementStats,
            IGameStarter gameStarter = null)
        {
            _bindCallbackService = bindCallbackService;
            _achievementStats = achievementStats;
            _gameStarter = gameStarter;
        }

        public void Initialize()
        {
            _bindCallbackService.Bind();

            if (_gameStarter != null)
            {
                if (_gameStarter.IsGameActive)
                {
                    TrackOnce();
                }
                else if (!_subscribed)
                {
                    _gameStarter.GameActiveChanged += OnGameActiveChanged;
                    _subscribed = true;
                }
            }
            else
            {
                TrackOnce();
            }
        }

        private void OnGameActiveChanged(bool isActive)
        {
            if (!isActive) return;
            Unsubscribe();
            TrackOnce();
        }

        private void TrackOnce()
        {
            if (_tracked) return;
            _tracked = true;
            _achievementStats.Track();
        }

        private void Unsubscribe()
        {
            if (!_subscribed || _gameStarter == null) return;
            _gameStarter.GameActiveChanged -= OnGameActiveChanged;
            _subscribed = false;
        }

        public void Dispose()
        {
            Unsubscribe();
        }
    }
}
