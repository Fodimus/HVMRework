using System;

namespace BattleArena.Ports
{
    // Interface text by key in the current language.
    public interface ILocalization
    {
        string Language { get; }
        bool TryGet(string key, out string text);
        event Action<string> LanguageChanged;
    }
}
