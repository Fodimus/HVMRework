using UnityEngine;

namespace BattleArena.Infrastructure
{
    // Reads the raw content of a published table by its key ("BattleArena/ItemsCatalog").
    // Stage 4 of the refactoring replaces the Resources reader with an Addressables one.
    public interface ITableAssetReader
    {
        // The table text, or null when the table is absent.
        string ReadText(string key);

        // The imported fighter catalog, or null when it is absent.
        FighterCatalog ReadFighters(string key);
    }

    public sealed class ResourcesTableAssetReader : ITableAssetReader
    {
        public string ReadText(string key)
        {
            var asset = Resources.Load<TextAsset>(key);
            return asset == null ? null : asset.text;
        }

        public FighterCatalog ReadFighters(string key)
        {
            var asset = Resources.Load<FighterCatalogAsset>(key);
            return asset == null ? null : asset.Catalog;
        }
    }
}
