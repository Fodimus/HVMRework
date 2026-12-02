using System;
using System.Collections.Generic;
namespace BattleArena.Progression
{

    internal sealed class CampaignStageStars
    {

        readonly PlayerJourney core;
        internal CampaignStageStars(PlayerJourney core) => this.core = core;

        public int BestStageStars(int stageId)
        {
            if (core.threeStarStages?.Contains(stageId) == true) return 3;
            return core.stageGrades?.Find(row => row.stageId == stageId)?.stars ?? 0;
        }

        internal void RecordStageStars(int stageId, int stars)
        {
            if (stars <= BestStageStars(stageId)) return;
            if (stars == 3)
            {
                (core.threeStarStages ??= new List<int>()).Add(stageId);
                core.stageGrades?.RemoveAll(row => row.stageId == stageId);
                return;
            }
            var grades = core.stageGrades ??= new List<CampaignStageGrade>();
            var previous = grades.Find(row => row.stageId == stageId);
            if (previous == null) grades.Add(new CampaignStageGrade { stageId = stageId, stars = stars });
            else previous.stars = stars;
        }
    }
}
