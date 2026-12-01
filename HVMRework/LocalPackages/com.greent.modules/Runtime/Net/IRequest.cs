using System;
using System.Threading;
using Cysharp.Threading.Tasks;

namespace GreenT.Modules.Net
{
    public interface IRequest<T> where T : Response
    {
        UniTask<T> Request(CancellationToken cancellationToken, params string[] args);
    }
}
