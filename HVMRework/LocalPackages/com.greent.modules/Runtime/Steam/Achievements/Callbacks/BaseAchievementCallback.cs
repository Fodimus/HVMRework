#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
using Steamworks;
#endif

namespace GreenT.Modules.Steam.Achievements
{
    public abstract class BaseAchievementCallback : IHaveCallback
    {
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
        protected CGameID gameId;

        public void Initialize(CGameID gameId)
        {
            this.gameId = gameId;
        }
#endif

        public virtual void BindCallback() { }
    }
}
