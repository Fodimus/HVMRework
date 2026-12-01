using System;
using GreenT.Modules.Net;
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
using Steamworks;
#endif

namespace GreenT.Modules.Steam.Achievements
{
    public class AchievementService
    {
        public void GetStat(string statsKey, out int statsValue)
        {
            statsValue = 0;
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
            if (SteamState.Initialized)
                SteamUserStats.GetStat(statsKey, out statsValue);
#endif
        }

        public void GetStat(string statsKey, out float statsValue)
        {
            statsValue = 0f;
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
            if (SteamState.Initialized)
                SteamUserStats.GetStat(statsKey, out statsValue);
#endif
        }

        public void SetStat(string statsKey, int currentValue)
        {
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
            if (SteamState.Initialized)
                SteamUserStats.SetStat(statsKey, currentValue);
#endif
        }

        public void SetStat(string statsKey, float currentValue)
        {
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
            if (SteamState.Initialized)
                SteamUserStats.SetStat(statsKey, currentValue);
#endif
        }

        public bool IsComplete(AchievementDTO achievement)
        {
            bool achieved = false;
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
            if (!SteamState.Initialized) return false;
            try
            {
                SteamUserStats.GetAchievement(achievement.AchievementIdType.ToString(), out achieved);
            }
            catch (Exception e)
            {
                e.LogException();
            }
#endif
            return achieved;
        }

        public void UnlockAchievement(AchievementDTO achievementDto)
        {
            achievementDto.Achieved = true;
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
            if (!SteamState.Initialized) return;
            SteamUserStats.SetAchievement(achievementDto.AchievementIdType.ToString());
            StoreStats();
#endif
        }

        public void UpdateStats()
        {
            StoreStats();
        }

        private static void StoreStats()
        {
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
            if (SteamState.Initialized)
                SteamUserStats.StoreStats();
#endif
        }
    }
}
