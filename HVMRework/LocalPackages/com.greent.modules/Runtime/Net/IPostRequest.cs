using System;
using System.Threading;
using Cysharp.Threading.Tasks;
using System.Collections.Generic;

namespace GreenT.Modules.Net
{
    public interface IPostRequest<TResponse, TValue>
    {
        UniTask<TResponse> Post(TValue fields, CancellationToken cancellationToken);
    }
    public interface IPostRequest<TResponse> : IPostRequest<TResponse, IDictionary<string, string>>
    { }
    public interface IObjectPostRequest<TResponse> : IPostRequest<TResponse, IDictionary<string, object>>
    { }
}
