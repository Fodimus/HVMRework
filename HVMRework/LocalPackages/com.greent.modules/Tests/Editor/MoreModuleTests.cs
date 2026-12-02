using System;
using System.Collections;
using System.Linq;
using System.Net;
using System.Net.Sockets;
using Cysharp.Threading.Tasks;
using GreenT.Modules.Addressables;
using GreenT.Modules.Analytics;
using GreenT.Modules.Configs;
using GreenT.Modules.Dates;
using GreenT.Modules.Localization;
using GreenT.Modules.Net;
using GreenT.Modules.Steam;
using NUnit.Framework;
using UnityEngine;
using UnityEngine.TestTools;

namespace GreenT.Modules.Tests
{
    public sealed class NetTests
    {
        [TestCase(200, true)]
        [TestCase(204, true)]
        [TestCase(404, false)]
        [TestCase(500, false)]
        public void ResponsesReportSuccessByStatus(int status, bool success) =>
            Assert.AreEqual(success, new HttpResponse(status, null).IsSuccess);

        [UnityTest]
        public IEnumerator NoListenerIsATransportFailure() => UniTask.ToCoroutine(async () =>
        {
            var probe = new TcpListener(IPAddress.Loopback, 0);
            probe.Start();
            int port = ((IPEndPoint)probe.LocalEndpoint).Port;
            probe.Stop();
            Exception failure = null;
            try { await HttpRequestExecutor.Send("GET", $"http://127.0.0.1:{port}/", null, timeoutSeconds: 5); }
            catch (Exception e) { failure = e; }
            Assert.IsInstanceOf<GreenT.Modules.Net.UnityWebRequestException>(failure);
        });
    }

    public sealed class ConfigToolsTests
    {
        const string Envelope = "{\"Localization\": {\"files\": [{\"name\": \"ru\", \"content\": \"{\\\"hud.back\\\": \\\"Назад\\\"}\"}]}}";

        [Test]
        public void ParsesFoldersAndFiles()
        {
            var root = ConfigParser.GetConfigFolder(Envelope);
            var folder = root.FindFolder("Localization");
            Assert.IsNotNull(folder);
            Assert.AreEqual("ru", folder.Files.Single().name);
            Assert.AreEqual("ru", root.FindFileByName("ru").name);
        }

        [Test]
        public void RejectsDuplicateFileNames() =>
            Assert.Throws<FormatException>(() => ConfigParser.GetConfigFolder("{\"A\": {\"files\": [{\"name\": \"x\"}, {\"name\": \"x\"}]}}"));

        [Test]
        public void LocalizationReadsItsConfigToolsFolder()
        {
            var dictionaries = LocalizationStructureInitializer.Parse(ConfigParser.GetConfigFolder(Envelope));
            Assert.AreEqual("Назад", dictionaries["ru"]["hud.back"]);
        }
    }

    public sealed class AddressablesTests
    {
        [Test]
        public void EmptyAddressesLoadNothingAndForeignAssetsAreIgnoredOnRelease()
        {
            using var loader = new AddressableKeyLoader();
            Assert.IsNull(loader.Load<Texture2D>(""));
            var foreign = new Texture2D(1, 1);
            try { Assert.DoesNotThrow(() => loader.Release(foreign)); }
            finally { UnityEngine.Object.DestroyImmediate(foreign); }
            Assert.AreEqual(0, loader.LoadedCount);
        }
    }

    public sealed class AnalyticsTests
    {
        sealed class BattleEvent : AnalyticsEvent
        {
            public BattleEvent() : base("battle_finished", "game", "params") { }
        }

        [Test]
        public void EventsCarryTheirNameAndCoreValues()
        {
            var e = new BattleEvent();
            Assert.AreEqual("battle_finished", e.EventName);
            Assert.AreEqual("game", e.Values["battle_finished"]);
        }
    }

    public sealed class DatesTests
    {
        static DatePhrase Phrase(int step, int date, int speaker, string text) =>
            new DatePhrase(step, date, false, new int[0, 0], speaker, new[] { speaker }, text, "", null);

        [Test]
        public void DatesKeepPhraseOrderAndAreFoundByIdAndCharacter()
        {
            var provider = new DateProvider();
            provider.AddRange(new[]
            {
                new Date(1, new[] { Phrase(0, 1, 7, "Привет"), Phrase(1, 1, 3, "Здравствуй") }),
                new Date(2, new[] { Phrase(0, 2, 3, "Снова ты") }),
            });
            CollectionAssert.AreEqual(new[] { "Привет", "Здравствуй" }, provider.Get(1).Steps.Select(p => p.Text).ToArray());
            CollectionAssert.AreEqual(new[] { 1, 2 }, provider.GetByCharacter(3).Select(d => d.ID).ToArray());
            Assert.IsNull(provider.Get(9));
        }
    }

    public sealed class SteamTests
    {
        [Test]
        public void TheDummyBridgeSignsInTheLocalUser()
        {
            var user = new User();
            User signedIn = null;
            LogAssert.Expect(UnityEngine.LogType.Log, "Fake steam auth");
            new DummySteamBridge(user).InitAuth(u => signedIn = u);
            Assert.AreSame(user, signedIn);
        }
    }
}
