using System.Linq;
#if ODIN_INSPECTOR
using Sirenix.OdinInspector;
#endif
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
using Steamworks;
#endif
using UnityEngine;
using Zenject;

namespace GreenT.Modules.Steam.Achievements
{
    public class AchievementServiceCheat : MonoBehaviour
    {
#if !FAKE_REGISTRATION
        [Header("Runtime only")]
        public AchievementIdType idType;
        public StatsType statsType;

        private AchievementService _achievementService;
        private AchievementProvider _provider;

        [Inject]
        private void Init(AchievementService achievementService, AchievementProvider provider)
        {
            _achievementService = achievementService;
            _provider = provider;
        }

#if ODIN_INSPECTOR
        [Button]
#endif
        public void PrintIntStat()
        {
            _achievementService.GetStat(statsType.ToString(), out int value);
            Debug.Log($"{statsType} value = {value}");
        }

#if ODIN_INSPECTOR
        [Button]
#endif
        public void UnlockSelectedAchievement()
        {
            var achievementDto = _provider.Collection.FirstOrDefault(ach => ach.AchievementIdType == idType);
            if (achievementDto != null)
                _achievementService.UnlockAchievement(achievementDto);
        }

#if ODIN_INSPECTOR
        [Button]
#endif
        public void ClearAll()
        {
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
            if (SteamState.Initialized)
                SteamUserStats.ResetAllStats(true);
#endif
        }

#if ODIN_INSPECTOR
        [Button]
#endif
        public void ClearSelectedAchievement()
        {
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
            if (SteamState.Initialized)
                SteamUserStats.ClearAchievement(idType.ToString());
#endif
        }
#endif
    }
}
