using BattleArena.Verification;
using UnityEditor;

namespace BattleArena.Combat.Editor
{
    public static class CombatRecoveryVerification
    {
        [MenuItem("Tools/Battle Arena/Verify resource recovery")]
        public static void Verify() => CombatRecoveryCheck.Run(FighterCatalog.Load());
    }
}
