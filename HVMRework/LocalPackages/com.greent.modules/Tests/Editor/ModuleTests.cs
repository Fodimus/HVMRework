using System;
using System.Collections.Generic;
using System.IO;
using GreenT.Modules.Currency;
using GreenT.Modules.Localization;
using GreenT.Modules.Saves.Documents;
using GreenT.Modules.Time;
using NUnit.Framework;
using Zenject;

namespace GreenT.Modules.Tests
{
    public sealed class AtomicFileDocumentStoreTests
    {
        sealed class TextSerializer : IDocumentSerializer<string[]>
        {
            public string Serialize(string[] document) => document[0];
            public string[] Deserialize(string text) => text.StartsWith("#") ? null : new[] { text };
        }

        string folder;

        [SetUp]
        public void CreateFolder() => folder = Path.Combine(Path.GetTempPath(), "greent-store-" + Guid.NewGuid().ToString("N"));

        [TearDown]
        public void DeleteFolder()
        {
            if (Directory.Exists(folder)) Directory.Delete(folder, true);
        }

        AtomicFileDocumentStore<string[]> Store() => new AtomicFileDocumentStore<string[]>(folder, "doc.txt", new TextSerializer(), "unreadable");

        [Test]
        public void CommitWritesUtf8WithoutBomAndKeepsTheBackup()
        {
            var store = Store();
            store.Transact(s => { s.Commit(new[] { "первый" }, true); s.Commit(new[] { "второй" }, true); return 0; });
            var bytes = File.ReadAllBytes(store.Path);
            Assert.AreNotEqual(0xEF, bytes[0], "No byte order mark.");
            Assert.AreEqual("второй", File.ReadAllText(store.Path));
            Assert.AreEqual("первый", File.ReadAllText(store.Path + ".bak"));
            Assert.IsFalse(File.Exists(store.Path + ".writing"));
        }

        [Test]
        public void ReadRecoversFromTheBackupAndReportsIt()
        {
            var store = Store();
            store.Transact(s => { s.Commit(new[] { "a" }, true); s.Commit(new[] { "b" }, true); return 0; });
            File.WriteAllText(store.Path, "#corrupt");
            bool fromBackup = false;
            Assert.AreEqual("a", store.Transact(s => s.Read(null, out fromBackup))[0]);
            Assert.IsTrue(fromBackup);
        }

        [Test]
        public void UnusableFilesThrowWithTheConfiguredMessage()
        {
            Directory.CreateDirectory(folder);
            File.WriteAllText(Path.Combine(folder, "doc.txt"), "#corrupt");
            var error = Assert.Throws<InvalidDataException>(() => Store().Transact(s => s.Read(null, out _)));
            Assert.AreEqual("unreadable", error.Message);
        }

        [Test]
        public void TheLockExcludesASecondTransaction()
        {
            var store = Store();
            store.Transact(s => Assert.Throws<IOException>(() => Store().Transact(_ => 0)));
        }

        [Test]
        public void RejectsFileNamesWithDirectories()
        {
            Assert.Throws<ArgumentException>(() => new AtomicFileDocumentStore<string[]>(folder, "a/b.txt", new TextSerializer()));
        }
    }

    public sealed class ManualClockTests
    {
        [Test]
        public void MovesOnlyWhenTold()
        {
            var start = new DateTime(2026, 1, 1, 0, 0, 0, DateTimeKind.Utc);
            IClock clock = new ManualClock(start);
            Assert.AreEqual(start, clock.GetTime());
            ((ManualClock)clock).Advance(TimeSpan.FromMinutes(5));
            Assert.AreEqual(start.AddMinutes(5), clock.GetTime());
        }
    }

    public sealed class LocalizationServiceTests : ZenjectUnitTestFixture
    {
        [Test]
        public void InstallerBindsTheInterfaceAndReportsLoadingState()
        {
            LocalizationInstaller.Install(Container, "ru");
            var service = Container.Resolve<ILocalizationService>();
            Assert.IsFalse(service.IsLoaded);
            Assert.IsFalse(service.TryGetText("title", out _));

            var russian = new LocalizationDictionary { { "title", "Арена" } };
            Container.Resolve<LocalizationProvider>().LoadFromConfig(new Dictionary<string, LocalizationDictionary> { { "ru", russian } });

            Assert.IsTrue(service.IsLoaded);
            Assert.IsTrue(service.TryGetText("title", out var text));
            Assert.AreEqual("Арена", text);
            Assert.IsFalse(service.TryGetText("missing", out _));
            Assert.AreEqual("", service.Text("missing"));
        }
    }

    public sealed class CurrencyServiceTests
    {
        [Test]
        public void SpendsOnlyWhatIsAvailableAndNotifiesSubscribers()
        {
            var service = new SimpleCurrencyService();
            service.Register("gold", 10);
            var seen = new List<long>();
            using (service.SubscribeBalance("gold", seen.Add))
            {
                Assert.IsTrue(service.TrySpend("gold", 4));
                Assert.IsFalse(service.TrySpend("gold", 7));
                service.Add("gold", 1);
            }
            CollectionAssert.AreEqual(new[] { 10, 6, 7 }, seen);
            Assert.AreEqual(0, service.GetBalance("unknown"));
        }
    }
}
