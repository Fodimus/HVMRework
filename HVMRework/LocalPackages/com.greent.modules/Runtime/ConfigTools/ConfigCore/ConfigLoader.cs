using Newtonsoft.Json.Linq;
#if ODIN_INSPECTOR
using Sirenix.OdinInspector;
#endif
using System;
using System.Collections.Generic;
using System.Linq;

using UnityEngine;

namespace GreenT.Modules.Configs
{
    [CreateAssetMenu(menuName = "GreenT/Editor/Config/Config Loader")]
    public class ConfigLoader : ScriptableObject, IDisposable
    {
        [Header("Url Resolver")]
        public StringUrlResolverDictionary connectionDictionary;

        [Header("Local path settings")]
        public ConfigSettingsDictionary configurationSettings;

        [Space(20)]
        public TextAsset localizationVariants;
        public Language TargetLanguage;

        [Header("Local Localization")]
        public LocalizationLoadingSettingsLocal LocalLocalization;

        [Space(20)]
        public TextAsset configBatch;
        public string Snapshot;
        public FileSource source;



        #if ODIN_INSPECTOR
        [Button]
        #endif
        [ContextMenu("Собрать конфиг из локальных файлов")]
        public void BuildFromLocal()
        {
            ConfigSettings current = configurationSettings[source];
            JObject jConfig = ConfigBuilder.Combine(current);
            ConfigBuilder.WriteDataInTextAsset(configBatch, jConfig.ToString());
            Debug.Log("Конфигурационный файл " + configBatch.name + " для" + source + " собран из локальных файлов");
        }

        #if ODIN_INSPECTOR
        [Button]
        #endif
        [ContextMenu("Разложить конфиг по мелким конфигам")]
        public void ExportBatchToSeparateConfigurationFiles()
        {
            ConfigSettings current = configurationSettings[source];

            JObject jObject = JObject.Parse(configBatch.text, new JsonLoadSettings()
            {
                LineInfoHandling = LineInfoHandling.Ignore
            });

            foreach(KeyValuePair<RequestType, TextAsset> pair in current.configurationFiles)
            {
                JToken token = jObject.SelectToken("$..files[?(@.name == '" + pair.Key + "')].content");
                JToken configContent = token;

                if(configContent != null)
                    ConfigBuilder.WriteDataInTextAsset(pair.Value,
                        JToken.Parse(configContent.Value<string>()).ToString());
            }
        }

        [System.Serializable]
        public class LanguageOption
        {
            public string language_key;
        }

        [System.Serializable]
        public class LanguageOptionsWrapper
        {
            public LanguageOption[] items;
        }

        public virtual void Dispose() { }

        private void ProcessError(Exception obj) =>
            Debug.LogError(obj);

        public enum FileSource
        {
            Local
        }

        public enum Language
        {
            English,
            Russian,
            French,
            German,
            Portuguese,
            Spanish,
            Polish,
            Turkish,
            Italian,
        }
    }
}
