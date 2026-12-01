using BattleArena.Verification;
using UnityEditor;

namespace BattleArena.Combat.Editor
{
    public static class CombatAlliedAuraVerification
    {
        [MenuItem("Tools/Battle Arena/Verify allied attribute auras")]
        public static void Verify() => CombatAlliedAuraCheck.Run();
    }
}
