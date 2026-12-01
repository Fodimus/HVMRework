using System;

namespace BattleArena.Ports
{
    // One saved document (the player profile) kept as a file with a backup copy. Work runs under an exclusive
    // lock, so a read-change-write sequence never interleaves with another game process.
    public interface IDocumentStorage<T> where T : class
    {
        TResult Transact<TResult>(Func<IDocumentTransaction<T>, TResult> work);
    }

    public interface IDocumentTransaction<T> where T : class
    {
        // The saved document, or its backup when the main file is unreadable or rejected by isValid, or null when
        // neither exists. Throws System.IO.InvalidDataException with the storage's message when files exist but none is usable.
        T Read(Func<T, bool> isValid, out bool fromBackup);

        // Writes the document atomically. keepBackup keeps the previous file as the backup copy.
        void Commit(T document, bool keepBackup);
    }

    // Converts the document to and from text. Deserialize returns null when the text is not a readable document.
    public interface IDocumentFormat<T> where T : class
    {
        string Serialize(T document);
        T Deserialize(string text);
    }

    public interface IDocumentStorageFactory
    {
        IDocumentStorage<T> Create<T>(string directory, string fileName, IDocumentFormat<T> format, string unreadableMessage)
            where T : class;
    }
}
