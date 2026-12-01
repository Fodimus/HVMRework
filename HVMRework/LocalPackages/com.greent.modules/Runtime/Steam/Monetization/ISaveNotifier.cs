using System;
using System.Threading;
using Cysharp.Threading.Tasks;

namespace GreenT.Modules.Steam.Monetization
{
    public interface ISaveNotifier
    {
        event Action Saved;
        UniTask WaitForNextSaveAsync(CancellationToken cancellationToken = default);
    }
}
