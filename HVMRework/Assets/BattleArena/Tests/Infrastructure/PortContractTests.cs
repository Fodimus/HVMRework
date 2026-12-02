using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Infrastructure;
using BattleArena.Ports;
using BattleArena.Progression;
using BattleArena.Tables;
using BattleArena.Testing;
using GreenT.Modules.Currency;
using GreenT.Modules.Localization;
using GreenT.Modules.Steam;
using NUnit.Framework;
using UnityEngine;
using UnityEngine.TestTools;

namespace BattleArena.Tests.Infrastructure
{
    // One contract per port: the production implementation and the test double behave the same way.
    // (The storage and the game service have their own contract files.)

    public abstract class WalletContract
    {
        protected abstract IWallet Create();

        [Test]
        public void PublishedBalancesReadBack()
        {
            var wallet = Create();
            wallet.Publish(Currencies.Gold, 5_000_000_000L);
            wallet.Publish(Currencies.Energy, 42);
            Assert.AreEqual(5_000_000_000L, wallet.Balance(Currencies.Gold));
            Assert.AreEqual(42, wallet.Balance(Currencies.Energy));
            Assert.AreEqual(0, wallet.Balance(Currencies.Gems));
        }

        [Test]
        public void NegativeBalancesAreZero()
        {
            var wallet = Create();
            wallet.Publish(Currencies.Gems, -3);
            Assert.AreEqual(0, wallet.Balance(Currencies.Gems));
        }
    }

    public sealed class GreenTWalletContractTests : WalletContract
    {
        protected override IWallet Create() => new GreenTWallet(new SimpleCurrencyService());
    }

    public sealed class InMemoryWalletContractTests : WalletContract
    {
        protected override IWallet Create() => new InMemoryWallet();
    }

    public abstract class DialogueContract
    {
        protected static readonly CampaignBattleDialogue[] Scenes =
        {
            new CampaignBattleDialogue { TaskId = 2, StageId = 7, Wave = 2, Lines = new[]
            {
                new CampaignDialogueLine { AllySpeaks = true, SpeakerId = 1, OtherId = 50, Text = "Вперёд!" },
                new CampaignDialogueLine { AllySpeaks = false, SpeakerId = 50, OtherId = 1, Text = "Не пройдёте." },
            } },
            new CampaignBattleDialogue { TaskId = 1, StageId = 3, Wave = 1, Lines = new[]
            {
                new CampaignDialogueLine { AllySpeaks = false, SpeakerId = 40, OtherId = 2, Text = "Стой!" },
            } },
        };

        protected abstract IDialogueService Create();

        static string Describe(CampaignBattleDialogue d) => d == null ? "none"
            : $"{d.TaskId}/{d.StageId}/{d.Wave}: " + string.Join(" | ", d.Lines.Select(l => $"{l.AllySpeaks},{l.SpeakerId},{l.OtherId},{l.Text}"));

        [Test]
        public void NextDialogueFollowsTaskOrderAndClearedStages()
        {
            var dialogues = Create();
            Assert.AreEqual(Describe(Scenes[1]), Describe(dialogues.NextBattleDialogue(new int[0])));
            Assert.AreEqual(Describe(Scenes[0]), Describe(dialogues.NextBattleDialogue(new[] { 3 })));
            Assert.AreEqual("none", Describe(dialogues.NextBattleDialogue(new[] { 3, 7 })));
        }
    }

    public sealed class DatesDialogueContractTests : DialogueContract
    {
        protected override IDialogueService Create() => new DatesDialogueService(new DictionaryGameDataSource()
            .Add("BattleArena/CampaignDialogues", new CampaignDialogueCatalog { Scenes = Scenes.ToArray() }));
    }

    public sealed class FixedDialogueContractTests : DialogueContract
    {
        protected override IDialogueService Create() => new FixedDialogues(Scenes);
    }

    public abstract class LocalizationContract
    {
        protected static readonly Dictionary<string, string> Texts = new Dictionary<string, string> { ["hud.back"] = "Назад" };

        protected abstract ILocalization Create();

        [Test]
        public void KnownKeysHaveTextAndUnknownKeysDoNot()
        {
            var localization = Create();
            Assert.AreEqual("ru", localization.Language);
            Assert.IsTrue(localization.TryGet("hud.back", out var text));
            Assert.AreEqual("Назад", text);
            Assert.IsFalse(localization.TryGet("hud.missing", out _));
        }
    }

    public sealed class GreenTLocalizationContractTests : LocalizationContract
    {
        TextAsset dictionary;

        [TearDown]
        public void Release()
        {
            if (dictionary) UnityEngine.Object.DestroyImmediate(dictionary);
        }

        protected override ILocalization Create()
        {
            dictionary = new TextAsset("{\"hud.back\": \"Назад\"}");
            var provider = new LocalizationProvider("ru");
            var assets = new InMemoryAssetProvider().Add(GreenTLocalization.DictionaryFolder + "ru", dictionary);
            return new GreenTLocalization(new LocalizationService(provider), provider, assets);
        }
    }

    public sealed class DictionaryLocalizationContractTests : LocalizationContract
    {
        protected override ILocalization Create() => new DictionaryLocalization("ru", Texts);
    }

    public abstract class GameDataContract
    {
        protected abstract IGameDataSource Create();

        [Test]
        public void KnownTablesReadAndUnknownTablesAreNull()
        {
            var source = Create();
            Assert.IsNotNull(source.Read<CampaignDialogueCatalog>("BattleArena/CampaignDialogues")?.Scenes);
            Assert.IsNull(source.Read<CampaignDialogueCatalog>("BattleArena/NoSuchTable"));
        }
    }

    public sealed class ConfigToolsGameDataContractTests : GameDataContract
    {
        protected override IGameDataSource Create() => new ConfigToolsGameDataSource(new AssetTableReader(new EditorAssetProvider()));
    }

    public sealed class DictionaryGameDataContractTests : GameDataContract
    {
        protected override IGameDataSource Create() => new DictionaryGameDataSource()
            .Add("BattleArena/CampaignDialogues", new CampaignDialogueCatalog { Scenes = new CampaignBattleDialogue[0] });
    }

    public abstract class JourneyFormatContract
    {
        protected abstract IDocumentFormat<PlayerJourney> Create();

        [Test]
        public void ProfilesRoundTripAndGarbageIsUnreadable()
        {
            var format = Create();
            var profile = new PlayerJourney { teamLevel = 12, coins = 3_000_000_000L, gems = 77, energy = 31 };
            profile.completedStages.AddRange(new[] { 1, 2, 3 });
            var read = format.Deserialize(format.Serialize(profile));
            Assert.AreEqual(12, read.teamLevel);
            Assert.AreEqual(3_000_000_000L, read.coins);
            Assert.AreEqual(77, read.gems);
            Assert.AreEqual(31, read.energy);
            CollectionAssert.AreEqual(new[] { 1, 2, 3 }, read.completedStages);
            Assert.IsNull(format.Deserialize("{ not json"));
        }
    }

    public sealed class UnityJourneyFormatContractTests : JourneyFormatContract
    {
        protected override IDocumentFormat<PlayerJourney> Create() => new JourneyFormat();
    }

    public sealed class JsonNetJourneyFormatContractTests : JourneyFormatContract
    {
        protected override IDocumentFormat<PlayerJourney> Create() => new JsonNetJourneyFormat();
    }

    public abstract class ClockContract
    {
        protected abstract IClock Create(DateTimeOffset around);

        [Test]
        public void NowIsAnInstantWithTheLocalOffset()
        {
            var expected = DateTimeOffset.Now;
            var now = Create(expected).Now;
            Assert.Less(Math.Abs((now - expected).TotalMinutes), 1);
            Assert.AreEqual(now.ToUnixTimeSeconds(), Create(expected).UnixSeconds(), 60);
        }
    }

    public sealed class GreenTClockContractTests : ClockContract
    {
        protected override IClock Create(DateTimeOffset around) => new GreenTClock(new GreenT.Modules.Time.SystemClock());
    }

    public sealed class FakeClockContractTests : ClockContract
    {
        protected override IClock Create(DateTimeOffset around) => new FakeClock(around);
    }

    public abstract class AnalyticsContract
    {
        protected abstract IAnalytics Create();

        [Test]
        public void EventsWithAndWithoutPropertiesAreAccepted()
        {
            var analytics = Create();
            Assert.DoesNotThrow(() => analytics.Track("battle_started"));
            Assert.DoesNotThrow(() => analytics.Track("battle_finished", new Dictionary<string, object> { ["won"] = true }));
        }
    }

    public sealed class SilentGreenTAnalyticsContractTests : AnalyticsContract
    {
        protected override IAnalytics Create() => new GreenTAnalytics(new SilentAnalyticSender());
    }

    public sealed class LoggedGreenTAnalyticsContractTests : AnalyticsContract
    {
        protected override IAnalytics Create() => new GreenTAnalytics(new LogAnalyticSender());
    }

    public sealed class RecordingAnalyticsContractTests : AnalyticsContract
    {
        protected override IAnalytics Create() => new RecordingAnalytics();
    }

    public abstract class PlatformContract
    {
        protected abstract IPlatformServices Create();

        [Test]
        public void AchievementsCanBeReportedWhetherOrNotThePlatformIsAvailable()
        {
            var platform = Create();
            Assert.DoesNotThrow(() => platform.UnlockAchievement(ProgressAchievements.FirstVictory));
            Assert.DoesNotThrow(() => platform.UnlockAchievement(ProgressAchievements.FirstVictory));
        }
    }

    public sealed class SteamPlatformContractTests : PlatformContract
    {
        protected override IPlatformServices Create() => new SteamPlatformServices(new DummySteamBridge(new User()));
    }

    public sealed class FakePlatformContractTests : PlatformContract
    {
        protected override IPlatformServices Create() => new FakePlatformServices();
    }

    public abstract class ProfileLocationContract
    {
        protected abstract IProfileLocation Create(string folder);

        [Test]
        public void TheProfileFolderIsAnAbsolutePath()
        {
            var folder = System.IO.Path.Combine(System.IO.Path.GetTempPath(), "ba-location");
            var location = Create(folder);
            Assert.IsTrue(System.IO.Path.IsPathRooted(location.Directory), location.Directory);
        }
    }

    public sealed class CommandLineProfileLocationContractTests : ProfileLocationContract
    {
        protected override IProfileLocation Create(string folder) =>
            new CommandLineProfileLocation(new string[0], folder, System.IO.Path.GetTempPath(), true);
    }

    public sealed class FixedProfileLocationContractTests : ProfileLocationContract
    {
        protected override IProfileLocation Create(string folder) => new FixedProfileLocation(folder);
    }
}
