using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Threading;
using Cysharp.Threading.Tasks;
using Newtonsoft.Json;
using UnityEngine;
using UnityEngine.Networking;
namespace GreenT.Modules.Net
{
    public static class HttpRequestExecutor
    {
        static readonly Dictionary<string,string> jsonQueryCache = new();
        public static UniTask<string> GetRequest(Uri uri, bool cached=false, IEnumerable<KeyValuePair<string,string>> headers=null, CancellationToken cancellationToken=default)
            => GetRequest(uri.AbsoluteUri,cached,headers,cancellationToken);
        public static async UniTask<string> GetRequest(string url, bool cached=false, IEnumerable<KeyValuePair<string,string>> headers=null, CancellationToken cancellationToken=default)
        {
            await UniTask.SwitchToMainThread(cancellationToken);
            cancellationToken.ThrowIfCancellationRequested();
            var requestHeaders=headers?.ToArray() ?? Array.Empty<KeyValuePair<string,string>>();
            string key=JsonConvert.SerializeObject(new {url,headers=requestHeaders.OrderBy(x=>x.Key,StringComparer.Ordinal).ToArray()});
            if (cached && jsonQueryCache.TryGetValue(key,out var value)) return value;
            string result=await Send(()=> {
                var request=UnityWebRequest.Get(url);
                try { foreach(var header in requestHeaders) request.SetRequestHeader(header.Key,header.Value); return request; }
                catch { request.Dispose();throw; }
            },r=>r.downloadHandler.text,cancellationToken);
            if(cached) jsonQueryCache[key]=result;
            return result;
        }
        public static async UniTask<T> GetRequest<T>(string url,bool cached=false,IEnumerable<KeyValuePair<string,string>> headers=null,CancellationToken cancellationToken=default)
            => JsonConvert.DeserializeObject<T>(await GetRequest(url,cached,headers,cancellationToken));
        public static async UniTask<IEnumerable<T>> GetCollectionFromRequest<T>(string url,bool cached=false,IEnumerable<KeyValuePair<string,string>> headers=null,CancellationToken cancellationToken=default)
            => JsonHelper.AsArray<T>(await GetRequest(url,cached,headers,cancellationToken));
        public static UniTask<string> PostJSONRequest(string url,string json,CancellationToken cancellationToken)
            => Send(()=> {
                var request=new UnityWebRequest(url,UnityWebRequest.kHttpVerbPOST);
                try
                {
                    request.uploadHandler=new UploadHandlerRaw(Encoding.UTF8.GetBytes(json));
                    request.downloadHandler=new DownloadHandlerBuffer();
                    request.SetRequestHeader("Content-Type","application/json");
                    return request;
                }
                catch { request.Dispose();throw; }
            },r=>r.downloadHandler.text,cancellationToken);
        public static UniTask<string> PostRequest(string url,IDictionary<string,string> fields,CancellationToken cancellationToken)
            => Send(()=> {
                var form=new WWWForm();
                foreach(var field in fields) form.AddField(field.Key,field.Value);
                return UnityWebRequest.Post(url,form);
            },r=>r.downloadHandler.text,cancellationToken);
        public static async UniTask<T> PostRequest<T>(string url,IDictionary<string,string> fields,CancellationToken cancellationToken)
            => JsonConvert.DeserializeObject<T>(await PostRequest(url,fields,cancellationToken));
        public static UniTask<Sprite> GetSprite(string url,CancellationToken cancellationToken)
            => Send(()=>UnityWebRequestTexture.GetTexture(url),r=> {
                var texture=DownloadHandlerTexture.GetContent(r);
                var sprite=Sprite.Create(texture,new Rect(0,0,texture.width,texture.height),new Vector2(.5f,.5f));
                sprite.name=Path.GetFileName(url);
                return sprite;
            },cancellationToken);
        // Sends any method with an optional JSON body. The server's refusals come back as a response with their
        // status and body; only transport failures (no connection, timeout) throw UnityWebRequestException.
        public static async UniTask<HttpResponse> Send(string method,string url,string json,IEnumerable<KeyValuePair<string,string>> headers=null,
            int timeoutSeconds=40,CancellationToken cancellationToken=default)
        {
            await UniTask.SwitchToMainThread(cancellationToken);
            cancellationToken.ThrowIfCancellationRequested();
            using var request=new UnityWebRequest(url,method) { downloadHandler=new DownloadHandlerBuffer(), timeout=timeoutSeconds };
            if(json!=null)
            {
                request.uploadHandler=new UploadHandlerRaw(Encoding.UTF8.GetBytes(json));
                request.SetRequestHeader("Content-Type","application/json");
            }
            if(headers!=null) foreach(var header in headers) request.SetRequestHeader(header.Key,header.Value);
            var operation=request.SendWebRequest();
            try { while(!operation.isDone) await UniTask.Yield(cancellationToken); }
            catch(OperationCanceledException)
            {
                if(!request.isDone) request.Abort();
                throw;
            }
            if(request.result==UnityWebRequest.Result.ConnectionError) throw new UnityWebRequestException(request);
            return new HttpResponse(request.responseCode,request.downloadHandler.text);
        }
        static async UniTask<T> Send<T>(Func<UnityWebRequest> create,Func<UnityWebRequest,T> read,CancellationToken cancellationToken)
        {
            await UniTask.SwitchToMainThread(cancellationToken);
            cancellationToken.ThrowIfCancellationRequested();
            using var request=create();
            request.timeout=40;
            try
            {
                await request.SendWebRequest().ToUniTask(cancellationToken:cancellationToken);
                cancellationToken.ThrowIfCancellationRequested();
                if(request.result!=UnityWebRequest.Result.Success) throw new UnityWebRequestException(request);
                return read(request);
            }
            catch(OperationCanceledException)
            {
                if(!request.isDone) request.Abort();
                throw;
            }
        }
    }
}
