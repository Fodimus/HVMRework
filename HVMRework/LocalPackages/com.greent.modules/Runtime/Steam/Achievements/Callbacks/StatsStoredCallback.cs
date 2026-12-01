using UnityEngine;
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
using Steamworks;
#endif

namespace GreenT.Modules.Steam.Achievements
{
    public sealed class StatsStoredCallback : BaseAchievementCallback, IHaveCallback
    {
        private readonly StatsReceivedCallback _statsReceivedCallback;
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
        private Callback<UserStatsStored_t> _userStatsStored;
#endif

        public StatsStoredCallback(StatsReceivedCallback statsReceivedCallback)
        {
            _statsReceivedCallback = statsReceivedCallback;
        }

#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
        public override void BindCallback()
        {
            _userStatsStored?.Dispose();
            _userStatsStored = Callback<UserStatsStored_t>.Create(OnUserStatsStored);
        }

        private void OnUserStatsStored(UserStatsStored_t pCallback)
        {
            if ((ulong)gameId == pCallback.m_nGameID)
            {
                if (EResult.k_EResultOK == pCallback.m_eResult)
                {
                    Debug.Log("[Steam] StoreStats - success");
                }
                else if (EResult.k_EResultInvalidParam == pCallback.m_eResult)
                {
                    Debug.Log("[Steam] StoreStats - some failed to validate");
                    var callback = new UserStatsReceived_t
                    {
                        m_eResult = EResult.k_EResultOK,
                        m_nGameID = (ulong)gameId
                    };
                    _statsReceivedCallback.OnUserStatsReceived(callback);
                }
                else
                {
                    Debug.Log("[Steam] StoreStats - failed, " + pCallback.m_eResult);
                }
            }
        }
#endif
    }
}
