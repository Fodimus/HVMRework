using UnityEngine;

namespace BattleArena.Infrastructure
{
    // The single place that uses Unity's JsonUtility. Game tables and the player profile are Unity-serialized JSON:
    // public and [SerializeField] fields only, nested serializable objects and arrays never null. Reading them with
    // any other serializer would subtly change the data, so every table and profile read goes through here.
    public static class UnityJson
    {
        public static T FromJson<T>(string json) => JsonUtility.FromJson<T>(json);

        public static string ToJson(object value) => JsonUtility.ToJson(value);
    }
}
