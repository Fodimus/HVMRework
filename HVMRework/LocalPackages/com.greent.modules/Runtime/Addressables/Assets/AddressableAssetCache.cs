using System;
using System.Threading;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.ResourceManagement.AsyncOperations;
using AddressablesApi = UnityEngine.AddressableAssets.Addressables;

namespace GreenT.Modules.Addressables
{
    // The composition lifetime owns retained assets. Individual consumers must not release them.
    public sealed class AddressableAssetCache : IDisposable
    {
        readonly Dictionary<string, AsyncOperationHandle> _cache = new Dictionary<string, AsyncOperationHandle>();
        bool _disposed;
        readonly CancellationTokenSource lifetime = new();
        public CancellationToken CancellationToken => lifetime.Token;
        public int Count => _cache.Count;
        public bool IsDisposed => _disposed;
        public void Add(string key, AsyncOperationHandle handle)
        {
            if (_disposed) throw new ObjectDisposedException(nameof(AddressableAssetCache));
            if (!handle.IsValid() || handle.Status != AsyncOperationStatus.Succeeded)
                throw new ArgumentException("Only successfully loaded assets can enter the cache.");
            if (_cache.ContainsKey(key)) throw new InvalidOperationException("An asset already owns this cache key: " + key);
            _cache.Add(key, handle);
        }
        public T GetAsset<T>(string key) where T : UnityEngine.Object
        {
            if (_disposed) throw new ObjectDisposedException(nameof(AddressableAssetCache));
            return (T)_cache[key].Result;
        }
        public bool HasAsset(string key) => IsValid(key);
        public bool IsValid(string key) => !_disposed && _cache.TryGetValue(key, out var handle)
            && handle.IsValid() && handle.Status == AsyncOperationStatus.Succeeded;
        public void Release(string key)
        {
            if (!_cache.TryGetValue(key, out var handle)) return;
            _cache.Remove(key);
            if (handle.IsValid()) AddressablesApi.Release(handle);
        }
        public void ReleaseAll()
        {
            foreach (var handle in _cache.Values)
                if (handle.IsValid()) AddressablesApi.Release(handle);
            _cache.Clear();
        }
        public void Dispose()
        {
            if (_disposed) return;
            _disposed = true;
            lifetime.Cancel();
            ReleaseAll();
            lifetime.Dispose();
        }
    }
}
