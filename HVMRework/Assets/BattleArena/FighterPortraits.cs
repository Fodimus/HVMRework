using UnityEngine;

namespace BattleArena
{
    // Portraits are presentation data, so they stay out of the engine-free FighterDefinition.
    public static class FighterPortraits
    {
        public static Texture2D LoadPortrait(this FighterDefinition fighter)
        {
            return string.IsNullOrEmpty(fighter.PortraitPath)
                ? null
                : Resources.Load<Texture2D>("BattleArena/Portraits/" + fighter.SourceKey);
        }
    }
}
