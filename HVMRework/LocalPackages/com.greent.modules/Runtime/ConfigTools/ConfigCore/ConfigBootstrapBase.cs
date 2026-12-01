using System;
using Cysharp.Threading.Tasks;
using UnityEngine;
using Zenject;
namespace GreenT.Modules.Configs
{
    public abstract class ConfigBootstrapBase : MonoBehaviour
    {
        [Inject] ConfigInitService service;
        protected virtual void Start() => StartAsync().Forget(Debug.LogException);
        async UniTask StartAsync()
        {
            await service.InitializeAsync(destroyCancellationToken);
            destroyCancellationToken.ThrowIfCancellationRequested();
            OnReady();
        }
        protected abstract void OnReady();
    }
}
