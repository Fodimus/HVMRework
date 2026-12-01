using System;
using System.Collections.Generic;
using GreenT.Modules.Configs;


namespace GreenT.Modules.Localization
{
    // The host owns persistence. This service owns one validated dictionary set.
    public sealed class LocalizationProvider : IDisposable
    {
        public event Action<string> LanguageChanged;
        Dictionary<string, LocalizationDictionary> languages;
        LocalizationDictionary current;
        bool disposed;
        public string CurrentLanguage { get; private set; }
        public IEnumerable<string> LocalizationKeys => Current.Keys;
        public IReadOnlyList<string> Languages { get { _ = Current; return availableLanguages; } }
        IReadOnlyList<string> availableLanguages;

        public LocalizationProvider(string initialLanguage)
        {
            if (string.IsNullOrWhiteSpace(initialLanguage)) throw new ArgumentException("An explicit language is required.", nameof(initialLanguage));
            CurrentLanguage = initialLanguage;
        }

        LocalizationDictionary Current
        {
            get
            {
                if (disposed) throw new ObjectDisposedException(nameof(LocalizationProvider));
                return current ?? throw new InvalidOperationException("Localization configuration has not been loaded.");
            }
        }

        public void LoadFromConfig(Dictionary<string, LocalizationDictionary> configData)
        {
            if (disposed) throw new ObjectDisposedException(nameof(LocalizationProvider));
            if (configData == null || configData.Count == 0) throw new ArgumentException("Language dictionaries are required.");
            var replacement = new Dictionary<string, LocalizationDictionary>(StringComparer.Ordinal);
            foreach (var language in configData)
            {
                if (string.IsNullOrWhiteSpace(language.Key) || language.Value == null || language.Value.Count == 0)
                    throw new ArgumentException("Every language requires a name and nonempty dictionary.");
                var copy = new LocalizationDictionary();
                foreach (var entry in language.Value)
                {
                    if (string.IsNullOrWhiteSpace(entry.Key) || entry.Value == null)
                        throw new ArgumentException("Localization requires nonempty keys and non-null text.");
                    copy.Add(entry.Key, entry.Value);
                }
                replacement.Add(language.Key, copy);
            }
            if (!replacement.TryGetValue(CurrentLanguage, out var selected))
                throw new ArgumentException("Missing selected language: " + CurrentLanguage);
            languages = replacement;
            availableLanguages = new List<string>(replacement.Keys).AsReadOnly();
            current = selected;
            NotifyLanguageChanged();
        }

        public void SetLanguage(string language)
        {
            _ = Current;
            if (language == null || !languages.TryGetValue(language, out var selected))
                throw new ArgumentException("Unsupported language: " + language);
            if (CurrentLanguage == language) return;
            CurrentLanguage = language;
            current = selected;
            NotifyLanguageChanged();
        }

        void NotifyLanguageChanged()
        {
            if (LanguageChanged == null) return;
            foreach (Action<string> handler in LanguageChanged.GetInvocationList())
            {
                try { handler(CurrentLanguage); }
                catch (Exception error) { UnityEngine.Debug.LogException(error); }
            }
        }

        public string TryGetValue(string key)
            => !string.IsNullOrEmpty(key) && Current.TryGetValue(key, out var value) ? value : string.Empty;

        // True once LoadFromConfig succeeded and until Dispose.
        public bool IsLoaded => !disposed && current != null;

        // Unlike TryGetValue, reports a missing key or an unloaded configuration instead of returning an empty string.
        public bool TryGetText(string key, out string text)
        {
            text = null;
            return IsLoaded && !string.IsNullOrEmpty(key) && current.TryGetValue(key, out text);
        }

        public void Dispose()
        {
            if (disposed) return;
            disposed = true;
            LanguageChanged = null;
            current = null;
            languages = null;
            availableLanguages = null;
        }
    }

    [Serializable]
    public class LocalizationDictionary : SerializableDictionary<string, string> { }
}
