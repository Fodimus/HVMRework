using System;
using System.Collections.Generic;

namespace GreenT.Modules.Localization
{
    // Text by key in the selected language. Bind this interface, not LocalizationService, so hosts and tests can swap it.
    public interface ILocalizationService
    {
        string Language { get; }
        IReadOnlyList<string> Languages { get; }
        bool IsLoaded { get; }
        string Text(string key);
        bool TryGetText(string key, out string text);
        void SetLanguage(string language);
        event Action<string> LanguageChanged;
    }
}
