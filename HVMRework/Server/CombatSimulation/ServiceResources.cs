using System;
using System.Collections.Concurrent;
using System.IO;
using System.Reflection;
using System.Text.Json;
using System.Text.Json.Serialization.Metadata;
using BattleArena;

namespace UnityEngine
{
    public static class Resources
    {
        private static readonly ConcurrentDictionary<string,object> Loaded=new();
        public static T Load<T>(string key) where T:class
        {
            if(typeof(T)==typeof(Texture2D)) return null;
            if(!key.StartsWith("BattleArena/",StringComparison.Ordinal)) throw new ArgumentException(nameof(key));
            return (T)Loaded.GetOrAdd(key,k=>
            {
                bool fighters=typeof(T)==typeof(FighterCatalog);
                string filename=k.Substring("BattleArena/".Length)+(fighters?".battlefighters":".json");
                var text=File.ReadAllText(Path.Combine(AppContext.BaseDirectory,filename));
                if(fighters) return JsonUtility.FromJson<T>(text);
                return new TextAsset{text=text};
            });
        }
    }
    public static class JsonUtility
    {
        private static readonly JsonSerializerOptions Options=Create();
        static JsonSerializerOptions Create()
        {
            var resolver=new DefaultJsonTypeInfoResolver();
            resolver.Modifiers.Add(info=>
            {
                if(info.Kind!=JsonTypeInfoKind.Object) return;
                for(int i=info.Properties.Count-1;i>=0;i--)
                    if(info.Properties[i].AttributeProvider is PropertyInfo)info.Properties.RemoveAt(i);
                foreach(var field in info.Type.GetFields(BindingFlags.Instance|BindingFlags.NonPublic))
                {
                    if(!field.IsDefined(typeof(SerializeField)))continue;
                    var property=info.CreateJsonPropertyInfo(field.FieldType,field.Name);
                    property.Get=field.GetValue;property.Set=field.SetValue;info.Properties.Add(property);
                }
            });
            return new JsonSerializerOptions{IncludeFields=true,TypeInfoResolver=resolver};
        }
        public static T FromJson<T>(string json)=>JsonSerializer.Deserialize<T>(json,Options);
    }
}
