using GreenT.Modules.Saves.Serialization;
using System;
using System.Threading;
using System.Threading.Tasks;

namespace GreenT.Modules.Saves
{
    public class SaveController
    {
        readonly Saver saver;
        readonly FileSerializer fileSerializer;

        public SaveController(Saver saver, FileSerializer fileSerializer)
        {
            this.saver = saver ?? throw new ArgumentNullException(nameof(saver));
            this.fileSerializer = fileSerializer;
        }

        public Task<SavedData> LoadSave(CancellationToken cancellationToken)
        {
            return fileSerializer.LoadAsync(cancellationToken);
        }

        public void LoadState(SavedData savedData)
        {
            if (savedData != null)
            {
                saver.LoadState(savedData);
            }
        }

        public void SaveToLocal()
        {
            if (saver.SuppressSaving)
                throw new InvalidOperationException("Saving is suppressed; no state was committed.");

            // Return only after the provider finishes; write errors belong to the caller.
            fileSerializer.Serialize(PrepareSaveData());
        }

        SavedData PrepareSaveData()
        {
            var savedData = new SavedData
            {
                UpdatedAt = DateTimeOffset.UtcNow.ToUnixTimeSeconds(),
                Data = saver.GetState()
            };
            return savedData;
        }
    }
}
