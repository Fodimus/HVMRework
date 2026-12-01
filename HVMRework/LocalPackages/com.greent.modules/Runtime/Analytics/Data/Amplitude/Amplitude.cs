using UnityEngine;
using System.Threading;
using Cysharp.Threading.Tasks;
using System;
using GreenT.Modules.Analytics.Infrastructure;
using GreenT.Modules.Time;
#if !UNITY_WEBGL
using System.Linq;
#endif
namespace GreenT.Modules.Analytics
{
    public class Amplitude : IAmplitudeSender<AmplitudeEvent>, IDisposable
    {
        string urlBaseEventRequest;
        public readonly string APIKey;
        public string APIVersionAdd { get; private set; }
        bool recordIP = false;
        bool debugMessages = true;
        bool sendInEditor = false;

        float checkSendEvents = 0.25f;

        public bool WasInitialized { get; private set; }

        public string DeviceId { get; private set; } = "";
        public string AppVersion { get; private set; } = "0";
        public string Platform { get; private set; } = "";
        public long SessionId { get; private set; } = -1;
        public string IP { get; private set; } = "";

        readonly CancellationTokenSource lifetime = new();
        bool disposed;

        AmplitudeEventRequest eventRequest;
        AmplitudeIdentificationRequest identificationRequest;
        Action<AmplitudeEvent> addUserProperties;

        DeviceSystem deviceSystem;
        readonly IAnalyticUser user;
        readonly IClock clock;

        public Amplitude(string apiKey, string urlBaseEventRequest, DeviceSystem deviceSystem, IAnalyticUser user, IClock clock,
            Action<AmplitudeEvent> addUserProperties = null, bool sendInEditor = false, bool debugMessages = true, float checkInterval = 0.25f)
        {
            APIKey = apiKey;
            this.urlBaseEventRequest = urlBaseEventRequest;
            this.deviceSystem = deviceSystem;
            this.user = user;
            this.clock = clock;
            this.addUserProperties = addUserProperties;
            this.sendInEditor = sendInEditor;
            this.debugMessages = debugMessages;
            checkSendEvents = Mathf.Clamp(checkInterval, 0.1f, 5f);
            if (!string.IsNullOrWhiteSpace(APIKey) && Uri.TryCreate(urlBaseEventRequest, UriKind.Absolute, out var endpoint)
                && (endpoint.Scheme == "https" || endpoint.Scheme == "http"))
                Initialize(Application.version);
        }

        public void Initialize(string AppVersion)
        {
            if (WasInitialized)
            {
                Debug.LogWarning("[Analytics] Amplitude already initialized.");
                return;
            }
            InitializeParams(AppVersion);
            CreateRequests();
            WasInitialized = true;
            StartRepeatRequest();
        }

        public void AddEvent(AmplitudeEvent analyticsEvent)
        {
            if (WasInitialized) eventRequest.AddSendEvent(analyticsEvent);
        }

        public void AddProperty(AmplitudePropertiesEvent analyticsEvent)
        {
            if (WasInitialized) identificationRequest.AddToQueueProperty(analyticsEvent);
        }

        void InitializeParams(string AppVersion)
        {
            DeviceId = deviceSystem.GetId();
            this.AppVersion = AppVersion + APIVersionAdd;
            SessionId = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds();
            SetIP();
            Platform = deviceSystem.GetPlatform();
        }

        void CreateRequests()
        {
            eventRequest = new AmplitudeEventRequest(urlBaseEventRequest, DeviceId, APIKey, Platform, IP, AppVersion, SessionId,
                user, clock, addUserProperties, sendInEditor, debugMessages);
            identificationRequest = new AmplitudeIdentificationRequest(eventRequest, DeviceId, user);
        }

        void StartRepeatRequest() => SendLoop(lifetime.Token).Forget(Debug.LogException);
        async UniTask SendLoop(CancellationToken cancellationToken)
        {
            try
            {
                while(true)
                {
                    await UniTask.Delay(TimeSpan.FromSeconds(checkSendEvents),ignoreTimeScale:true,cancellationToken:cancellationToken);
                    try { eventRequest.TrySendEventQueue(); }
                    catch(Exception error) { Debug.LogWarning("[Analytics] send-loop error: "+error.Message); }
                }
            }
            catch(OperationCanceledException) when(cancellationToken.IsCancellationRequested) { }
        }

        void SetIP()
        {
#if !UNITY_WEBGL
            if(recordIP)
                IP = System.Net.Dns.GetHostEntry(System.Net.Dns.GetHostName()).AddressList.First(f => f.AddressFamily == System.Net.Sockets.AddressFamily.InterNetwork).ToString();
#endif
        }

        public void Dispose()
        {
            if(disposed) return;
            disposed=true;
            lifetime.Cancel();
            lifetime.Dispose();
            eventRequest?.Dispose();
        }

    }
}
