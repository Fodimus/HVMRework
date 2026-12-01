using System;
using System.Collections.Generic;

namespace GreenT.Modules.Localization
{
    public sealed class LocalizationService : ILocalizationService
    {
        readonly LocalizationProvider provider;
        public LocalizationService(LocalizationProvider provider) => this.provider = provider;
        public string Language => provider.CurrentLanguage;
        public IReadOnlyList<string> Languages => provider.IsLoaded ? provider.Languages : Array.Empty<string>();
        public bool IsLoaded => provider.IsLoaded;
        public string Text(string key) => provider.TryGetValue(key);
        public bool TryGetText(string key, out string text) => provider.TryGetText(key, out text);
        public void SetLanguage(string language) => provider.SetLanguage(language);
        public event Action<string> LanguageChanged
        { add => provider.LanguageChanged += value; remove => provider.LanguageChanged -= value; }
    }
}
