using BattleArena.Campaign;
using BattleArena.Verification;
using UnityEditor;

namespace BattleArena.Combat.Editor
{
    public static class ScreamerEncounterVerification
    {
        [MenuItem("Tools/Battle Arena/Verify Screamer volley and napalm")]
        public static void Verify() => ScreamerEncounterCheck.Run(FighterCatalog.Load(),CampaignCatalog.Load());
    }
}
