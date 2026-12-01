#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
using Steamworks;
#endif

namespace GreenT.Modules.Steam
{
    public static class SteamState
    {
        public const string IDENTITY = "unityauthenticationservice";

        public static bool EverInitialized { get; private set; }
        public static bool Initialized { get; private set; }

#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
        public static SteamAPIWarningMessageHook_t SteamAPIWarningMessageHook;
#endif

        public static void SetEverInitialized(bool state) => EverInitialized = state;
        public static void SetInitialized(bool state) => Initialized = state;
    }
}
