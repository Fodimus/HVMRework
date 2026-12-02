using System.Linq;
using BattleArena.Progression;
using NUnit.Framework;

namespace BattleArena.Tests.Game
{
    public sealed class ProgressAchievementsTests
    {
        [Test]
        public void NewProfileEarnsNothing() =>
            CollectionAssert.IsEmpty(ProgressAchievements.Earned(new PlayerJourney { teamLevel = 1 }));

        [Test]
        public void VictoriesAndTeamLevelsEarnTheirAchievements()
        {
            var profile = new PlayerJourney { teamLevel = 31 };
            profile.completedStages.Add(1);
            CollectionAssert.AreEqual(new[] { ProgressAchievements.FirstVictory, "TEAM_LEVEL_10", "TEAM_LEVEL_30" },
                ProgressAchievements.Earned(profile).ToArray());
        }
    }
}
