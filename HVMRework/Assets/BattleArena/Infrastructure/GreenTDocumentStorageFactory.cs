using System;
using BattleArena.Ports;
using GreenT.Modules.Saves.Documents;

namespace BattleArena.Infrastructure
{
    // Documents on disk through GreenT Saves: atomic replace, a backup copy and a cross-process lock.
    public sealed class GreenTDocumentStorageFactory : IDocumentStorageFactory
    {
        public IDocumentStorage<T> Create<T>(string directory, string fileName, IDocumentFormat<T> format, string unreadableMessage)
            where T : class
        {
            if (format == null) throw new ArgumentNullException(nameof(format));
            return new Storage<T>(new AtomicFileDocumentStore<T>(directory, fileName, new Serializer<T>(format), unreadableMessage));
        }

        private sealed class Serializer<T> : IDocumentSerializer<T> where T : class
        {
            private readonly IDocumentFormat<T> format;

            public Serializer(IDocumentFormat<T> format) => this.format = format;

            public string Serialize(T document) => format.Serialize(document);

            public T Deserialize(string text) => format.Deserialize(text);
        }

        private sealed class Storage<T> : IDocumentStorage<T> where T : class
        {
            private readonly IDocumentStore<T> store;

            public Storage(IDocumentStore<T> store) => this.store = store;

            public TResult Transact<TResult>(Func<IDocumentTransaction<T>, TResult> work) =>
                store.Transact(session => work(new Transaction<T>(session)));
        }

        private sealed class Transaction<T> : IDocumentTransaction<T> where T : class
        {
            private readonly IDocumentSession<T> session;

            public Transaction(IDocumentSession<T> session) => this.session = session;

            public T Read(Func<T, bool> isValid, out bool fromBackup) => session.Read(isValid, out fromBackup);

            public void Commit(T document, bool keepBackup) => session.Commit(document, keepBackup);
        }
    }
}
