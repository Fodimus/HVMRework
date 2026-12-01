using System;
using System.Collections.Generic;

namespace BattleArena.Progression
{
    [Serializable]
    public sealed class CampaignStageGrade
    {
        public int stageId, stars;
    }

    public sealed partial class PlayerJourney
    {
        public List<CampaignStageGrade> stageGrades;

        public int BestStageStars(int stageId)
        {
            if (threeStarStages?.Contains(stageId) == true) return 3;
            return stageGrades?.Find(row => row.stageId == stageId)?.stars ?? 0;
        }

        internal void RecordStageStars(int stageId, int stars)
        {
            if (stars <= BestStageStars(stageId)) return;
            if (stars == 3)
            {
                (threeStarStages ??= new List<int>()).Add(stageId);
                stageGrades?.RemoveAll(row => row.stageId == stageId);
                return;
            }
            var grades = stageGrades ??= new List<CampaignStageGrade>();
            var previous = grades.Find(row => row.stageId == stageId);
            if (previous == null) grades.Add(new CampaignStageGrade { stageId = stageId, stars = stars });
            else previous.stars = stars;
        }
    }
}
