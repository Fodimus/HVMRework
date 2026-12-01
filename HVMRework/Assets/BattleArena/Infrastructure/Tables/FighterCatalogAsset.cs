using UnityEngine;

namespace BattleArena.Infrastructure
{
    // Unity container for the engine-free FighterCatalog, produced by FighterCatalogImporter from Fighters.battlefighters.
    public sealed class FighterCatalogAsset : ScriptableObject
    {
        [SerializeField] private FighterCatalog catalog = new FighterCatalog();

        public FighterCatalog Catalog => catalog;

        public void Assign(FighterCatalog value) => catalog = value;
    }
}
