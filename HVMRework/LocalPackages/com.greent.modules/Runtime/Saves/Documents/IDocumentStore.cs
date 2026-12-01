using System;

namespace GreenT.Modules.Saves.Documents
{
    // A single saved document (a player profile, settings) kept as one file with a backup copy.
    // Work runs under an exclusive lock, so a read-change-write sequence cannot interleave with another process.
    public interface IDocumentStore<T> where T : class
    {
        TResult Transact<TResult>(Func<IDocumentSession<T>, TResult> work);
    }

    public interface IDocumentSession<T> where T : class
    {
        // Returns the saved document, or the backup when the main file is unreadable or rejected by isValid,
        // or null when neither file exists. Throws System.IO.InvalidDataException with the store's message when files exist but none is usable.
        T Read(Func<T, bool> isValid, out bool fromBackup);

        // Writes the document atomically. keepBackup moves the previous file to the backup copy.
        void Commit(T document, bool keepBackup);
    }
}
