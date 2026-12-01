using UnityEngine;
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
using Steamworks;
#endif

namespace GreenT.Modules.Steam.Achievements
{
    public sealed class AchievementStoredCallback : BaseAchievementCallback
    {
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
        private Callback<UserAchievementStored_t> _userAchievementStored;

        public override void BindCallback()
        {
            _userAchievementStored?.Dispose();
            _userAchievementStored = Callback<UserAchievementStored_t>.Create(OnAchievementStored);
        }

        private void OnAchievementStored(UserAchievementStored_t pCallback)
        {
            if ((ulong)gameId == pCallback.m_nGameID)
            {
                if (pCallback.m_nMaxProgress == 0)
                {
                    Debug.Log($"[Steam] Achievement '{pCallback.m_rgchAchievementName}' unlocked!");
                }
                else
                {
                    Debug.Log($"[Steam] Achievement '{pCallback.m_rgchAchievementName}' progress ({pCallback.m_nCurProgress}/{pCallback.m_nMaxProgress})");
                }
            }
        }
#endif
    }
}
