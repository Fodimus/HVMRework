using System;
using System.Threading;
using Cysharp.Threading.Tasks;
using System.Collections.Generic;

namespace GreenT.Modules.Net
{
    public interface ICustomizablePostRequest<TResponse, TValue>
    {
        UniTask<TResponse> Post(TValue fields, CancellationToken cancellationToken, params object[] objects);
    }
    public interface ICustomizablePostRequest<TResponse> : ICustomizablePostRequest<TResponse, IDictionary<string, string>>
    { }
}
