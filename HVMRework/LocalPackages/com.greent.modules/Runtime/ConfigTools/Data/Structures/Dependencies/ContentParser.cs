using System;
using Newtonsoft.Json;

namespace GreenT.Modules.Configs
{
    public static class ContentParser
    {
        public static string GetContentString(this ConfigParser.Folder folder, RequestType configType, string configVersion = null)
        {
            if (!string.IsNullOrEmpty(configVersion)) folder = folder?.FindFolder(configVersion);
            if (folder == null) throw new FormatException("Missing config folder/version: " + configVersion);
            var file = folder.FindFileByName(configType.ToString());
            if (file == null || string.IsNullOrWhiteSpace(file.content))
                throw new FormatException("Missing or empty configuration: " + configType);
            return file.content;
        }

        public static T[] GetContentArray<T>(this ConfigParser.Folder folder, RequestType configType, string configVersion = null)
            => JsonConvert.DeserializeObject<T[]>(folder.GetContentString(configType, configVersion))
                ?? throw new FormatException("Configuration array is null: " + configType);

        public static T GetContent<T>(this ConfigParser.Folder folder, RequestType configType, string configVersion = null)
            => JsonConvert.DeserializeObject<T>(folder.GetContentString(configType, configVersion),
                new JsonSerializerSettings { MissingMemberHandling = MissingMemberHandling.Error })
                ?? throw new FormatException("Configuration is null: " + configType);
    }
}
