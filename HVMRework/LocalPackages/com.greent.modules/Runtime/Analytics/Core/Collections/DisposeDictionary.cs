using System;
using System.Collections.Generic;

namespace GreenT.Modules.Analytics.Collections
{
    public class DisposeDictionary : Dictionary<int, IDisposable>
    {
        public void ClearStreams()
        {
            foreach (var stream in Values)
                stream?.Dispose();
            Clear();
        }

        public void FreeStream(int id)
        {
            if (!ContainsKey(id)) return;
            this[id]?.Dispose();
            Remove(id);
        }
    }
}
