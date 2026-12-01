using System;
using UnityEngine;

namespace GreenT.Modules.Steam
{
    public static class SteamConstants
    {
        public static string GetSteamAppID()
        {
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
            try
            {
                if (!SteamState.Initialized) return string.Empty;
                return Steamworks.SteamUtils.GetAppID().ToString();
            }
            catch (Exception e)
            {
                Debug.LogError($"Error on try to get SteamAppID {e.GetType()}: {e.Message}");
                return string.Empty;
            }
#else
            return string.Empty;
#endif
        }

        public static string GetUserSteamID()
        {
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
            try
            {
                if (!SteamState.Initialized) return string.Empty;
                return Steamworks.SteamUser.GetSteamID().ToString();
            }
            catch (Exception e)
            {
                Debug.LogError($"Error on try to get UserSteamID {e.GetType()}: {e.Message}");
                return string.Empty;
            }
#else
            return string.Empty;
#endif
        }

        public static bool GetIsDev()
        {
#if UNITY_EDITOR || DEVELOPMENT_BUILD
            return true;
#else
            return false;
#endif
        }
    }
}
