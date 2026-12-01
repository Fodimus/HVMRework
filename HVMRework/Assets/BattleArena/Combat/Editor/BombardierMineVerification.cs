using BattleArena.Verification;
using UnityEditor;

namespace BattleArena.Combat.Editor
{
    public static class BombardierMineVerification
    {
        [MenuItem("Tools/Battle Arena/Verify Bombardier mine parameters")]
        public static void Verify() => BombardierMineCheck.Run(FighterCatalog.Load());
    }
}
