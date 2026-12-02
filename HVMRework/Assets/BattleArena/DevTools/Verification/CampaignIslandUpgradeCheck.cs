#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System.Collections;
using System.Linq;
using System.Reflection;
using BattleArena.Campaign;
using BattleArena.Portals;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena.Verification
{
    internal sealed class CampaignIslandUpgradeCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignIslandUpgradeCheck(CampaignPlayerCheck core) => this.core = core;
        internal IEnumerator IslandUpgradeScenario()
        {
            var before=core.Saved();
            bool well=core.checkMode=="island-legacy-time";
            int id=well ? 20001 : 20005;
            var ticket=before.attempt;
            CampaignPlayerCheck.Require(ticket!=null && ticket.stageId==id && ticket.islandRulesVersion==0 && CampaignProgress.Pending(before),
                "An unfinished ticket from the v7 standalone player is required.");
            var game=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>();
            var stage=(CampaignStage)typeof(CampaignScene).GetField("stage",BindingFlags.Instance|BindingFlags.NonPublic).GetValue(game);
            CampaignPlayerCheck.Require(global::System.Object.ReferenceEquals(stage,IslandBattleCatalog.GetLegacyStage(id)) && stage.Waves.Length==3,
                "An older ticket was restarted with the new island balance.");
            if (!well)
                CampaignPlayerCheck.Require(stage.Waves[0].TrialHealthSupply==-10 && stage.Waves[0].Enemies.Single().UnitId==125,
                    "The original poisoned-land formation did not survive the upgrade.");
            yield return CampaignTrialPortalCheck.PlayTrialBattle(ticket.team);
            var after=core.Saved();
            int item=well ? 169 : 101;
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Campaign") && !CampaignProgress.Pending(after) && after.GetItemCount(item)-before.GetItemCount(item)==(well?2:1) &&
                after.GetItemCount(well?218:272)==before.GetItemCount(well?218:272) &&
                after.teamExperience==before.teamExperience && after.heroes.All(h=>h.experience==before.Hero(h.unitId).experience),
                "The restored v7 ticket must settle once using its old item and experience values.");
            core.Capture(well ? "upgraded-time-portal.png" : "upgraded-trial-portal.png");
            Debug.Log($"ISLAND_UPGRADE_OK stage={id} oldItem={item} count={after.GetItemCount(item)-before.GetItemCount(item)}");
        }

    }
}
#endif
