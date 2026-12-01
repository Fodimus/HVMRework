using System;
using System.IO;
using System.Text;
using System.Threading;

namespace GreenT.Modules.Saves.Documents
{
    // Keeps a document in <directory>/<file name> with "<file>.bak" as the previous copy and "<file>.lock" as the
    // cross-process lock. A commit writes "<file>.writing", flushes it to disk and swaps it in with File.Replace.
    public sealed class AtomicFileDocumentStore<T> : IDocumentStore<T> where T : class
    {
        private const int SharingViolation = unchecked((int)0x80070020);
        private const int UnableToRemoveReplaced = unchecked((int)0x80070497);
        private const int ReplaceAttempts = 4;

        private readonly IDocumentSerializer<T> serializer;
        private readonly string unreadableMessage;

        public AtomicFileDocumentStore(string directory, string fileName, IDocumentSerializer<T> serializer,
            string unreadableMessage = "Neither the saved document nor its backup could be read.")
        {
            if (string.IsNullOrWhiteSpace(fileName) || System.IO.Path.GetFileName(fileName) != fileName)
                throw new ArgumentException("A file name without directory components is required.", nameof(fileName));
            Directory.CreateDirectory(directory);
            Path = System.IO.Path.Combine(directory, fileName);
            this.serializer = serializer ?? throw new ArgumentNullException(nameof(serializer));
            this.unreadableMessage = unreadableMessage;
        }

        public string Path { get; }

        public TResult Transact<TResult>(Func<IDocumentSession<T>, TResult> work)
        {
            using (new FileStream(Path + ".lock", FileMode.OpenOrCreate, FileAccess.ReadWrite, FileShare.None))
                return work(new Session(this));
        }

        private sealed class Session : IDocumentSession<T>
        {
            private readonly AtomicFileDocumentStore<T> store;

            public Session(AtomicFileDocumentStore<T> store) => this.store = store;

            public T Read(Func<T, bool> isValid, out bool fromBackup) => store.Read(isValid, out fromBackup);

            public void Commit(T document, bool keepBackup) => store.Commit(document, keepBackup);
        }

        private T Read(Func<T, bool> isValid, out bool fromBackup)
        {
            fromBackup = false;
            string backup = Path + ".bak";
            if (File.Exists(Path) && TryRead(Path, isValid, out var document)) return document;
            if (File.Exists(backup) && TryRead(backup, isValid, out var copy))
            {
                fromBackup = true;
                return copy;
            }
            if (File.Exists(Path) || File.Exists(backup)) throw new InvalidDataException(unreadableMessage);
            return null;
        }

        private bool TryRead(string file, Func<T, bool> isValid, out T document)
        {
            document = serializer.Deserialize(File.ReadAllText(file));
            return document != null && (isValid == null || isValid(document));
        }

        private void Commit(T document, bool keepBackup)
        {
            if (document == null) throw new ArgumentNullException(nameof(document));
            string temporary = Path + ".writing";
            byte[] bytes = new UTF8Encoding(false).GetBytes(serializer.Serialize(document));
            using (var file = new FileStream(temporary, FileMode.Create, FileAccess.Write, FileShare.None))
            {
                file.Write(bytes, 0, bytes.Length);
                file.Flush(true);
            }
            if (!File.Exists(Path))
            {
                File.Move(temporary, Path);
                return;
            }
            for (int attempt = 0; ; attempt++)
            {
                try
                {
                    File.Replace(temporary, Path, keepBackup ? Path + ".bak" : null);
                    return;
                }
                catch (IOException error) when (attempt < ReplaceAttempts && System.IO.Path.DirectorySeparatorChar == '\\' &&
                    (error.HResult == UnableToRemoveReplaced || error.HResult == SharingViolation) &&
                    File.Exists(temporary) && File.Exists(Path))
                {
                    // Windows can briefly deny replacing the file or deleting the old backup (an indexer or a scanner
                    // holds it). Retry the same flushed bytes while still holding the lock.
                    Thread.Sleep(15 << attempt);
                }
            }
        }
    }
}
