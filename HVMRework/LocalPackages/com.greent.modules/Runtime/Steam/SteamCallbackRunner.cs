using Zenject;
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
using Steamworks;
#endif

namespace GreenT.Modules.Steam
{
    public sealed class SteamCallbackRunner : ITickable
    {
        public void Tick()
        {
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
            if (!SteamState.Initialized)
                return;

            SteamAPI.RunCallbacks();
#endif
        }
    }
}
