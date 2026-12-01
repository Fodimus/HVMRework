using System.Collections.Generic;

namespace GreenT.Modules.Steam.Achievements
{
    public sealed class AchievementCallbackProvider
    {
        public List<BaseAchievementCallback> Collection { get; } = new List<BaseAchievementCallback>();

        public void Add(BaseAchievementCallback callback)
        {
            Collection.Add(callback);
        }
    }
}
