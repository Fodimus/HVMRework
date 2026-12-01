using System;
using System.Collections.Generic;
using System.Text;
using GreenT.Modules.Analytics.Infrastructure;
using GreenT.Modules.Time;
using GreenT.Modules.Net;
using Newtonsoft.Json;
using System.Threading;
using Cysharp.Threading.Tasks;
using UnityEngine;

namespace GreenT.Modules.Analytics
{
    public class AmplitudeEventRequest : IDisposable
    {
        readonly string urlBase, deviceId, apiKey, platform, ip, appVersion;
        readonly long sessionId;
        readonly IAnalyticUser user;
        readonly IClock clock;
        readonly Action<AmplitudeEvent> addUserProperties;
        readonly bool sendInEditor, debugMessages;
        readonly Queue<string> eventQueue = new Queue<string>();
        readonly CancellationTokenSource lifetime = new();
        DateTime retryAt;
        int attempts;
        bool sending, disposed;
        const int QueueCapacity = 128;

        public AmplitudeEventRequest(string urlBase, string deviceId, string apiKey, string platform, string ip, string appVersion, long sessionId,
            IAnalyticUser user, IClock clock, Action<AmplitudeEvent> addUserProperties = null,
            bool sendInEditor = false, bool debugMessages = true)
        {
            this.urlBase = urlBase; this.deviceId = deviceId; this.apiKey = apiKey;
            this.platform = platform; this.ip = ip; this.appVersion = appVersion; this.sessionId = sessionId;
            this.user = user; this.clock = clock; this.addUserProperties = addUserProperties;
            this.sendInEditor = sendInEditor; this.debugMessages = debugMessages;
        }

        public void AddSendEvent(AmplitudeEvent analyticsEvent)
        {
            analyticsEvent.AddEventCore("platform", platform);
            analyticsEvent.AddEventCore("device_id", deviceId);
            if (!string.IsNullOrEmpty(user?.UserID)) analyticsEvent.AddEventCore("user_id", user.UserID);
            if (!string.IsNullOrEmpty(ip)) analyticsEvent.AddEventCore("ip", ip);
            analyticsEvent.AddEventCore("app_version", appVersion);
            analyticsEvent.AddEventCore("session_id", sessionId);
            if (!analyticsEvent.Values.ContainsKey("insert_id")) analyticsEvent.AddEventCore("insert_id", Guid.NewGuid().ToString("N"));
            addUserProperties?.Invoke(analyticsEvent);
            Enqueue(analyticsEvent);
        }

        internal void Enqueue(AnalyticsEvent analyticsEvent)
        {
            if (disposed) return;
#if UNITY_EDITOR
            if (!sendInEditor)
            {
                if (debugMessages) Debug.Log("[Analytics] Editor delivery disabled.");
                return;
            }
#endif
            if (eventQueue.Count >= QueueCapacity)
            {
                Debug.LogWarning("[Analytics] Queue is full; event dropped.");
                return;
            }
            // Freeze the payload once; retries keep exactly the same insert_id.
            eventQueue.Enqueue(JsonConvert.SerializeObject(new AmplitudeRequestData(apiKey, Encoding.UTF8.GetBytes(analyticsEvent.ToJSON()))));
        }

        public void TrySendEventQueue()
        {
            if (disposed || sending || eventQueue.Count == 0 || clock.GetTime() < retryAt) return;
            sending = true;
            attempts++;
            SendAsync().Forget(Debug.LogException);
        }
        async UniTask SendAsync()
        {
            try
            {
                await HttpRequestExecutor.PostJSONRequest(urlBase,eventQueue.Peek(),lifetime.Token);
                lifetime.Token.ThrowIfCancellationRequested();
                eventQueue.Dequeue(); attempts=0;
                if(debugMessages) Debug.Log("[Analytics] Event delivered.");
            }
            catch(OperationCanceledException) when(lifetime.IsCancellationRequested) { }
            catch(Exception error)
            {
                if(disposed) return;
                if(attempts>=3) { eventQueue.Dequeue(); attempts=0; }
                retryAt=clock.GetTime().AddSeconds(10);
                Debug.LogWarning("[Analytics] Delivery failed; gameplay is unaffected. "+error.Message);
            }
            finally { sending=false; }
        }

        public void Dispose()
        {
            if(disposed) return;
            disposed = true;
            lifetime.Cancel();
            lifetime.Dispose();
            eventQueue.Clear();
        }
    }
}
