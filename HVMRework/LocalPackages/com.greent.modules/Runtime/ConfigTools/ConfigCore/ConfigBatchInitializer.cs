using System;
using System.Collections.Generic;
using System.Threading;
using Cysharp.Threading.Tasks;
namespace GreenT.Modules.Configs
{
    public sealed class ConfigBatchInitializer
    {
        readonly List<IConfigInitializerEntry> entries = new();
        public void Add(IConfigInitializerEntry entry) => entries.Add(entry ?? throw new ArgumentNullException(nameof(entry)));
        public void Add<T>(StructureInitializerProxyWithArrayFromConfig<T> proxy, RequestType type) => Add(new ConfigInitializerEntry<T>(proxy,type));
        public void Add<T>(StructureInitializerProxyWithElementFromConfig<T> proxy, RequestType type) => Add(new ConfigInitializerEntryElement<T>(proxy,type));
        public async UniTask<bool> InitializeAll(ConfigParser.Folder folder, CancellationToken cancellationToken)
        {
            foreach (var entry in entries)
            {
                cancellationToken.ThrowIfCancellationRequested();
                if (!await entry.Initialize(folder, cancellationToken)) return false;
            }
            return true;
        }
        public async UniTask<bool> InitializeAllParallel(ConfigParser.Folder folder, CancellationToken cancellationToken)
        {
            var tasks = new UniTask<bool>[entries.Count];
            for (int i=0;i<entries.Count;i++) tasks[i]=entries[i].Initialize(folder,cancellationToken);
            foreach (bool result in await UniTask.WhenAll(tasks)) if (!result) return false;
            return true;
        }
        public void Clear() => entries.Clear();
        public int Count => entries.Count;
        public IReadOnlyList<IConfigInitializerEntry> Entries => entries;
    }
}
