using System;
using System.Collections.Concurrent;
using System.IO;
using System.Reflection;
using System.Text.Json;
using System.Text.Json.Serialization.Metadata;
using BattleArena.Tables;

namespace BattleArena.Server
{
    // Reads the published tables copied next to the service binary: "BattleArena/Pets" -> Pets.json,
    // the fighter catalog -> Fighters.battlefighters. Like JsonUtility, only public instance fields are read.
    public sealed class FileGameDataSource : IGameDataSource
    {
        private static readonly JsonSerializerOptions Options = CreateOptions();
        private readonly ConcurrentDictionary<string, object> loaded = new();
        private readonly string directory;

        public FileGameDataSource(string directory) => this.directory = directory;

        public T Read<T>(string key) where T : class
        {
            if (!key.StartsWith("BattleArena/", StringComparison.Ordinal)) throw new ArgumentException(key, nameof(key));
            return (T)loaded.GetOrAdd(key, k =>
            {
                string extension = typeof(T) == typeof(FighterCatalog) ? ".battlefighters" : ".json";
                string path = Path.Combine(directory, k.Substring("BattleArena/".Length) + extension);
                return Deserialize<T>(File.ReadAllText(path));
            });
        }

        public static T Deserialize<T>(string json) => JsonSerializer.Deserialize<T>(json, Options);

        private static JsonSerializerOptions CreateOptions()
        {
            var resolver = new DefaultJsonTypeInfoResolver();
            resolver.Modifiers.Add(info =>
            {
                if (info.Kind != JsonTypeInfoKind.Object) return;
                for (int i = info.Properties.Count - 1; i >= 0; i--)
                    if (info.Properties[i].AttributeProvider is PropertyInfo) info.Properties.RemoveAt(i);
            });
            return new JsonSerializerOptions { IncludeFields = true, TypeInfoResolver = resolver };
        }
    }
}
