using System;
using System.Collections.Generic;
using BattleArena.Ports;
using GreenT.Modules.Localization;
using Newtonsoft.Json.Linq;
using UnityEngine;

namespace BattleArena.Infrastructure
{
    // The game's localization port over GreenT Localization. The dictionaries are flat JSON objects
    // ("key": "text") in Content/BattleArena/Localization/<language>.json, loaded on first use.
    public sealed class GreenTLocalization : ILocalization
    {
        public const string DictionaryFolder = "BattleArena/Localization/";

        private readonly ILocalizationService service;
        private readonly LocalizationProvider provider;
        private readonly IAssetProvider assets;
        private readonly string language;
        private bool attempted;

        public GreenTLocalization(ILocalizationService service, LocalizationProvider provider, IAssetProvider assets)
        {
            this.service = service ?? throw new ArgumentNullException(nameof(service));
            this.provider = provider ?? throw new ArgumentNullException(nameof(provider));
            this.assets = assets ?? throw new ArgumentNullException(nameof(assets));
            language = provider.CurrentLanguage;
        }

        public string Language => service.Language ?? language;

        public bool TryGet(string key, out string text)
        {
            EnsureLoaded();
            return service.TryGetText(key, out text);
        }

        public event Action<string> LanguageChanged
        {
            add => service.LanguageChanged += value;
            remove => service.LanguageChanged -= value;
        }

        private void EnsureLoaded()
        {
            if (attempted || service.IsLoaded) return;
            attempted = true;
            var source = assets.Load<TextAsset>(DictionaryFolder + language);
            if (source == null) return;
            var dictionary = new LocalizationDictionary();
            foreach (var entry in JObject.Parse(source.text).Properties()) dictionary.Add(entry.Name, entry.Value.Value<string>());
            provider.LoadFromConfig(new Dictionary<string, LocalizationDictionary> { [language] = dictionary });
        }
    }
}
