using System;
using System.Collections.Generic;
using System.Threading;
using Cysharp.Threading.Tasks;
using UnityEngine;
namespace GreenT.Modules.Configs
{
    public sealed class ConfigInitService : Zenject.IInitializable, IDisposable
    {
        readonly ConfigLoader loader;
        readonly ConfigBatchInitializer initializer;
        readonly List<IConfigInitializerEntry> entries;
        readonly CancellationTokenSource lifetime = new();
        UniTask initialization;
        bool started;
        public ConfigParser.Folder Folder { get; private set; }
        public bool IsInitialized { get; private set; }
        public ConfigInitService(ConfigLoader configLoader, ConfigBatchInitializer batchInitializer, List<IConfigInitializerEntry> entries)
        { loader=configLoader;initializer=batchInitializer;this.entries=entries; }
        public void Initialize() => InitializeAsync(lifetime.Token).Forget(Debug.LogException);
        public UniTask InitializeAsync(CancellationToken cancellationToken)
        {
            cancellationToken.ThrowIfCancellationRequested();
            if (!started) { started=true; initialization=Load().Preserve(); }
            return initialization.AttachExternalCancellation(cancellationToken);
        }
        async UniTask Load()
        {
            if (loader?.configBatch == null) throw new InvalidOperationException("Assign the configuration batch.");
            Folder=ConfigParser.GetConfigFolder(loader.configBatch.text);
            foreach (var entry in entries) initializer.Add(entry);
            if (!await initializer.InitializeAll(Folder,lifetime.Token)) throw new InvalidOperationException("Configuration initialization failed.");
            lifetime.Token.ThrowIfCancellationRequested();
            IsInitialized=true;
        }
        public void Dispose() { lifetime.Cancel();lifetime.Dispose(); }
    }
}
