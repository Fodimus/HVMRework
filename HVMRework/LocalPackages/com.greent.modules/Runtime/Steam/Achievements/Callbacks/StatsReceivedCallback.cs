using GreenT.Modules.Net;
using UnityEngine;
using LogType = GreenT.Modules.Net.LogType;
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
using Steamworks;
#endif

namespace GreenT.Modules.Steam.Achievements
{
    public sealed class StatsReceivedCallback : BaseAchievementCallback, IHaveCallback
    {
        private readonly AchievementProvider _achievementProvider;
        private readonly AchievementService _achievementService;
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
        private Callback<UserStatsReceived_t> _userStatsReceived;
#endif

        public StatsReceivedCallback(AchievementProvider achievementProvider, AchievementService achievementService)
        {
            _achievementProvider = achievementProvider;
            _achievementService = achievementService;
        }

#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
        public override void BindCallback()
        {
            _userStatsReceived?.Dispose();
            _userStatsReceived = Callback<UserStatsReceived_t>.Create(OnUserStatsReceived);
        }

        public void OnUserStatsReceived(UserStatsReceived_t pCallback)
        {
            if (!SteamState.Initialized)
                return;

            if ((ulong)gameId == pCallback.m_nGameID)
            {
                if (EResult.k_EResultOK == pCallback.m_eResult)
                {
                    this.SendLog("Received stats and achievements from Steam\n", LogType.PlayerStats);
                    _achievementService.UpdateStats();

                    foreach (AchievementDTO ach in _achievementProvider.Collection)
                    {
                        bool ret = SteamUserStats.GetAchievement(ach.AchievementIdType.ToString(), out ach.Achieved);
                        if (ret)
                        {
                            ach.Name = SteamUserStats.GetAchievementDisplayAttribute(ach.AchievementIdType.ToString(), "name");
                            ach.Description = SteamUserStats.GetAchievementDisplayAttribute(ach.AchievementIdType.ToString(), "desc");
                        }
                        else
                        {
                            Debug.LogWarning("SteamUserStats.GetAchievement failed for Achievement " + ach.AchievementIdType);
                        }
                    }
                }
                else
                {
                    this.SendLog("RequestStats - failed, " + pCallback.m_eResult, LogType.Net | LogType.PlayerStats);
                }
            }
        }
#endif
    }
}
