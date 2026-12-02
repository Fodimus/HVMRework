using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Infrastructure;
using BattleArena.Progression;
using NUnit.Framework;
using UnityEngine;

namespace BattleArena.Tests.Game
{
    // Every profile saved by the game before the refactoring (Tests/Fixtures~/Saves, captured at stage 0) must open
    // through the new storage without losing data, and saving it again must write the same JSON as before.
    // Lives in the predefined editor assembly because JourneyStore is still in Assembly-CSharp (moves in stage 6).
    public sealed class ProfileMigrationTests
    {
        static string Fixtures => Path.Combine(Application.dataPath, "BattleArena", "Tests", "Fixtures~", "Saves");

        static IEnumerable<string> Profiles() =>
            Directory.GetFiles(Path.Combine(Application.dataPath, "BattleArena", "Tests", "Fixtures~", "Saves"), "*.json")
                .Select(Path.GetFileNameWithoutExtension).OrderBy(name => name, StringComparer.Ordinal);

        string folder;

        [SetUp]
        public void CreateFolder() => folder = Path.Combine(Path.GetTempPath(), "ba-migration-" + Guid.NewGuid().ToString("N"));

        [TearDown]
        public void DeleteFolder()
        {
            if (Directory.Exists(folder)) Directory.Delete(folder, true);
        }

        [Test]
        public void FixturesArePresent() => Assert.AreEqual(57, Profiles().Count());

        [TestCaseSource(nameof(Profiles))]
        public void SavedProfileOpensAndSavesUnchanged(string name)
        {
            string saved = File.ReadAllText(Path.Combine(Fixtures, name + ".json"));
            Directory.CreateDirectory(folder);
            File.WriteAllText(Path.Combine(folder, JourneyStore.FileName), saved);
            var expected = JsonUtility.FromJson<PlayerJourney>(saved);

            var store = new JourneyStore(folder, () => throw new AssertionException("The saved profile was not found."),
                new GreenTDocumentStorageFactory(), new JourneyFormat());
            var profile = store.Load();

            Assert.AreEqual(PlayerJourney.CurrentVersion, profile.version);
            Assert.AreEqual(expected.teamLevel, profile.teamLevel);
            Assert.AreEqual(expected.coins, profile.coins);
            Assert.AreEqual(expected.gems, profile.gems);
            Assert.AreEqual(expected.energy, profile.energy);
            CollectionAssert.AreEqual(expected.heroes.Select(h => (h.unitId, h.level)), profile.heroes.Select(h => (h.unitId, h.level)));
            CollectionAssert.AreEqual(expected.completedStages, profile.completedStages);
            Assert.AreEqual(saved, File.ReadAllText(Path.Combine(folder, JourneyStore.FileName)),
                "Opening a current profile must not rewrite it.");

            store.Change(_ => { });
            Assert.AreEqual(JsonUtility.ToJson(profile), File.ReadAllText(Path.Combine(folder, JourneyStore.FileName)),
                "Saving again must write the profile JSON exactly as the previous store did.");
            Assert.AreEqual(saved, File.ReadAllText(Path.Combine(folder, JourneyStore.FileName + ".bak")),
                "The previous file must become the backup copy.");
        }

        [Test]
        public void CorruptProfileRecoversFromTheBackup()
        {
            string saved = File.ReadAllText(Path.Combine(Fixtures, "bag-sale.json"));
            Directory.CreateDirectory(folder);
            File.WriteAllText(Path.Combine(folder, JourneyStore.FileName), "{ broken");
            File.WriteAllText(Path.Combine(folder, JourneyStore.FileName + ".bak"), saved);

            var profile = new JourneyStore(folder, () => throw new AssertionException("unused"), new GreenTDocumentStorageFactory(), new JourneyFormat()).Load();

            Assert.AreEqual(JsonUtility.FromJson<PlayerJourney>(saved).teamLevel, profile.teamLevel);
            Assert.AreEqual(JsonUtility.ToJson(profile), File.ReadAllText(Path.Combine(folder, JourneyStore.FileName)),
                "The recovered profile is written back as the main file.");
        }

        [Test]
        public void UnreadableProfileAndBackupReportTheGameMessage()
        {
            Directory.CreateDirectory(folder);
            File.WriteAllText(Path.Combine(folder, JourneyStore.FileName), "{ broken");
            var store = new JourneyStore(folder, () => throw new AssertionException("unused"), new GreenTDocumentStorageFactory(), new JourneyFormat());
            var error = Assert.Throws(Is.InstanceOf<InvalidDataException>(), () => store.Load());
            Assert.AreEqual("Не удалось прочитать сохранение кампании и его резервную копию.", error.Message);
        }

        [Test]
        public void NewPlayerGetsAFreshProfile()
        {
            var campaign = CampaignCatalog.Load();
            campaign.TryGetTeamLevel(1, out var first);
            var profile = new JourneyStore(folder, () => PlayerJourney.Create(campaign, first.MaxEnergy, BattleArena.Infrastructure.ProfileStores.Now), new GreenTDocumentStorageFactory(), new JourneyFormat()).Load();
            Assert.AreEqual(PlayerJourney.CurrentVersion, profile.version);
            Assert.IsTrue(File.Exists(Path.Combine(folder, JourneyStore.FileName)));
        }
    }
}
