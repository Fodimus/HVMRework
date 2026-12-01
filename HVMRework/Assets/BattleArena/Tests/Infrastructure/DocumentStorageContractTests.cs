using System;
using System.IO;
using BattleArena.Infrastructure;
using BattleArena.Ports;
using BattleArena.Testing;
using NUnit.Framework;

namespace BattleArena.Tests.Infrastructure
{
    // One contract for every IDocumentStorageFactory: the GreenT file storage used by the game and the
    // in-memory double used by tests must behave the same.
    public abstract class DocumentStorageContract
    {
        sealed class Note { public string text; }

        sealed class NoteFormat : IDocumentFormat<Note>
        {
            public string Serialize(Note note) => note.text;
            public Note Deserialize(string text) => text == "corrupt" ? null : new Note { text = text };
        }

        protected string Folder;
        protected abstract IDocumentStorageFactory Factory { get; }
        protected abstract void Corrupt(string fileName);

        T Transact<T>(Func<IDocumentTransaction<Note>, T> work) =>
            Factory.Create(Folder, "note.json", new NoteFormat(), "unreadable note").Transact(work);

        void Commit(string text, bool keepBackup = true) => Transact(t => { t.Commit(new Note { text = text }, keepBackup); return 0; });

        [SetUp]
        public void CreateFolder() => Folder = Path.Combine(Path.GetTempPath(), "ba-storage-" + Guid.NewGuid().ToString("N"));

        [TearDown]
        public void DeleteFolder()
        {
            if (Directory.Exists(Folder)) Directory.Delete(Folder, true);
        }

        [Test]
        public void ReadsNothingBeforeTheFirstCommit()
        {
            Assert.IsNull(Transact(t => t.Read(null, out _)));
        }

        [Test]
        public void ReadsTheCommittedDocument()
        {
            Commit("one");
            bool fromBackup = true;
            Assert.AreEqual("one", Transact(t => t.Read(null, out fromBackup)).text);
            Assert.IsFalse(fromBackup);
        }

        [Test]
        public void FallsBackToThePreviousCopyWhenTheMainFileIsCorrupt()
        {
            Commit("one");
            Commit("two");
            Corrupt("note.json");
            bool fromBackup = false;
            Assert.AreEqual("one", Transact(t => t.Read(null, out fromBackup)).text);
            Assert.IsTrue(fromBackup);
        }

        [Test]
        public void FallsBackWhenTheDocumentIsRejected()
        {
            Commit("good");
            Commit("bad");
            Assert.AreEqual("good", Transact(t => t.Read(note => note.text != "bad", out _)).text);
        }

        [Test]
        public void ReportsUnreadableFilesWithTheStorageMessage()
        {
            Commit("only");
            Corrupt("note.json");
            var error = Assert.Throws(Is.InstanceOf<InvalidDataException>(), () => Transact(t => t.Read(null, out _)));
            Assert.AreEqual("unreadable note", error.Message);
        }

        [Test]
        public void CommitWithoutBackupKeepsTheOldBackup()
        {
            Commit("one");
            Commit("two");
            Commit("three", keepBackup: false);
            Corrupt("note.json");
            Assert.AreEqual("one", Transact(t => t.Read(null, out _)).text);
        }
    }

    public sealed class GreenTFileStorageContract : DocumentStorageContract
    {
        protected override IDocumentStorageFactory Factory { get; } = new GreenTDocumentStorageFactory();
        protected override void Corrupt(string fileName) => File.WriteAllText(Path.Combine(Folder, fileName), "corrupt");
    }

    public sealed class InMemoryStorageContract : DocumentStorageContract
    {
        readonly InMemoryDocumentStorageFactory factory = new InMemoryDocumentStorageFactory();
        protected override IDocumentStorageFactory Factory => factory;
        protected override void Corrupt(string fileName) => factory.Files[Path.Combine(Folder, fileName)] = "corrupt";
    }

    public sealed class CommandLineProfileLocationTests
    {
        [Test]
        public void ResolvesMainOtherAndVerificationProfiles()
        {
            var id = Guid.NewGuid();
            Assert.AreEqual(Path.Combine("P", "BattleArena"), new CommandLineProfileLocation(new string[0], "P", "T", true).Directory);
            Assert.AreEqual(Path.Combine("P", "BattleArenaProfiles", id.ToString("N")),
                new CommandLineProfileLocation(new[] { "-arena-profile", id.ToString() }, "P", "T", false).Directory);
            Assert.AreEqual(Path.Combine("T", "BattleArenaVerification", id.ToString("N")),
                new CommandLineProfileLocation(new[] { "-arena-verification-profile", id.ToString() }, "P", "T", true).Directory);
            Assert.AreEqual(Path.Combine("P", "BattleArena"),
                new CommandLineProfileLocation(new[] { "-arena-verification-profile", id.ToString() }, "P", "T", false).Directory,
                "Release builds ignore verification profiles.");
        }

        [Test]
        public void MalformedProfileIdFailsWhenTheProfileIsRead()
        {
            var location = new CommandLineProfileLocation(new[] { "-arena-profile", "nope" }, "P", "T", false);
            Assert.Throws<InvalidOperationException>(() => _ = location.Directory);
        }
    }
}
