using System;
using System.Reflection;
using System.Text.Json;
using System.Text.Json.Serialization.Metadata;

// Serialized resources and math needed to verify registrations and the three companion actions.
namespace UnityEngine
{
    public sealed class SerializeField : Attribute { }
    public class ScriptableObject { }
    public class Texture2D { }
    public class TextAsset { public string text; }

    public static class Resources
    {
        public static T Load<T>(string key) where T : class
        {
            if (typeof(T) == typeof(TextAsset) && key is "BattleArena/Pets" or "BattleArena/ItemsCatalog"
                or "BattleArena/HeroRankBonuses" or "BattleArena/CombatTimings")
                return new TextAsset { text = System.IO.File.ReadAllText(System.IO.Path.Combine(AppContext.BaseDirectory,
                    System.IO.Path.GetFileName(key)+".json")) } as T;
            throw new InvalidOperationException("Unexpected resource in skill registration: " + key);
        }
    }

    public static class JsonUtility
    {
        public static T FromJson<T>(string json)
        {
            var resolver = new DefaultJsonTypeInfoResolver();
            resolver.Modifiers.Add(info =>
            {
                if (info.Kind != JsonTypeInfoKind.Object) return;
                info.Properties.Clear();
                foreach (var field in info.Type.GetFields(BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic))
                {
                    if (!field.IsPublic && !field.IsDefined(typeof(SerializeField))) continue;
                    var property = info.CreateJsonPropertyInfo(field.FieldType, field.Name);
                    property.Get = field.GetValue;
                    property.Set = field.SetValue;
                    info.Properties.Add(property);
                }
            });
            return JsonSerializer.Deserialize<T>(json, new JsonSerializerOptions { TypeInfoResolver = resolver });
        }
    }

    public static class Mathf
    {
        public static float Clamp01(float value) => Clamp(value,0,1);
        public static int Clamp(int x, int min, int max) => Math.Clamp(x, min, max);
        public static float Clamp(float x, float min, float max) => Math.Clamp(x, min, max);
        public static float Abs(float x) => Math.Abs(x);
        public static float Sign(float x) => x < 0 ? -1 : 1;
        public static float Round(float x) => MathF.Round(x);
        public static float Sqrt(float x) => MathF.Sqrt(x);
        public static int Min(int x, int y) => Math.Min(x,y);
        public static float Min(float x, float y) => Math.Min(x,y);
        public static float Max(float x, float y) => Math.Max(x,y);
        public static float Lerp(float a, float b, float t) => a + (b-a)*Math.Clamp(t, 0, 1);
    }
}
