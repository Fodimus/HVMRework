using BattleArena.Verification;
using UnityEditor;

namespace BattleArena.Combat.Editor
{
    public static class CombatRavenVerification
    {
        [MenuItem("Tools/Battle Arena/Verify Raven's flock and dark flame")]
        public static void Verify() => CombatRavenCheck.Run();
    }
}
