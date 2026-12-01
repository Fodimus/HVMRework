using System;
using GreenT.Modules.Net;
using UnityEngine;
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
using Steamworks;
#endif

namespace GreenT.Modules.Steam
{
    public sealed class SteamSDKService : IDisposable
    {
        private readonly IExceptionHandler _exceptionHandler;

        public SteamSDKService(IExceptionHandler exceptionHandler)
        {
            _exceptionHandler = exceptionHandler;
        }

        public void Initialize()
        {
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
            if (SteamState.EverInitialized)
            {
                HandleException();
                return;
            }

            CheckErrors();

            if (RestartAppIfNeed())
                return;

            if (!InitSteamAPI())
                return;

            SteamState.SetEverInitialized(true);
#else
            _exceptionHandler.Handle(new PlatformNotSupportedException("Steamworks.NET is not enabled for this platform/build."));
#endif
        }

#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
        private bool InitSteamAPI()
        {
            var initializedResult = SteamAPI.Init();
            SteamState.SetInitialized(initializedResult);
            if (!initializedResult)
            {
                _exceptionHandler.Handle(new Exception("[Steamworks.NET] SteamAPI_Init() failed. Make sure the Steam client is running and steam_appid.txt is configured."));
                return false;
            }

            this.SendLog("[Steamworks.NET] Initialized");
            var steamID = SteamUser.GetSteamID();
            Debug.Log($"[Steam] Initialized for SteamID: {steamID}");
            return true;
        }

        private bool RestartAppIfNeed()
        {
            try
            {
                if (SteamAPI.RestartAppIfNecessary(AppId_t.Invalid))
                {
                    Application.Quit();
                    return true;
                }
            }
            catch (DllNotFoundException)
            {
                const string reason = "[Steamworks.NET] Could not load [lib]steam_api.dll/so/dylib.";
                _exceptionHandler.Handle(new Exception(reason));
                Application.Quit();
                return true;
            }

            return false;
        }

        private void CheckErrors()
        {
            if (!Packsize.Test())
            {
                _exceptionHandler.Handle(new Exception("[Steamworks.NET] Packsize Test returned false."));
            }

            if (!DllCheck.Test())
            {
                _exceptionHandler.Handle(new Exception("[Steamworks.NET] DllCheck Test returned false."));
            }
        }
#endif

        public void Dispose()
        {
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
            if (SteamState.Initialized)
            {
                SteamAPI.Shutdown();
                SteamState.SetInitialized(false);
            }
#endif
        }

        private void HandleException()
        {
            _exceptionHandler.Handle(new Exception("Tried to initialize the SteamAPI twice in one session!"));
        }
    }
}
