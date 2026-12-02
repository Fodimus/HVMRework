using System.Collections.Generic;

namespace BattleArena.Progression
{
    // Store achievements earned by campaign progress. The ids are the platform's achievement names; unlocking an
    // achievement twice is harmless, so the whole set is reported after every campaign battle.
    public static class ProgressAchievements
    {
        public const string FirstVictory = "CAMPAIGN_FIRST_VICTORY";
        static readonly int[] TeamLevels = { 10, 30, 60 };

        public static IEnumerable<string> Earned(PlayerJourney profile)
        {
            if (profile.completedStages.Count > 0) yield return FirstVictory;
            foreach (var level in TeamLevels)
                if (profile.teamLevel >= level) yield return "TEAM_LEVEL_" + level;
        }
    }
}
