using System;
using System.Collections.Generic;
using GreenT.Modules.Saves.Serialization;

namespace GreenT.Modules.Saves
{
    [Serializable]
    public class SavedData
    {
        public long UpdatedAt;
        public List<Memento> Data;

        public SavedData(long updatedAt, List<Memento> data)
        {
            UpdatedAt = updatedAt;
            Data = data;
        }

        public SavedData(){}
    }
}