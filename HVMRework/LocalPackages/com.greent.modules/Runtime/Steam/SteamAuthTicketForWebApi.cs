using System;
using UnityEngine;
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
using Steamworks;
#endif

namespace GreenT.Modules.Steam
{
    public class SteamAuthTicketResult
    {
        public User User { get; }
        public string Ticket { get; }

        public SteamAuthTicketResult(User user, string ticket)
        {
            User = user;
            Ticket = ticket;
        }
    }

    public class SteamAuthTicketForWebApi : IDisposable
    {
        private readonly User _user;
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
        private Callback<GetTicketForWebApiResponse_t> _authTicketCallback;
#endif

        public event Action<SteamAuthTicketResult> OnSuccess;
        public event Action<string> OnFail;

        public SteamAuthTicketForWebApi(User user)
        {
            _user = user;
        }

        public void AuthTicketForWebApiResponse()
        {
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
            if (!SteamState.Initialized)
            {
                OnFail?.Invoke("SteamAPI is not initialized.");
                return;
            }

            _authTicketCallback?.Dispose();
            _authTicketCallback = Callback<GetTicketForWebApiResponse_t>.Create(OnAuthCallback);
            SignInWithSteam();
#else
            OnFail?.Invoke("Steamworks.NET is not enabled for this platform.");
#endif
        }

#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
        private void OnAuthCallback(GetTicketForWebApiResponse_t response)
        {
            var authResult = response.m_eResult;
            if (authResult != EResult.k_EResultOK)
            {
                OnFail?.Invoke("Steam auth failed: " + authResult);
                return;
            }

            var sessionTicket = BitConverter.ToString(response.m_rgubTicket, 0, (int)response.m_cubTicket)
                .Replace("-", string.Empty);

            Debug.Log("[Steam] Auth ticket received.");
            _user.PlayerID = SteamUser.GetSteamID().ToString();
            OnSuccess?.Invoke(new SteamAuthTicketResult(_user, sessionTicket));
        }

        private static void SignInWithSteam()
        {
            HAuthTicket authTicket = SteamUser.GetAuthTicketForWebApi(SteamState.IDENTITY);
            Debug.Log("[Steam] AuthTicket requested: " + authTicket);
        }
#endif

        public void Dispose()
        {
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
            _authTicketCallback?.Dispose();
            _authTicketCallback = null;
#endif
            OnSuccess = null;
            OnFail = null;
        }
    }
}
