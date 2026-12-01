using System;
using System.Collections.Generic;
using Zenject;

namespace GreenT.Modules.Steam.Achievements
{
    public class AchievementStats
    {
        public List<ITrackService> TrackServices = new List<ITrackService>();

        public AchievementStats(
            [InjectOptional] IAchievementTrackerFactory trackersFactory = null,
            [InjectOptional] List<ITrackService> singletonTrackServices = null)
        {
            if (trackersFactory != null)
            {
                foreach (AchievementIdType type in Enum.GetValues(typeof(AchievementIdType)))
                {
                    var service = trackersFactory.Create(type);
                    if (service != null)
                        TrackServices.Add(service);
                }
            }

            if (singletonTrackServices != null)
            {
                TrackServices.AddRange(singletonTrackServices);
            }
        }

        public void Track()
        {
            foreach (var trackService in TrackServices)
            {
                trackService.Track();
            }
        }
    }
}