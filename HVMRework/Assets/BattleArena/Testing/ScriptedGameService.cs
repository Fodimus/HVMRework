using System;
using System.Collections.Generic;
using System.Net.Http;
using System.Threading.Tasks;
using BattleArena.Online;
using BattleArena.Ports;

namespace BattleArena.Testing
{
    // A game service that answers from a script: each method and path gets an answer, a refusal or no connection.
    // Requests are recorded for assertions.
    public sealed class ScriptedGameService : IGameServiceConnection
    {
        readonly Dictionary<string, Func<object>> answers = new Dictionary<string, Func<object>>();

        public List<(string Method, string Path, object Payload, string Bearer)> Requests { get; } =
            new List<(string, string, object, string)>();

        public ScriptedGameService Answer<T>(string method, string path, T answer) where T : class
        {
            answers[method + " " + path] = () => answer;
            return this;
        }

        public ScriptedGameService Refuse(string method, string path, string code, string message)
        {
            answers[method + " " + path] = () => throw new GuildServiceFailure(code, message);
            return this;
        }

        public Task<T> Send<T>(string method, string path, object payload, string bearerToken) where T : class
        {
            Requests.Add((method, path, payload, bearerToken));
            try
            {
                if (!answers.TryGetValue(method + " " + path, out var answer))
                    throw new HttpRequestException("No scripted answer for " + method + " " + path);
                return Task.FromResult((T)answer());
            }
            catch (Exception failure) { return Task.FromException<T>(failure); }
        }
    }
}
