using System.Threading;
using Cysharp.Threading.Tasks;
using UnityEngine;

namespace BattleArena.Ports
{
    // Art, audio and other content by address ("BattleArena/Portraits/HeroRaven"). A missing address returns null.
    // Each asset stays loaded until Release; Load blocks for code that cannot await yet.
    public interface IAssetProvider
    {
        T Load<T>(string address) where T : Object;
        UniTask<T> LoadAsync<T>(string address, CancellationToken cancellationToken) where T : Object;
        void Release(Object asset);
    }
}
