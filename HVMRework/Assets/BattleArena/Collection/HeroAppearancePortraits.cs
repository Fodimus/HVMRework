using BattleArena.Ports;
using UnityEngine;

namespace BattleArena.Collection
{
    // Portrait art for appearances; kept out of the engine-free HeroAppearanceCatalog.
    public static class HeroAppearancePortraits
    {
        static Texture2D ravenDefaultPortrait;

        public static Texture2D LoadDefaultPortrait(this HeroAppearanceCatalog catalog, int unitId)
        {
            // Both the recruitment cell and the episode 5 squad show this appearance before a wardrobe choice.
            if (unitId != 4) return null;
            if (!ravenDefaultPortrait)
                ravenDefaultPortrait = GameAssets.Load<Texture2D>("BattleArena/Presentation/Dungeon/HeroRaven_rare_1");
            return ravenDefaultPortrait;
        }

        public static Texture2D LoadEquippedPortrait(this HeroAppearanceCatalog catalog, int unitId, string key)
        {
            if (unitId is 1 or 2 or 45 && catalog.TryGetHero(unitId, out var set) && key == set.baseKey + "_rare_1")
                return GameAssets.Load<Texture2D>("BattleArena/HeroEquippedLooks/" + key);
            return FighterCatalog.Load().TryGetFighter(unitId, out var fighter) ? fighter.LoadPortrait() : null;
        }
    }
}
