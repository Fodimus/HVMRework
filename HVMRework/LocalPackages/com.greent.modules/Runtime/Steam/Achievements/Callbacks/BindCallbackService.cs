#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
using Steamworks;
#endif

namespace GreenT.Modules.Steam.Achievements
{
    public class BindCallbackService
    {
        private readonly AchievementCallbackProvider _achievementCallbackProvider;

        public BindCallbackService(AchievementCallbackProvider achievementCallbackProvider)
        {
            _achievementCallbackProvider = achievementCallbackProvider;
        }

        public void Bind()
        {
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
            if (!SteamState.Initialized) return;
            var gameId = new CGameID(SteamUtils.GetAppID());
            foreach (var callback in _achievementCallbackProvider.Collection)
            {
                callback.Initialize(gameId);
                callback.BindCallback();
            }
#endif
        }
    }
}
