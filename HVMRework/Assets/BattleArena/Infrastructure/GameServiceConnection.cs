using System;
using System.Collections.Generic;
using System.IO;
using System.Net.Http;
using System.Threading.Tasks;
using BattleArena.Online;
using BattleArena.Ports;
using GreenT.Modules.Net;

namespace BattleArena.Infrastructure
{
    // The game service on the loopback interface, over GreenT Net. Payloads and answers are Unity-serialized JSON,
    // the format the service and the saved guest data already use.
    public sealed class GreenTGameServiceConnection : IGameServiceConnection
    {
        [Serializable] sealed class Failure { public string code, message; }

        public const int DefaultPort = 5184;
        const int TimeoutSeconds = 6;
        readonly string root;

        public GreenTGameServiceConnection(int loopbackPort)
        {
            if (loopbackPort < 1 || loopbackPort > 65535) throw new ArgumentOutOfRangeException(nameof(loopbackPort));
            root = $"http://127.0.0.1:{loopbackPort}/api/";
        }

        public async Task<T> Send<T>(string method, string path, object payload, string bearerToken) where T : class
        {
            var headers = string.IsNullOrEmpty(bearerToken)
                ? null
                : new[] { new KeyValuePair<string, string>("Authorization", "Bearer " + bearerToken) };
            HttpResponse response = null;
            Exception failure = null;
            try
            {
                response = await HttpRequestExecutor.Send(method, root + path, payload != null ? UnityJson.ToJson(payload) : null,
                    headers, TimeoutSeconds);
            }
            catch (UnityWebRequestException transport)
            {
                failure = IsTimeout(transport) ? new TaskCanceledException(transport.Error, transport)
                    : (Exception)new HttpRequestException(transport.Error, transport);
            }
            // GreenT Net completes in UniTask's Update step, before the frame's coroutines. Resuming through Unity's
            // synchronization context runs the caller after them, where the previous HttpClient transport resumed it,
            // so screens built from an answer appear in the same frame order as before.
            await Task.Yield();
            if (failure != null) throw failure;
            if (!response.IsSuccess)
            {
                Failure error = null;
                try { error = UnityJson.FromJson<Failure>(response.Text); }
                catch (ArgumentException) { }
                throw new GuildServiceFailure(error?.code, error?.message ?? $"Ошибка сервиса ({response.StatusCode}).");
            }
            return UnityJson.FromJson<T>(response.Text) ?? throw new InvalidDataException("Пустой ответ сервиса гильдий.");
        }

        static bool IsTimeout(UnityWebRequestException failure) =>
            failure.Error != null && failure.Error.IndexOf("timeout", StringComparison.OrdinalIgnoreCase) >= 0;
    }
}
