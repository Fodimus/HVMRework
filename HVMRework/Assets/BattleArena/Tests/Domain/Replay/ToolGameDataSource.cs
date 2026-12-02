using System;
using System.Collections.Concurrent;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Reflection;
using BattleArena;
using BattleArena.Tables;
using Newtonsoft.Json;
using Newtonsoft.Json.Serialization;

// Reads the Unity project's published tables for the replay and coverage tools.
// "BattleArena/ItemsCatalog" resolves to <root>/**/Content/BattleArena/ItemsCatalog.json; the fighter catalog
// to Fighters.battlefighters. Like Unity's serializer, only public instance fields are deserialized.
internal sealed class ToolGameDataSource : IGameDataSource
{
    private sealed class PublicFields : DefaultContractResolver
    {
        protected override IList<JsonProperty> CreateProperties(Type type, MemberSerialization mode) =>
            type.GetFields(BindingFlags.Public | BindingFlags.Instance)
                .Select(field => { var property = CreateProperty(field, mode); property.Readable = property.Writable = true; return property; })
                .ToList();
    }

    private static readonly JsonSerializerSettings Settings = new JsonSerializerSettings { ContractResolver = new PublicFields() };
    private readonly ConcurrentDictionary<string, object> loaded = new ConcurrentDictionary<string, object>();
    private readonly string root;

    public ToolGameDataSource(string root) => this.root = root;

    public T Read<T>(string key) where T : class => (T)loaded.GetOrAdd(key, Load<T>);

    private object Load<T>(string key)
    {
        string extension = typeof(T) == typeof(FighterCatalog) ? ".battlefighters" : ".json";
        string suffix = Path.DirectorySeparatorChar + "Content" + Path.DirectorySeparatorChar
            + key.Replace('/', Path.DirectorySeparatorChar) + extension;
        string path = Directory.EnumerateFiles(root, Path.GetFileName(suffix), SearchOption.AllDirectories)
            .Single(candidate => candidate.EndsWith(suffix, StringComparison.Ordinal));
        return JsonConvert.DeserializeObject<T>(File.ReadAllText(path), Settings);
    }
}
