using System;

namespace BattleArena.Tables
{
    // Supplies a published game table by its resource key, for example "BattleArena/ItemsCatalog".
    // The host deserializes it: the Unity Player reads them through GreenT ConfigTools, the guild service and
    // the replay tools read files next to their binaries.
    public interface IGameDataSource
    {
        T Read<T>(string key) where T : class;
    }

    // Transitional access point for the catalogs' static Load() methods. Stage 3 of the refactoring
    // replaces it with IGameDataProvider<T> injected through Zenject and removes this class.
    public static class GameData
    {
        public static IGameDataSource Source { get; set; }

        public static T Read<T>(string key) where T : class
        {
            var source = Source ?? throw new InvalidOperationException(
                "No game data source is installed. The host must set GameData.Source before loading catalogs.");
            return source.Read<T>(key) ?? throw new InvalidOperationException($"Game data '{key}' is missing.");
        }

        // For optional tables (presentation manifests): null when the table is absent.
        public static T ReadOptional<T>(string key) where T : class
        {
            var source = Source ?? throw new InvalidOperationException(
                "No game data source is installed. The host must set GameData.Source before loading catalogs.");
            return source.Read<T>(key);
        }
    }
}
