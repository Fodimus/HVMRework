using System;
using System.IO;
using System.Runtime.Serialization;
using System.Runtime.Serialization.Formatters.Binary;
using System.Threading;
using System.Threading.Tasks;
using GreenT.Modules.Saves.Serialization;

using UnityEngine;

namespace GreenT.Modules.Saves
{
    public class FileSerializer : ISaveProvider
    {
        // Windows: a scanner or indexer can hold the just-written profile open without delete sharing for a moment;
        // replacing it then fails while both files stay intact. The commit retries that briefly, then reports it.
        static readonly int[] ReplaceRetryDelaysMs = { 10, 25, 50, 100, 200, 400 };

        readonly string fileName;
        readonly SerializationBinder binder;
        public string FilePath => Path.Combine(Application.persistentDataPath, fileName);

        public FileSerializer(string fileName, SerializationBinder binder = null)
        {
            if (string.IsNullOrWhiteSpace(fileName) || Path.GetFileName(fileName) != fileName)
                throw new ArgumentException("A save file name without directory components is required.", nameof(fileName));
            this.fileName = fileName;
            this.binder = binder;
        }

        public void Serialize(SavedData state)
        {
#if UNITY_WEBGL && !UNITY_EDITOR
            throw new NotSupportedException("WebGL callers must await SerializeAsync to acknowledge IndexedDB commit.");
#else
            WriteFile(Encode(state));
#endif
        }

        public async Task SerializeAsync(SavedData state, CancellationToken cancellationToken)
        {
            cancellationToken.ThrowIfCancellationRequested();
            byte[] bytes = Encode(state);
            cancellationToken.ThrowIfCancellationRequested();
#if UNITY_WEBGL && !UNITY_EDITOR
            await BrowserBinaryStorage.WriteAsync(fileName, bytes);
#else
            // A started commit is not cancelled: it lands or fails explicitly.
            string temporary = WriteTemporary(bytes);
            try
            {
                for (int attempt = 0; !TryCommit(temporary, attempt == ReplaceRetryDelaysMs.Length); attempt++)
                    await Task.Delay(ReplaceRetryDelaysMs[attempt]);
            }
            finally { DeleteTemporary(temporary); }
#endif
        }

        public async Task<SavedData> LoadAsync(CancellationToken cancellationToken)
        {
            cancellationToken.ThrowIfCancellationRequested();
#if UNITY_WEBGL && !UNITY_EDITOR
            byte[] bytes = await BrowserBinaryStorage.ReadAsync(fileName);
            return bytes == null ? null : Decode(bytes);
#else
            await Task.CompletedTask;
            return ReadFile();
#endif
        }

        public SavedData ReadFile()
        {
#if UNITY_WEBGL && !UNITY_EDITOR
            throw new NotSupportedException("WebGL callers must await LoadAsync.");
#else
            byte[] bytes;
            try { bytes = File.ReadAllBytes(FilePath); }
            catch (FileNotFoundException) { return null; }
            catch (DirectoryNotFoundException) { return null; }
            return Decode(bytes);
#endif
        }


        byte[] Encode(SavedData state)
        {
            if (state == null) throw new ArgumentNullException(nameof(state));
            using var stream = new MemoryStream();
            new BinaryFormatter { Binder = binder }.Serialize(stream, state);
            return stream.ToArray();
        }

        SavedData Decode(byte[] bytes)
        {
            using var stream = new MemoryStream(bytes, false);
            if (!(new BinaryFormatter { Binder = binder }.Deserialize(stream) is SavedData data))
                throw new SerializationException("The binary profile does not contain SavedData.");
            if (stream.Position != stream.Length)
                throw new SerializationException("Unexpected trailing bytes in the binary profile.");
            return data;
        }

        void WriteFile(byte[] bytes)
        {
            string temporary = WriteTemporary(bytes);
            try
            {
                for (int attempt = 0; !TryCommit(temporary, attempt == ReplaceRetryDelaysMs.Length); attempt++)
                    Thread.Sleep(ReplaceRetryDelaysMs[attempt]);
            }
            finally { DeleteTemporary(temporary); }
        }

        string WriteTemporary(byte[] bytes)
        {
            Directory.CreateDirectory(Path.GetDirectoryName(FilePath));
            string temporary = FilePath + "." + Guid.NewGuid().ToString("N") + ".tmp";
            try
            {
                using var stream = new FileStream(temporary, FileMode.CreateNew, FileAccess.Write, FileShare.None);
                stream.Write(bytes, 0, bytes.Length);
                stream.Flush(true);
            }
            catch
            {
                DeleteTemporary(temporary);
                throw;
            }
            return temporary;
        }

        // True once the temporary file is the profile. False when the replace failed on a sharing conflict and left both
        // files in place, so the caller may retry; on the last attempt that failure is thrown like any other.
        bool TryCommit(string temporary, bool lastAttempt)
        {
            try
            {
                if (File.Exists(FilePath)) File.Replace(temporary, FilePath, null);
                else File.Move(temporary, FilePath);
                return true;
            }
            catch (Exception error) when (error is IOException || error is UnauthorizedAccessException)
            {
                // ReplaceFile can fail after removing the old profile (Win32 1176/1177); the new data is then only in
                // the temporary file, which is moved into place instead of being deleted with the old profile gone.
                if (!File.Exists(FilePath) && File.Exists(temporary))
                {
                    File.Move(temporary, FilePath);
                    return true;
                }
                if (lastAttempt || !SharingConflict(error) || !File.Exists(temporary)) throw;
                return false;
            }
        }

        // Sharing violation, lock violation, «unable to remove the file to be replaced», access denied.
        static bool SharingConflict(Exception error)
        {
            int code = error.HResult & 0xFFFF;
            return code == 32 || code == 33 || code == 1175 || code == 5;
        }

        static void DeleteTemporary(string temporary)
        {
            // Cleanup cannot turn a successful commit into a reported failure.
            try { if (File.Exists(temporary)) File.Delete(temporary); }
            catch (IOException) { }
            catch (UnauthorizedAccessException) { }
        }
    }
}
