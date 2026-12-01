using System;
using System.Collections.Generic;
using System.Threading;
using Cysharp.Threading.Tasks;
using UnityEngine.AddressableAssets;
using UnityEngine.ResourceManagement.AsyncOperations;
using UnityEngine.ResourceManagement.ResourceLocations;
using Object = UnityEngine.Object;
using AddressablesApi = UnityEngine.AddressableAssets.Addressables;

namespace GreenT.Modules.Addressables
{
    // Loads assets by address. Each address and type is loaded once and kept until Release, like Resources.Load
    // with Resources.UnloadAsset. A missing address returns null instead of throwing, so callers can probe for
    // optional assets. Load blocks (WaitForCompletion) for code that cannot await; LoadAsync does not.
    public sealed class AddressableKeyLoader : IDisposable
    {
        private readonly Dictionary<(string, Type), AsyncOperationHandle> handles = new Dictionary<(string, Type), AsyncOperationHandle>();
        private readonly Dictionary<Object, (string, Type)> owners = new Dictionary<Object, (string, Type)>();
        private readonly Dictionary<(string, Type), bool> known = new Dictionary<(string, Type), bool>();
        private bool disposed;
        private bool initialized;

        public int LoadedCount => handles.Count;

        public bool Exists<T>(string address) where T : Object
        {
            ThrowIfDisposed();
            var key = (address, typeof(T));
            if (known.TryGetValue(key, out var exists)) return exists;
            // Synchronous catalog lookup: cheaper than an async LoadResourceLocationsAsync per call.
            if (!initialized)
            {
                AddressablesApi.InitializeAsync().WaitForCompletion();
                initialized = true;
            }
            exists = false;
            foreach (var locator in AddressablesApi.ResourceLocators)
                if (locator.Locate(address, typeof(T), out IList<IResourceLocation> locations) && locations.Count > 0)
                {
                    exists = true;
                    break;
                }
            known[key] = exists;
            return exists;
        }

        public T Load<T>(string address) where T : Object
        {
            if (string.IsNullOrEmpty(address) || !Exists<T>(address)) return null;
            var key = (address, typeof(T));
            if (!handles.TryGetValue(key, out var handle))
            {
                handle = AddressablesApi.LoadAssetAsync<T>(address);
                handle.WaitForCompletion();
                Track(key, handle);
            }
            return handle.Result as T;
        }

        public async UniTask<T> LoadAsync<T>(string address, CancellationToken cancellationToken) where T : Object
        {
            if (string.IsNullOrEmpty(address) || !Exists<T>(address)) return null;
            var key = (address, typeof(T));
            if (!handles.TryGetValue(key, out var handle))
            {
                handle = AddressablesApi.LoadAssetAsync<T>(address);
                Track(key, handle);
            }
            await handle.ToUniTask(cancellationToken: cancellationToken);
            return handle.Result as T;
        }

        // Releases an asset this loader returned; other objects are ignored.
        public void Release(Object asset)
        {
            if (asset == null || !owners.TryGetValue(asset, out var key)) return;
            owners.Remove(asset);
            if (handles.TryGetValue(key, out var handle))
            {
                handles.Remove(key);
                if (handle.IsValid()) AddressablesApi.Release(handle);
            }
        }

        public void Dispose()
        {
            if (disposed) return;
            disposed = true;
            foreach (var handle in handles.Values)
                if (handle.IsValid()) AddressablesApi.Release(handle);
            handles.Clear();
            owners.Clear();
        }

        private void Track((string, Type) key, AsyncOperationHandle handle)
        {
            handles[key] = handle;
            if (handle.IsDone) Own(key, handle);
            else handle.Completed += completed => Own(key, completed);
        }

        private void Own((string, Type) key, AsyncOperationHandle handle)
        {
            if (handle.Status == AsyncOperationStatus.Succeeded && handle.Result is Object asset && asset != null)
                owners[asset] = key;
        }

        private void ThrowIfDisposed()
        {
            if (disposed) throw new ObjectDisposedException(nameof(AddressableKeyLoader));
        }
    }
}
