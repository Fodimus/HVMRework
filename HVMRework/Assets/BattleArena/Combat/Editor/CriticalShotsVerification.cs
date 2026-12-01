using BattleArena.Verification;
using UnityEditor;

namespace BattleArena.Combat.Editor
{
    public static class CriticalShotsVerification
    {
        [MenuItem("Tools/Battle Arena/Verify dedicated critical shots")]
        public static void Verify() => CriticalShotsCheck.Run(FighterCatalog.Load());
    }
}
