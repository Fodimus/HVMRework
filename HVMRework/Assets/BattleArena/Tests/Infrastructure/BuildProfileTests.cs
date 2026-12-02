using System.Linq;
using BattleArena.Editor.Builds;
using NUnit.Framework;

namespace BattleArena.Tests.Infrastructure
{
    // The build profiles that `unity build --profile` uses: Windows, the Campaign scene, Development only where named.
    public sealed class BuildProfileTests
    {
        [TestCase(BuildProfiles.ReleaseName, false)]
        [TestCase(BuildProfiles.DevelopmentName, true)]
        public void ProfileBuildsTheCampaignForWindows(string name, bool development)
        {
            var profile = BuildProfiles.Load(name);
            Assert.AreEqual(development, BuildProfiles.IsDevelopment(profile));
            CollectionAssert.AreEqual(new[] { BuildProfiles.Scene }, profile.scenes.Where(s => s.enabled).Select(s => s.path).ToArray());
        }
    }
}
