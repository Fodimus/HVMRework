#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
using Steamworks;
#endif

namespace GreenT.Modules.Steam
{
    public class SteamWarningMessageHandler
    {
        private readonly SteamNativeMethods _steamNativeMethods;

        public SteamWarningMessageHandler(SteamNativeMethods steamNativeMethods)
        {
            _steamNativeMethods = steamNativeMethods;
        }

        public void SetWarningMessageHook()
        {
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
            if (!SteamState.Initialized || SteamState.SteamAPIWarningMessageHook != null) return;
            SteamState.SteamAPIWarningMessageHook = new SteamAPIWarningMessageHook_t(SteamNativeMethods.SteamAPIDebugTextHook);
            SteamClient.SetWarningMessageHook(SteamState.SteamAPIWarningMessageHook);
#endif
        }
    }
}
