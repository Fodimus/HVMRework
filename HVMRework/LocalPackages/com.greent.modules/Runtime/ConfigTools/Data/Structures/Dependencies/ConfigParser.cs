using System;
using System.Collections.Generic;
using System.Linq;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;

namespace GreenT.Modules.Configs
{
    public class ConfigParser
    {
        public class Folder
        {
            public string Name { get; }
            public List<Folder> Folders { get; } = new List<Folder>();
            public List<File> Files { get; set; } = new List<File>();
            public Folder(string name) => Name = name;
            public Folder FindFolder(string name) => Name == name ? this : Folders.Select(value => value.FindFolder(name)).FirstOrDefault(value => value != null);
            public File FindFileByName(string name) => FindFile(file => file.name == name);
            public File FindFile(Func<File, bool> predicate) => Files.FirstOrDefault(predicate) ?? Folders.Select(value => value.FindFile(predicate)).FirstOrDefault(value => value != null);
        }
        public class File
        {
            public string name, comment, hash, content, url;
        }

        public static Folder GetConfigsFolderForVersion(string version, string json)
            => GetConfigFolder(json).FindFolder(version) ?? throw new FormatException("Missing configuration version: " + version);

        public static Folder GetConfigFolder(string json)
        {
            var root = JObject.Parse(json, new JsonLoadSettings { DuplicatePropertyNameHandling = DuplicatePropertyNameHandling.Error });
            return ReadFolder("root", root);
        }

        static Folder ReadFolder(string name, JObject value)
        {
            var folder = new Folder(name);
            foreach (var property in value.Properties())
            {
                if (property.Name == "files")
                {
                    if (!(property.Value is JArray files)) throw new FormatException("Config files must be an array: " + name);
                    var names = new HashSet<string>(StringComparer.Ordinal);
                    foreach (var entry in files)
                    {
                        if (!(entry is JObject)) throw new FormatException("Config file must be an object: " + name);
                        var file = entry.ToObject<File>();
                        if (string.IsNullOrWhiteSpace(file.name) || !names.Add(file.name))
                            throw new FormatException("Missing or duplicate config file name: " + name);
                        folder.Files.Add(file);
                    }
                }
                else
                {
                    if (!(property.Value is JObject child)) throw new FormatException("Config folder must be an object: " + property.Name);
                    folder.Folders.Add(ReadFolder(property.Name, child));
                }
            }
            return folder;
        }
    }
}
