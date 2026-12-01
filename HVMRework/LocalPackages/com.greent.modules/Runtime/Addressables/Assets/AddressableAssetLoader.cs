using System;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;
using Cysharp.Threading.Tasks;
using UnityEngine.AddressableAssets;
using UnityEngine.ResourceManagement.ResourceLocations;
using Object = UnityEngine.Object;
using AddressablesApi = UnityEngine.AddressableAssets.Addressables;
namespace GreenT.Modules.Addressables
{
    public sealed class AddressableAssetLoader
    {
        readonly AddressableAssetCache cache;
        readonly Dictionary<string, object> inFlight = new();
        public AddressableAssetLoader(AddressableAssetCache assetCache) => cache = assetCache;
        public int PendingCount => inFlight.Count;
        public UniTask<T> LoadAsset<T>(IResourceLocation location, CancellationToken cancellationToken) where T : Object
            => Load<T>(location, location == null ? null : location.InternalId + "|" + location.ProviderId, cancellationToken);
        public UniTask<T> LoadAsset<T>(AssetReference reference, CancellationToken cancellationToken) where T : Object
            => Load<T>(reference?.RuntimeKey, reference?.RuntimeKey.ToString(), cancellationToken);
        public async UniTask<IEnumerable<T>> LoadAssets<T>(IEnumerable<IResourceLocation> locations, CancellationToken cancellationToken) where T : Object
        {
            var result = new List<T>();
            foreach (var location in locations) result.Add(await LoadAsset<T>(location, cancellationToken));
            return result;
        }
        async UniTask<T> Load<T>(object address, string identity, CancellationToken cancellationToken) where T : Object
        {
            cancellationToken.ThrowIfCancellationRequested();
            if (cache.IsDisposed) throw new ObjectDisposedException(nameof(AddressableAssetCache));
            if (address == null || string.IsNullOrEmpty(identity)) throw new ArgumentException("An asset address is required.");
            string key = typeof(T).AssemblyQualifiedName + "|" + identity;
            if (cache.IsValid(key)) return cache.GetAsset<T>(key);
            Pending<T> pending;
            if (inFlight.TryGetValue(key, out var existing)) pending = (Pending<T>)existing;
            else
            {
                pending = new Pending<T>(cache.CancellationToken);
                inFlight.Add(key, pending);
                // Several views may await the same asset before it finishes loading.
                pending.Operation = LoadOwned<T>(address, key, pending).AsTask();
            }
            pending.Waiters++;
            try { return await pending.Operation.AsUniTask().AttachExternalCancellation(cancellationToken); }
            finally
            {
                if (--pending.Waiters == 0 && !pending.Finished)
                {
                    // Last waiter leaves: detach before cancelling so a new caller can retry.
                    if (inFlight.TryGetValue(key, out var current) && ReferenceEquals(current, pending)) inFlight.Remove(key);
                    pending.Cancellation.Cancel();
                }
            }
        }
        async UniTask<T> LoadOwned<T>(object address, string key, Pending<T> pending) where T : Object
        {
            UnityEngine.ResourceManagement.AsyncOperations.AsyncOperationHandle<T> handle = default;
            bool retained = false;
            try
            {
                handle = AddressablesApi.LoadAssetAsync<T>(address);
                await UniTask.WaitUntil(() => handle.IsDone, cancellationToken: pending.Cancellation.Token);
                pending.Cancellation.Token.ThrowIfCancellationRequested();
                if (handle.Status != UnityEngine.ResourceManagement.AsyncOperations.AsyncOperationStatus.Succeeded)
                    throw handle.OperationException ?? new InvalidOperationException("Asset load failed: " + key);
                var result = handle.Result;
                pending.Cancellation.Token.ThrowIfCancellationRequested();
                if (cache.IsDisposed) throw new ObjectDisposedException(nameof(AddressableAssetCache));
                cache.Add(key, handle);
                retained = true;
                return result;
            }
            finally
            {
                pending.Finished = true;
                if (inFlight.TryGetValue(key, out var current) && ReferenceEquals(current, pending)) inFlight.Remove(key);
                pending.Cancellation.Dispose();
                if (!retained && handle.IsValid()) AddressablesApi.Release(handle);
            }
        }
        sealed class Pending<T>
        {
            public readonly CancellationTokenSource Cancellation;
            public Pending(CancellationToken lifetime) => Cancellation = CancellationTokenSource.CreateLinkedTokenSource(lifetime);
            public Task<T> Operation;
            public int Waiters;
            public bool Finished;
        }
    }
}
