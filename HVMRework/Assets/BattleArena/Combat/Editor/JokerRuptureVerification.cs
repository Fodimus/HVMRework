using BattleArena.Verification;
using UnityEditor;

namespace BattleArena.Combat.Editor
{
    public static class JokerRuptureVerification
    {
        [MenuItem("Tools/Battle Arena/Verify Joker rupture and misses")]
        public static void Verify() => JokerRuptureCheck.Run(FighterCatalog.Load());
    }
}
