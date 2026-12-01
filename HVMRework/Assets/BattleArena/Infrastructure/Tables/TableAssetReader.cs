using System;
using BattleArena.Ports;
using UnityEngine;

namespace BattleArena.Infrastructure
{
    // Reads the raw content of a published table by its key ("BattleArena/ItemsCatalog").
    public interface ITableAssetReader
    {
        // The table text, or null when the table is absent.
        string ReadText(string key);

        // The imported fighter catalog, or null when it is absent.
        FighterCatalog ReadFighters(string key);
    }

    // Tables are Addressables like the rest of the content; their address is their key.
    public sealed class AssetTableReader : ITableAssetReader
    {
        private readonly IAssetProvider assets;

        public AssetTableReader(IAssetProvider assets) => this.assets = assets ?? throw new ArgumentNullException(nameof(assets));

        public string ReadText(string key)
        {
            var asset = assets.Load<TextAsset>(key);
            return asset == null ? null : asset.text;
        }

        public FighterCatalog ReadFighters(string key)
        {
            var asset = assets.Load<FighterCatalogAsset>(key);
            return asset == null ? null : asset.Catalog;
        }
    }

    // Installs the container's asset provider for presentation code that is not injected yet (BattleArena.Ports.GameAssets).
    // Transitional: removed with GameAssets in stage 6.
    public sealed class GameAssetsBridge
    {
        public GameAssetsBridge(IAssetProvider assets) => GameAssets.Provider = assets;
    }
}
