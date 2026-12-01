using System;
using System.IO;
using System.Linq;
using System.Reflection;
using BattleArena;
#if !PORT_SERVICE
using Newtonsoft.Json;
using Newtonsoft.Json.Serialization;
#endif

// Host the serialized resources and numerical primitives used by the arena,
// on the same Mono runtime as the Windows player.
namespace UnityEngine
{
    public class SerializeField : Attribute { }
    public class ScriptableObject { }
    public class Texture2D { }
    public class TextAsset { public string text; }

#if !PORT_SERVICE
    public static class Resources
    {
        public static string Directory;
        public static T Load<T>(string key) where T : class
        {
            bool fighterCatalog = typeof(T) == typeof(FighterCatalog);
            if (!fighterCatalog && typeof(T) != typeof(TextAsset))
                throw new NotSupportedException(key);
            string suffix = Path.DirectorySeparatorChar + "Resources" + Path.DirectorySeparatorChar
                + key.Replace('/', Path.DirectorySeparatorChar) + (fighterCatalog ? ".battlefighters" : ".json");
            string path = System.IO.Directory.EnumerateFiles(Directory, Path.GetFileName(suffix), SearchOption.AllDirectories)
                .Single(p => p.EndsWith(suffix, StringComparison.Ordinal));
            string text = File.ReadAllText(path);
            return fighterCatalog ? JsonUtility.FromJson<T>(text) : new TextAsset { text = text } as T;
        }
    }

    public static class JsonUtility
    {
        sealed class SerializedFields : DefaultContractResolver
        {
            protected override System.Collections.Generic.IList<JsonProperty> CreateProperties(Type type, MemberSerialization mode)
            {
                return type.GetFields(BindingFlags.Public | BindingFlags.NonPublic | BindingFlags.Instance)
                    .Where(f => f.IsPublic || f.IsDefined(typeof(SerializeField)))
                    .Select(f => { var p = base.CreateProperty(f, mode); p.Writable = true; return p; }).ToList();
            }
        }
        static readonly JsonSerializerSettings Settings = new JsonSerializerSettings { ContractResolver = new SerializedFields() };
        public static T FromJson<T>(string value) => JsonConvert.DeserializeObject<T>(value, Settings);
    }

#endif
    public static class Mathf
    {
        public static float Clamp01(float value) => Clamp(value,0,1);
        public static float Clamp(float x, float lo, float hi) => Math.Max(lo, Math.Min(hi, x));
        public static int Clamp(int x, int lo, int hi) => Math.Max(lo, Math.Min(hi, x));
        public static float Max(float a, float b) => Math.Max(a, b);
        public static float Min(float a, float b) => Math.Min(a, b);
        public static int Min(int a, int b) => Math.Min(a, b);
        public static float Round(float x) => (float)Math.Round(x);
        public static float Abs(float x) => Math.Abs(x);
        public static float Sqrt(float x) => (float)Math.Sqrt(x);
        public static float Sign(float x) => x >= 0f ? 1f : -1f;
        public static float Lerp(float a, float b, float t) => a + (b - a) * Clamp(t, 0f, 1f);
    }
}
