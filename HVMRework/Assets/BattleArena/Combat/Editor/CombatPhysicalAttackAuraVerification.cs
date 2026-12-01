using BattleArena.Verification;
using UnityEditor;

namespace BattleArena.Combat.Editor
{
    public static class CombatPhysicalAttackAuraVerification
    {
        [MenuItem("Tools/Battle Arena/Verify five physical attack auras")]
        public static void Verify() => CombatPhysicalAuraCheck.Run();
    }
}
