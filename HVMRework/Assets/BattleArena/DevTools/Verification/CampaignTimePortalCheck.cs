#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignTimePortalCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignTimePortalCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareTimePortalCheck()
        {
            if (File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var catalog = CampaignCatalog.Load();
            catalog.TryGetTeamLevel(1,out var first);
            var store = ProfileStores.OpenJourney(core.folder, () => PlayerJourney.Create(catalog,first.MaxEnergy, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p =>
            {
                p.teamLevel = core.checkMode == "portal-loss" ? 14 : 61;
                if (core.checkMode == "portal-loss") { p.SetTeam(new[]{p.heroes.Last().unitId}); return; }
                foreach (var id in new[] {4,39})
                    if (p.Hero(id) == null) p.heroes.Add(new HeroProgress { unitId = id });
                foreach (var hero in p.heroes) { hero.level = 60; hero.rank = 4; hero.stars = 3; }
                p.SetTeam(new[] {1,2,45,4,39});
            });
        }

        internal IEnumerator TimePortalScenario()
        {
            yield return null;
            var before = core.Saved();
            if (core.checkMode == "portal-resume")
            {
                CampaignPlayerCheck.Require(before.attempt?.Kind == StageAttemptKind.TimePortal && before.attempt.stageId == 20001,
                    "A pending well attempt must survive the process exit.");
                yield return PlayIslandFight(true,20001);
                var first = core.Saved();
                CampaignPlayerCheck.Require(first.GetItemCount(169)>=10 && first.GetItemCount(169)<=12 && first.GetItemCount(218)>=2 && first.GetItemCount(218)<=4 && first.portalIslands.Single().winsToday == 1,
                    "Well victory failed to credit both potion drops and one win.");
                CampaignPlayerCheck.Click("Campaign"); yield return CampaignPlayerCheck.AwaitButton("PortalSquad20002");
                CampaignPlayerCheck.Click("PortalSquad20002"); yield return CampaignPlayerCheck.AwaitButton("StartBattle");
                CampaignPlayerCheck.Click("StartBattle"); yield return PlayIslandFight(true,20002);
                CampaignPlayerCheck.Require(core.Saved().GetItemCount(371)>=4 && core.Saved().GetItemCount(371)<=5,"Mines failed to credit a bronze ingot.");
                yield break;
            }
            yield return CampaignPlayerCheck.AwaitButton("Activities"); CampaignPlayerCheck.Click("Activities"); yield return CampaignPlayerCheck.AwaitButton("TimePortal");
            CampaignPlayerCheck.Click("TimePortal"); yield return null;
            CampaignPlayerCheck.Require(GameObject.Find("Island20001") && GameObject.Find("Island20002"), "Missing island cards.");
            if (core.checkMode == "portal-locked")
            {
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("PortalSquad20001") && !CampaignPlayerCheck.ButtonNamed("PortalSquad20002") &&
                    GameObject.Find("PortalAccess").GetComponent<Text>().text.Contains("14"),"Island level gate.");
                yield break;
            }
            if (core.checkMode == "portal-restore")
            {
                CampaignPlayerCheck.Require(!CampaignProgress.Pending(before) && before.portalIslands.Count == 2 &&
                    before.portalIslands.All(i => i.totalWins == 1) && before.GetItemCount(169)>=10 && before.GetItemCount(169)<=12 &&
                    before.GetItemCount(371)>=4 && before.GetItemCount(371)<=5 && before.completedStages.Count == 0,
                    "The two island receipts must persist independently of the campaign.");
                core.Capture("time-portal-rewards.png");
                CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("TimePortal"); CampaignPlayerCheck.Click("Back");
                yield return CampaignPlayerCheck.AwaitButton("Inventory"); CampaignPlayerCheck.Click("Inventory");
                yield return CampaignPlayerCheck.AwaitButton("OpenBag"); CampaignPlayerCheck.Click("OpenBag");
                yield return CampaignPlayerCheck.AwaitButton("BagStack371"); CampaignPlayerCheck.Click("BagStack371");
                yield return CampaignPlayerCheck.AwaitButton("BagSell"); CampaignPlayerCheck.Click("BagSell");
                yield return CampaignPlayerCheck.AwaitButton("ConfirmSale"); CampaignPlayerCheck.Click("ConfirmSale"); yield return null;
                CampaignPlayerCheck.Require(core.Saved().GetItemCount(371)==before.GetItemCount(371)-1 && core.Saved().coins==before.coins+6500,
                    "The island ingot could not be exchanged for its catalogue value.");
                CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("Experience"); CampaignPlayerCheck.Click("Experience");
                yield return CampaignPlayerCheck.AwaitButton("UsePotion169"); CampaignPlayerCheck.Click("UsePotion169"); yield return null;
                CampaignPlayerCheck.Require(core.Saved().GetItemCount(169)==before.GetItemCount(169)-1 && core.Saved().Hero(1).experience > before.Hero(1).experience,
                    "The island potion did not grant hero experience.");
                yield break;
            }
            core.Capture("time-portal-islands.png");
            CampaignPlayerCheck.Click("PortalSquad20001"); yield return CampaignPlayerCheck.AwaitButton("StartBattle");
            if (core.checkMode == "portal-enter")
            {
                var roster = core.Saved().team;
                CampaignPlayerCheck.Click("Hero"+roster.Last()); yield return null;
                CampaignPlayerCheck.Require(core.Saved().team.Length == roster.Length-1, "Portal squad did not remove a hero.");
                CampaignPlayerCheck.Click("Hero"+roster.Last()); yield return null;
            }
            CampaignPlayerCheck.Click("StartBattle"); yield return null;
            var attempt = core.Saved().attempt;
            CampaignPlayerCheck.Require(attempt?.Kind == StageAttemptKind.TimePortal && attempt.stageId == 20001 &&
                attempt.team.SequenceEqual(core.Saved().team) && core.Saved().energy == before.energy,
                "Portal entry did not commit the party or changed campaign energy.");
            if (core.checkMode == "portal-enter") yield break;
            yield return PlayIslandFight(false,20001);
            CampaignPlayerCheck.Require(!CampaignProgress.Pending(core.Saved()) && (core.Saved().portalIslands?.Count ?? 0) == 0
                && core.Saved().GetItemCount(169) == 0, "Defeat granted a win or consumed today's reward.");
            CampaignPlayerCheck.Click("Retry"); yield return CampaignPlayerCheck.AwaitButton("StartBattle");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("StartBattle"),"Defeated party could not retry.");
        }

        internal IEnumerator PlayIslandFight(bool expectWin, int islandId)
        {
            var team = core.Saved().team;
            bool sawWaveThree = false;
            float deadline = Time.realtimeSinceStartup+120;
            Time.timeScale = 5;
            try
            {
                while (!CampaignPlayerCheck.ButtonNamed("Campaign") && Time.realtimeSinceStartup < deadline)
                {
                    var wave = GameObject.Find("Wave");
                    if (!sawWaveThree && wave && wave.GetComponent<Text>().text == "Волна 3 / 3")
                    {
                        sawWaveThree = true;
                        core.Capture("time-portal-"+islandId+"-wave3.png");
                    }
                    foreach (var id in team) if (CampaignPlayerCheck.ButtonNamed("Ultimate"+id)) CampaignPlayerCheck.Click("Ultimate"+id);
                    yield return null;
                }
            }
            finally { Time.timeScale = 1; }
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Campaign") && (expectWin ? sawWaveThree && !CampaignPlayerCheck.ButtonNamed("Retry") : CampaignPlayerCheck.ButtonNamed("Retry")),
                "Unexpected end of the island battle "+islandId);
        }
    }
}
#endif
