using System;
using System.Threading;
using Cysharp.Threading.Tasks;
using GreenT.Modules.Addressables;

namespace GreenT.Modules.Dates.Infrastructure.AssetLoading
{
    /// <summary>
    /// Base Addressables asset loader for Dates module (UniTask-based).
    /// </summary>
    public abstract class DateAssetLoader<TKey, TValue> where TValue : UnityEngine.Object
    {
        protected readonly AddressablesService addressablesService;

        protected DateAssetLoader(AddressablesService addressablesService)
        {
            this.addressablesService = addressablesService;
        }

        public async UniTask<TValue> Load(TKey key, CancellationToken cancellationToken = default)
        {
            var label = GetLabel(key);
            var assets = await addressablesService.GetAssets<TValue>(label, cancellationToken);
            using var enumerator = assets.GetEnumerator();
            if (enumerator.MoveNext())
                return enumerator.Current;

            throw new InvalidOperationException($"No asset found for label: {label}");
        }

        protected abstract string GetLabel(TKey key);
    }
}
