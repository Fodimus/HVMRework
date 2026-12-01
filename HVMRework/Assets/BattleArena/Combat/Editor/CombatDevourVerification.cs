using UnityEditor;

namespace BattleArena.Combat.Editor
{
    public static class CombatDevourVerification
    {
        [MenuItem("Tools/Battle Arena/Verify Devour")]
        public static void Run() => BattleArena.Verification.CombatDevourCheck.Run();
    }
}
