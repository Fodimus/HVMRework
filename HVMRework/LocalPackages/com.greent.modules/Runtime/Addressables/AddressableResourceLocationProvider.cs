using System;
using System.Collections.Generic;
using System.Threading;
using Cysharp.Threading.Tasks;
using UnityEngine.ResourceManagement.ResourceLocations;
using AddressablesApi = UnityEngine.AddressableAssets.Addressables;
namespace GreenT.Modules.Addressables
{
    public sealed class AddressableResourceLocationProvider
    {
        public async UniTask<IList<IResourceLocation>> GetLocations(string label, CancellationToken cancellationToken)
        {
            if (string.IsNullOrEmpty(label)) throw new ArgumentException("A label is required.", nameof(label));
            cancellationToken.ThrowIfCancellationRequested();
            var handle = AddressablesApi.LoadResourceLocationsAsync(label);
            try
            {
                await UniTask.WaitUntil(() => handle.IsDone, cancellationToken: cancellationToken);
                cancellationToken.ThrowIfCancellationRequested();
                if (handle.Status != UnityEngine.ResourceManagement.AsyncOperations.AsyncOperationStatus.Succeeded)
                    throw handle.OperationException ?? new InvalidOperationException("Location lookup failed: " + label);
                return new List<IResourceLocation>(handle.Result);
            }
            finally { if (handle.IsValid()) AddressablesApi.Release(handle); }
        }
    }
}
