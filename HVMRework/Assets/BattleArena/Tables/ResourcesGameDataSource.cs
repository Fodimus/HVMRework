using UnityEngine;

namespace BattleArena.Tables
{
    // Reads published tables from Resources: Fighters.battlefighters through its imported FighterCatalogAsset,
    // every other table as a JSON TextAsset deserialized with JsonUtility, exactly as the catalogs did before.
    // Transitional: stage 3 of the refactoring moves table loading to GreenT ConfigTools behind IGameDataProvider<T>.
    public sealed class ResourcesGameDataSource : IGameDataSource
    {
        public T Read<T>(string key) where T : class
        {
            if (typeof(T) == typeof(FighterCatalog))
                return Resources.Load<FighterCatalogAsset>(key)?.Catalog as T;
            var asset = Resources.Load<TextAsset>(key);
            return asset == null ? null : JsonUtility.FromJson<T>(asset.text);
        }

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.SubsystemRegistration)]
        static void InstallInPlayer() => GameData.Source ??= new ResourcesGameDataSource();

#if UNITY_EDITOR
        [UnityEditor.InitializeOnLoadMethod]
        static void InstallInEditor() => GameData.Source ??= new ResourcesGameDataSource();
#endif
    }
}
