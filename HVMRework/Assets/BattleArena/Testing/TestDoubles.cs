using System;
using System.Collections.Generic;
using BattleArena.Ports;

namespace BattleArena.Testing
{
    // A clock that moves only when the test moves it.
    public sealed class FakeClock : IClock
    {
        public FakeClock(DateTime utcNow) => UtcNow = utcNow;

        public DateTime UtcNow { get; set; }

        public void Advance(TimeSpan delta) => UtcNow += delta;
    }

    public sealed class FixedProfileLocation : IProfileLocation
    {
        public FixedProfileLocation(string directory) => Directory = directory;

        public string Directory { get; }
    }

    // Records tracked events for assertions.
    public sealed class RecordingAnalytics : IAnalytics
    {
        public List<(string Name, IReadOnlyDictionary<string, object> Properties)> Events { get; } =
            new List<(string, IReadOnlyDictionary<string, object>)>();

        public void Track(string eventName, IReadOnlyDictionary<string, object> properties = null) =>
            Events.Add((eventName, properties));
    }

    public sealed class FakePlatformServices : IPlatformServices
    {
        public bool IsAvailable { get; set; }

        public List<string> Achievements { get; } = new List<string>();

        public void UnlockAchievement(string id)
        {
            if (string.IsNullOrEmpty(id)) throw new ArgumentException("An achievement ID is required.", nameof(id));
            Achievements.Add(id);
        }
    }

    public sealed class DictionaryLocalization : ILocalization
    {
        private readonly Dictionary<string, string> texts;

        public DictionaryLocalization(string language, Dictionary<string, string> texts)
        {
            Language = language;
            this.texts = texts ?? new Dictionary<string, string>();
        }

        public string Language { get; }

        public bool TryGet(string key, out string text) => texts.TryGetValue(key ?? "", out text);

        public event Action<string> LanguageChanged { add { } remove { } }
    }
}
