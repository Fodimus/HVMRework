using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Net;
using System.Net.Http;
using System.Net.Sockets;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using BattleArena.Infrastructure;
using BattleArena.Online;
using BattleArena.Ports;
using BattleArena.Testing;
using NUnit.Framework;
using UnityEngine.TestTools;

namespace BattleArena.Tests.Infrastructure
{
    // One contract for every IGameServiceConnection: the GreenT Net connection used by the game and the scripted
    // double used by tests answer, refuse and fail the same way.
    public abstract class GameServiceContract
    {
        [Serializable] public sealed class Hero { public string name; public int level; }
        [Serializable] public sealed class Rename { public string name; }

        protected abstract IGameServiceConnection Connection { get; }
        protected abstract IGameServiceConnection Unreachable { get; }
        protected abstract void Answer(string method, string path, Hero hero);
        protected abstract void Refuse(string method, string path, string code, string message);
        protected abstract (string Method, string Path, string Bearer) LastRequest { get; }

        static IEnumerator Await<T>(Task<T> task, Action<Task<T>> check)
        {
            var deadline = DateTimeOffset.Now.AddSeconds(15);
            while (!task.IsCompleted && DateTimeOffset.Now < deadline) yield return null;
            Assert.IsTrue(task.IsCompleted, "The service call did not finish.");
            check(task);
        }

        [UnityTest]
        public IEnumerator AnswersAreTyped()
        {
            Answer("PUT", "heroes/7", new Hero { name = "Ада", level = 7 });
            yield return Await(Connection.Send<Hero>("PUT", "heroes/7", new Rename { name = "Ада" }, "token-1"), task =>
            {
                Assert.AreEqual("Ада", task.Result.name);
                Assert.AreEqual(7, task.Result.level);
                Assert.AreEqual(("PUT", "heroes/7", "token-1"), LastRequest);
            });
        }

        [UnityTest]
        public IEnumerator RefusalCarriesTheServiceCodeAndMessage()
        {
            Refuse("POST", "guilds/1/join", "guild_full", "Гильдия заполнена.");
            yield return Await(Connection.Send<Hero>("POST", "guilds/1/join", null, null), task =>
            {
                var failure = task.Exception?.InnerException as GuildServiceFailure;
                Assert.IsNotNull(failure, "Expected GuildServiceFailure, got " + task.Exception);
                Assert.AreEqual("guild_full", failure.Code);
                Assert.AreEqual("Гильдия заполнена.", failure.Message);
            });
        }

        [UnityTest]
        public IEnumerator NoConnectionIsHttpRequestException()
        {
            yield return Await(Unreachable.Send<Hero>("GET", "me", null, null), task =>
                Assert.IsInstanceOf<HttpRequestException>(task.Exception?.InnerException, "Got " + task.Exception));
        }
    }

    public sealed class GreenTGameServiceContractTests : GameServiceContract
    {
        // A minimal HTTP/1.1 service on a free loopback port: one scripted answer per method and path.
        sealed class StubService : IDisposable
        {
            readonly TcpListener listener = new TcpListener(IPAddress.Loopback, 0);
            readonly Dictionary<string, (int Status, string Body)> routes = new Dictionary<string, (int, string)>();
            readonly Thread thread;
            volatile bool running = true;

            public StubService()
            {
                listener.Start();
                Port = ((IPEndPoint)listener.LocalEndpoint).Port;
                thread = new Thread(Serve) { IsBackground = true };
                thread.Start();
            }

            public int Port { get; }
            public (string Method, string Path, string Bearer) Last { get; private set; }

            public void Route(string method, string path, int status, string body)
            {
                lock (routes) routes[method + " /api/" + path] = (status, body);
            }

            void Serve()
            {
                while (running)
                {
                    TcpClient client;
                    try { client = listener.AcceptTcpClient(); }
                    catch (SocketException) { return; }
                    catch (ObjectDisposedException) { return; }
                    using (client)
                    using (var stream = client.GetStream())
                        Handle(stream);
                }
            }

            static bool EndsWithBlankLine(List<byte> head) =>
                head.Count >= 4 && head[head.Count - 4] == '\r' && head[head.Count - 3] == '\n' &&
                head[head.Count - 2] == '\r' && head[head.Count - 1] == '\n';

            void Handle(NetworkStream stream)
            {
                // Headers up to the blank line, then exactly Content-Length bytes of body.
                var head = new List<byte>();
                while (!EndsWithBlankLine(head))
                {
                    int next = stream.ReadByte();
                    if (next < 0) return;
                    head.Add((byte)next);
                }
                var lines = Encoding.ASCII.GetString(head.ToArray()).Split(new[] { "\r\n" }, StringSplitOptions.None);
                var request = lines[0].Split(' ');
                if (request.Length < 2) return;
                string bearer = null;
                int length = 0;
                foreach (var line in lines)
                {
                    if (line.StartsWith("Authorization: Bearer ", StringComparison.OrdinalIgnoreCase)) bearer = line.Substring(22);
                    if (line.StartsWith("Content-Length:", StringComparison.OrdinalIgnoreCase)) length = int.Parse(line.Substring(15).Trim());
                }
                for (int read = 0; read < length;)
                {
                    int count = stream.Read(new byte[length - read], 0, length - read);
                    if (count <= 0) return;
                    read += count;
                }
                Last = (request[0], request[1].Substring("/api/".Length), bearer);
                (int Status, string Body) answer;
                lock (routes)
                    if (!routes.TryGetValue(request[0] + " " + request[1], out answer)) answer = (404, "");
                var body = Encoding.UTF8.GetBytes(answer.Body);
                var status = Encoding.ASCII.GetBytes($"HTTP/1.1 {answer.Status} X\r\nContent-Type: application/json\r\n" +
                                                   $"Content-Length: {body.Length}\r\nConnection: close\r\n\r\n");
                stream.Write(status, 0, status.Length);
                stream.Write(body, 0, body.Length);
            }

            public void Dispose()
            {
                running = false;
                listener.Stop();
                thread.Join(1000);
            }
        }

        StubService service;

        [SetUp]
        public void StartService() => service = new StubService();

        [TearDown]
        public void StopService() => service.Dispose();

        protected override IGameServiceConnection Connection => new GreenTGameServiceConnection(service.Port);

        protected override IGameServiceConnection Unreachable
        {
            get
            {
                var probe = new TcpListener(IPAddress.Loopback, 0);
                probe.Start();
                int port = ((IPEndPoint)probe.LocalEndpoint).Port;
                probe.Stop();
                return new GreenTGameServiceConnection(port);
            }
        }

        protected override void Answer(string method, string path, Hero hero) => service.Route(method, path, 200, UnityJson.ToJson(hero));

        protected override void Refuse(string method, string path, string code, string message) =>
            service.Route(method, path, 409, "{\"code\":\"" + code + "\",\"message\":\"" + message + "\"}");

        protected override (string Method, string Path, string Bearer) LastRequest => service.Last;
    }

    public sealed class ScriptedGameServiceContractTests : GameServiceContract
    {
        readonly ScriptedGameService service = new ScriptedGameService();

        protected override IGameServiceConnection Connection => service;
        protected override IGameServiceConnection Unreachable => new ScriptedGameService();
        protected override void Answer(string method, string path, Hero hero) => service.Answer(method, path, hero);
        protected override void Refuse(string method, string path, string code, string message) => service.Refuse(method, path, code, message);

        protected override (string Method, string Path, string Bearer) LastRequest
        {
            get
            {
                var last = service.Requests[service.Requests.Count - 1];
                return (last.Method, last.Path, last.Bearer);
            }
        }
    }
}
