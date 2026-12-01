using Newtonsoft.Json.Linq;
using System.IO;
using System.Collections.Generic;
using System.Linq;
#if UNITY_EDITOR
using UnityEditor;
#endif
using UnityEngine;

namespace GreenT.Modules.Configs
{
    public static class ConfigBuilder
    {
        const string FILES = "files";
        const string NAME = "name";
        const string CONTENT = "content";
        const string BATCH_FOLDER = "batch_folder";

        public static void WriteDataInTextAsset(TextAsset configBatch, string text, bool append = false)
        {
            #if UNITY_EDITOR
                var path = AssetDatabase.GetAssetPath(configBatch);
                StreamWriter writer = new StreamWriter(path, append);
                writer.Write(text);
                writer.Close();
                AssetDatabase.ImportAsset(path);
            #endif
        }
        
        public static void WriteDataInTextAsset(string filePath, string text, bool append = false)
        {
            #if UNITY_EDITOR
                string directoryPath = Path.GetDirectoryName(filePath);
                if (!Directory.Exists(directoryPath))
                    Directory.CreateDirectory(directoryPath);

                if (!File.Exists(filePath))
                    File.WriteAllText(filePath, "");

                using (StreamWriter writer = new StreamWriter(filePath, append))
                    writer.Write(text);

                AssetDatabase.ImportAsset(filePath);
            #endif
        }

        public static string ReadDataInTextAsset(TextAsset configBatch)
        {
            #if UNITY_EDITOR
                string path = AssetDatabase.GetAssetPath(configBatch);
                StreamReader reader = new StreamReader(path);
                string text = reader.ReadToEnd();
                reader.Close();
                return text;
#else             
            return string.Empty;
#endif
        }

        public static JObject Combine(ConfigSettings settings)
            => Combine(settings.configurationFiles.Select(pair => new KeyValuePair<RequestType, string>(pair.Key, pair.Value.text)));

        public static JObject CombineLocalization(IEnumerable<KeyValuePair<string, string>> languages)
        {
            var files = new JArray();
            var names = new HashSet<string>(System.StringComparer.Ordinal);
            foreach (var language in languages.OrderBy(pair => pair.Key, System.StringComparer.Ordinal))
            {
                if (string.IsNullOrWhiteSpace(language.Key) || !names.Add(language.Key))
                    throw new System.ArgumentException("Missing or duplicate language name.");
                var dictionary = JObject.Parse(language.Value, new Newtonsoft.Json.Linq.JsonLoadSettings
                    { DuplicatePropertyNameHandling = DuplicatePropertyNameHandling.Error });
                files.Add(new JObject(new JProperty(NAME, language.Key),
                    new JProperty(CONTENT, dictionary.ToString(Newtonsoft.Json.Formatting.None))));
            }
            if (files.Count == 0) throw new System.ArgumentException("At least one language is required.");
            return new JObject(new JProperty(RequestType.Localization.ToString(), new JObject(new JProperty(FILES, files))));
        }

        public static JObject Combine(IEnumerable<KeyValuePair<RequestType, string>> configurationFiles)
        {
            JObject configBatch = new JObject();

            configBatch.Add(
                new JProperty(BATCH_FOLDER,
                    new JObject(new JProperty(FILES, new JArray())))
            );

            foreach(var _pair in configurationFiles.OrderBy(pair => pair.Key.ToString(), System.StringComparer.Ordinal))
            {
                // Parse/serialize JSON instead of stripping spaces inside authored strings.
                var formattedText = JToken.Parse(_pair.Value)
                    .ToString(Newtonsoft.Json.Formatting.None);

                JObject configObject = new JObject(
                    new JProperty(NAME, (object)_pair.Key.ToString()),
                    new JProperty(CONTENT, formattedText)
                );

                var folder = (JArray)configBatch[BATCH_FOLDER][FILES];
                folder.Add(configObject);
            }
            return configBatch;
        }
    }
}
