using System;
using System.Collections.Generic;
using GreenT.Modules.Configs;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using Cysharp.Threading.Tasks;
using System.Threading;

namespace GreenT.Modules.Localization
{
    // ConfigTools envelope: Localization/files, one named JSON dictionary per language.
    public class LocalizationStructureInitializer : AbstractInitializerState, IConfigInitializerEntry
    {
        readonly LocalizationProvider _localizationProvider;
        public RequestType RequestType => RequestType.Localization;
        public LocalizationStructureInitializer(LocalizationProvider localizationProvider) : base(null)
            => _localizationProvider = localizationProvider;

        public UniTask<bool> Initialize(ConfigParser.Folder folder, CancellationToken cancellationToken)
        {
            cancellationToken.ThrowIfCancellationRequested();
            isInitialized = false;
            _localizationProvider.LoadFromConfig(Parse(folder));
            isInitialized = true;
            return UniTask.FromResult(true);
        }

        public static Dictionary<string, LocalizationDictionary> Parse(ConfigParser.Folder root)
        {
            var folder = root?.FindFolder(RequestType.Localization.ToString());
            if (folder == null || folder.Files == null || folder.Files.Count == 0)
                throw new FormatException("Localization requires at least one language dictionary.");
            var languages = new Dictionary<string, LocalizationDictionary>(StringComparer.Ordinal);
            foreach (var file in folder.Files)
            {
                if (file == null || string.IsNullOrWhiteSpace(file.name) || string.IsNullOrWhiteSpace(file.content))
                    throw new FormatException("Localization language name/content is missing.");
                var json = JObject.Parse(file.content, new JsonLoadSettings
                { DuplicatePropertyNameHandling = DuplicatePropertyNameHandling.Error });
                var dictionary = new LocalizationDictionary();
                foreach (var property in json.Properties())
                {
                    if (string.IsNullOrWhiteSpace(property.Name) || property.Value.Type != JTokenType.String)
                        throw new FormatException("Localization entries require nonempty keys and string values: " + file.name);
                    dictionary.Add(property.Name, property.Value.Value<string>());
                }
                if (dictionary.Count == 0) throw new FormatException("Localization dictionary is empty: " + file.name);
                if (languages.ContainsKey(file.name)) throw new FormatException("Duplicate localization language: " + file.name);
                languages.Add(file.name, dictionary);
            }
            return languages;
        }
    }
}
