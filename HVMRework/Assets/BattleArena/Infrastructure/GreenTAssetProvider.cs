using System;
using System.Diagnostics;
using System.Threading;
using BattleArena.Ports;
using Cysharp.Threading.Tasks;
using GreenT.Modules.Addressables;
using UnityEngine;
using UnityEngine.Profiling;
using Debug = UnityEngine.Debug;
using Object = UnityEngine.Object;

namespace BattleArena.Infrastructure
{
    // The asset port over the GreenT Addressables module. Development builds log how many blocking loads the
    // session made and how long they took, so content changes can be compared with the Resources baseline.
    public sealed class GreenTAssetProvider : IAssetProvider
    {
        private readonly AddressableKeyLoader loader;
        private readonly Stopwatch blocking = new Stopwatch();
        private readonly System.Collections.Generic.Dictionary<string, int> foldersLoaded = new System.Collections.Generic.Dictionary<string, int>();
        private int loads;

        public GreenTAssetProvider(AddressableKeyLoader loader)
        {
            this.loader = loader ?? throw new ArgumentNullException(nameof(loader));
            MemoryCheckpoints.Log("asset-provider");
            if (Debug.isDebugBuild)
                Application.quitting += () =>
                {
                    Debug.Log($"[Assets] blocking loads={loads} ms={blocking.ElapsedMilliseconds}");
                    foreach (var folder in System.Linq.Enumerable.OrderByDescending(foldersLoaded, pair => pair.Value))
                        Debug.Log($"[Assets] folder {folder.Key} loads={folder.Value}");
                    LogMemory();
                };
        }

        public T Load<T>(string address) where T : Object
        {
            var before = blocking.Elapsed;
            blocking.Start();
            try { return loader.Load<T>(address); }
            finally
            {
                blocking.Stop();
                loads++;
                if (loads == 1) MemoryCheckpoints.Log("first-asset");
                if (loads == 100) MemoryCheckpoints.Log("100-assets");
                if (Debug.isDebugBuild)
                {
                    var slash = address.LastIndexOf('/');
                    var folder = slash > 0 ? address.Substring(0, slash) : address;
                    foldersLoaded[folder] = foldersLoaded.TryGetValue(folder, out var count) ? count + 1 : 1;
                    double ms = (blocking.Elapsed - before).TotalMilliseconds;
                    if (ms >= SlowLoadMilliseconds) Debug.Log($"[Assets] slow load {address} ({typeof(T).Name}) {ms:F0} ms");
                }
            }
        }

        private const double SlowLoadMilliseconds = 15;

        // Development builds: where the memory went at the end of the session, to compare content layouts.
        private static void LogMemory()
        {
            const long mb = 1024 * 1024;
            long bundles = 0, textures = 0;
            int bundleCount = 0;
            foreach (var bundle in AssetBundle.GetAllLoadedAssetBundles())
            {
                bundleCount++;
                bundles += Profiler.GetRuntimeMemorySizeLong(bundle);
            }
            foreach (var texture in Resources.FindObjectsOfTypeAll<Texture>()) textures += Profiler.GetRuntimeMemorySizeLong(texture);
            Debug.Log($"[Memory] allocated={Profiler.GetTotalAllocatedMemoryLong() / mb} reserved={Profiler.GetTotalReservedMemoryLong() / mb} " +
                      $"monoHeap={Profiler.GetMonoHeapSizeLong() / mb} monoUsed={Profiler.GetMonoUsedSizeLong() / mb} " +
                      $"graphics={Profiler.GetAllocatedMemoryForGraphicsDriver() / mb} textures={textures / mb} " +
                      $"bundles={bundleCount} bundleMemory={bundles / mb}");
        }

        public UniTask<T> LoadAsync<T>(string address, CancellationToken cancellationToken) where T : Object =>
            loader.LoadAsync<T>(address, cancellationToken);

        public void Release(Object asset) => loader.Release(asset);
    }
}
