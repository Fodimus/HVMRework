using System;
using System.Collections.Generic;
using System.Threading;
using Cysharp.Threading.Tasks;
using Newtonsoft.Json;
namespace GreenT.Modules.Net
{
    public class PostJsonRequest<TResponse> : PostJsonRequest<TResponse,IDictionary<string,string>>,IPostRequest<TResponse>
    { public PostJsonRequest(string requestUrl):base(requestUrl) {} }
    public class PostObjectJsonRequest<TResponse> : PostJsonRequest<TResponse,IDictionary<string,object>>,IObjectPostRequest<TResponse>
    { public PostObjectJsonRequest(string requestUrl):base(requestUrl) {} }
    public class PostJsonRequest<TResponse,TValue> : IPostRequest<TResponse,TValue>,ICustomizablePostRequest<TResponse,TValue>
    {
        readonly string requestUrl;
        public PostJsonRequest(string requestUrl) => this.requestUrl=requestUrl;
        public virtual UniTask<TResponse> Post(TValue fields,CancellationToken cancellationToken)
            => RequestByUrl(requestUrl,fields,cancellationToken);
        public UniTask<TResponse> Post(TValue fields,CancellationToken cancellationToken,params object[] objects)
            => RequestByUrl(objects?.Length>0 ? string.Format(requestUrl,objects) : requestUrl,fields,cancellationToken);
        async UniTask<TResponse> RequestByUrl(string url,TValue fields,CancellationToken cancellationToken)
        {
            var response=await HttpRequestExecutor.PostJSONRequest(url,JsonConvert.SerializeObject(fields),cancellationToken);
            return JsonConvert.DeserializeObject<TResponse>(response);
        }
    }
}
