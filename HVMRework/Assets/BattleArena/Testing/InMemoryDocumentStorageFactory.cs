using System;
using System.Collections.Generic;
using System.IO;
using BattleArena.Ports;

namespace BattleArena.Testing
{
    // Documents kept as text in memory, with the same read, backup and commit rules as the file storage.
    // Tests can seed or inspect the text through Files ("<directory>/<file>" and "<directory>/<file>.bak").
    public sealed class InMemoryDocumentStorageFactory : IDocumentStorageFactory
    {
        public Dictionary<string, string> Files { get; } = new Dictionary<string, string>(StringComparer.Ordinal);

        public IDocumentStorage<T> Create<T>(string directory, string fileName, IDocumentFormat<T> format, string unreadableMessage)
            where T : class => new Storage<T>(this, Path.Combine(directory, fileName), format, unreadableMessage);

        private sealed class Storage<T> : IDocumentStorage<T>, IDocumentTransaction<T> where T : class
        {
            private readonly InMemoryDocumentStorageFactory owner;
            private readonly string path;
            private readonly IDocumentFormat<T> format;
            private readonly string unreadableMessage;

            public Storage(InMemoryDocumentStorageFactory owner, string path, IDocumentFormat<T> format, string unreadableMessage)
            {
                this.owner = owner;
                this.path = path;
                this.format = format;
                this.unreadableMessage = unreadableMessage;
            }

            public TResult Transact<TResult>(Func<IDocumentTransaction<T>, TResult> work)
            {
                lock (owner.Files) return work(this);
            }

            public T Read(Func<T, bool> isValid, out bool fromBackup)
            {
                fromBackup = false;
                if (TryRead(path, isValid, out var document)) return document;
                if (TryRead(path + ".bak", isValid, out var backup))
                {
                    fromBackup = true;
                    return backup;
                }
                if (owner.Files.ContainsKey(path) || owner.Files.ContainsKey(path + ".bak"))
                    throw new InvalidDataException(unreadableMessage);
                return null;
            }

            public void Commit(T document, bool keepBackup)
            {
                if (document == null) throw new ArgumentNullException(nameof(document));
                if (keepBackup && owner.Files.TryGetValue(path, out var previous)) owner.Files[path + ".bak"] = previous;
                owner.Files[path] = format.Serialize(document);
            }

            private bool TryRead(string file, Func<T, bool> isValid, out T document)
            {
                document = owner.Files.TryGetValue(file, out var text) ? format.Deserialize(text) : null;
                return document != null && (isValid == null || isValid(document));
            }
        }
    }
}
