using System;
using BattleArena.Ports;
using GreenT.Modules.Localization;

namespace BattleArena.Infrastructure
{
    // The game's localization port over GreenT Localization.
    public sealed class GreenTLocalization : ILocalization
    {
        private readonly ILocalizationService service;

        public GreenTLocalization(ILocalizationService service) => this.service = service ?? throw new ArgumentNullException(nameof(service));

        public string Language => service.Language;

        public bool TryGet(string key, out string text) => service.TryGetText(key, out text);

        public event Action<string> LanguageChanged
        {
            add => service.LanguageChanged += value;
            remove => service.LanguageChanged -= value;
        }
    }
}
