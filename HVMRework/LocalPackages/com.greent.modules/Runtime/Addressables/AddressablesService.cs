using System.Linq;
using System.Collections.Generic;
using System.Threading;
using Cysharp.Threading.Tasks;
using UnityEngine.AddressableAssets;
using UnityEngine.ResourceManagement.AsyncOperations;
using Object = UnityEngine.Object;
using AddressablesApi = UnityEngine.AddressableAssets.Addressables;
namespace GreenT.Modules.Addressables
{
    public sealed class AddressablesService
    {
        public static string DownloadURL { get; private set; }
        readonly AddressableResourceLocationProvider locations;
        readonly AddressableAssetLoader loader;
        public AddressablesService(AddressableResourceLocationProvider resourceLocationProvider, AddressableAssetLoader addressableAssetLoader)
        { locations = resourceLocationProvider; loader = addressableAssetLoader; }
        public async UniTask Init(CancellationToken cancellationToken)
        {
            cancellationToken.ThrowIfCancellationRequested();
            var handle = AddressablesApi.InitializeAsync(false);
            try
            {
                await UniTask.WaitUntil(() => handle.IsDone, cancellationToken: cancellationToken);
                cancellationToken.ThrowIfCancellationRequested();
                if (handle.Status != AsyncOperationStatus.Succeeded)
                    throw handle.OperationException ?? new System.InvalidOperationException("Addressables initialization failed.");
            }
            finally { if (handle.IsValid()) AddressablesApi.Release(handle); }
        }
        public async UniTask<T> GetAsset<T>(string label, string fileName, CancellationToken cancellationToken) where T : Object
        {
            var result = await locations.GetLocations(label, cancellationToken);
            return await loader.LoadAsset<T>(result.First(x => x.PrimaryKey == fileName), cancellationToken);
        }
        public UniTask<T> GetAsset<T>(AssetReference reference, CancellationToken cancellationToken) where T : Object
            => loader.LoadAsset<T>(reference, cancellationToken);
        public async UniTask<IEnumerable<T>> GetAssets<T>(string label, CancellationToken cancellationToken) where T : Object
            => await loader.LoadAssets<T>(await locations.GetLocations(label, cancellationToken), cancellationToken);
    }
}
