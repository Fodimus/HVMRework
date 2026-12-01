using System;
namespace GreenT.Modules.Localization
{
    public sealed class LocalizationService
    {
        readonly LocalizationProvider provider;
        public LocalizationService(LocalizationProvider provider) => this.provider=provider;
        public string Text(string key) => provider.TryGetValue(key);
        public event Action<string> LanguageChanged
        { add => provider.LanguageChanged += value; remove => provider.LanguageChanged -= value; }
    }
}
