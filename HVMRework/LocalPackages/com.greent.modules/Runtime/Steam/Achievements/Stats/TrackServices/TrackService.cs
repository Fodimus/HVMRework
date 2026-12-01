using System;

namespace GreenT.Modules.Steam.Achievements
{
    public class InstantTrackService : TrackService<bool>
    {
        public InstantTrackService(AchievementService achievementService, AchievementDTO achievement) 
            : base(achievementService, achievement,"", true)
        {
        }
    }
    
    public class IntTrackService : TrackService<int>
    {
        public IntTrackService(AchievementService achievementService, AchievementDTO achievement
            , string statsKey, int targetValue)
            : base(achievementService, achievement, statsKey, targetValue)
        {
        }
    }
    
    public abstract class TrackService<TData> : ITrackService
        where TData : struct, IComparable
    {
        public TData TargetValue { get; }

        public string StatsKey { get; }

        protected readonly AchievementService AchievementService;
        protected readonly AchievementDTO Achievement;

        public TrackService(AchievementService achievementService, AchievementDTO achievement, string statsKey, TData targetValue)
        {
            AchievementService = achievementService;
            Achievement = achievement;
            TargetValue = targetValue;
            StatsKey = statsKey;
        }

        public virtual void Track()
        {
            throw new NotImplementedException();
        }

        protected bool IsComplete() => AchievementService.IsComplete(Achievement);

    }
}