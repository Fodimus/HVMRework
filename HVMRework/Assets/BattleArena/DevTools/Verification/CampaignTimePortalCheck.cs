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
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareTimePortalCheck()
        {
            if (File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            var catalog = CampaignCatalog.Load();
            catalog.TryGetTeamLevel(1,out var first);
            var store = ProfileStores.OpenJourney(folder, () => PlayerJourney.Create(catalog,first.MaxEnergy, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p =>
            {
                p.teamLevel = checkMode == "portal-loss" ? 14 : 61;
                if (checkMode == "portal-loss") { p.SetTeam(new[]{p.heroes.Last().unitId}); return; }
                foreach (var id in new[] {4,39})
                    if (p.Hero(id) == null) p.heroes.Add(new HeroProgress { unitId = id });
                foreach (var hero in p.heroes) { hero.level = 60; hero.rank = 4; hero.stars = 3; }
                p.SetTeam(new[] {1,2,45,4,39});
            });
        }

        IEnumerator TimePortalScenario()
        {
            yield return null;
            var before = Saved();
            if (checkMode == "portal-resume")
            {
                Require(before.attempt?.Kind == StageAttemptKind.TimePortal && before.attempt.stageId == 20001,
                    "A pending well attempt must survive the process exit.");
                yield return PlayIslandFight(true,20001);
                var first = Saved();
                Require(first.GetItemCount(169)>=10 && first.GetItemCount(169)<=12 && first.GetItemCount(218)>=2 && first.GetItemCount(218)<=4 && first.portalIslands.Single().winsToday == 1,
                    "Well victory failed to credit both potion drops and one win.");
                Click("Campaign"); yield return AwaitButton("PortalSquad20002");
                Click("PortalSquad20002"); yield return AwaitButton("StartBattle");
                Click("StartBattle"); yield return PlayIslandFight(true,20002);
                Require(Saved().GetItemCount(371)>=4 && Saved().GetItemCount(371)<=5,"Mines failed to credit a bronze ingot.");
                yield break;
            }
            yield return AwaitButton("Activities"); Click("Activities"); yield return AwaitButton("TimePortal");
            Click("TimePortal"); yield return null;
            Require(GameObject.Find("Island20001") && GameObject.Find("Island20002"), "Missing island cards.");
            if (checkMode == "portal-locked")
            {
                Require(!ButtonNamed("PortalSquad20001") && !ButtonNamed("PortalSquad20002") &&
                    GameObject.Find("PortalAccess").GetComponent<Text>().text.Contains("14"),"Island level gate.");
                yield break;
            }
            if (checkMode == "portal-restore")
            {
                Require(!CampaignProgress.Pending(before) && before.portalIslands.Count == 2 &&
                    before.portalIslands.All(i => i.totalWins == 1) && before.GetItemCount(169)>=10 && before.GetItemCount(169)<=12 &&
                    before.GetItemCount(371)>=4 && before.GetItemCount(371)<=5 && before.completedStages.Count == 0,
                    "The two island receipts must persist independently of the campaign.");
                Capture("time-portal-rewards.png");
                Click("Back"); yield return AwaitButton("TimePortal"); Click("Back");
                yield return AwaitButton("Inventory"); Click("Inventory");
                yield return AwaitButton("OpenBag"); Click("OpenBag");
                yield return AwaitButton("BagStack371"); Click("BagStack371");
                yield return AwaitButton("BagSell"); Click("BagSell");
                yield return AwaitButton("ConfirmSale"); Click("ConfirmSale"); yield return null;
                Require(Saved().GetItemCount(371)==before.GetItemCount(371)-1 && Saved().coins==before.coins+6500,
                    "The island ingot could not be exchanged for its catalogue value.");
                Click("Back"); yield return AwaitButton("Experience"); Click("Experience");
                yield return AwaitButton("UsePotion169"); Click("UsePotion169"); yield return null;
                Require(Saved().GetItemCount(169)==before.GetItemCount(169)-1 && Saved().Hero(1).experience > before.Hero(1).experience,
                    "The island potion did not grant hero experience.");
                yield break;
            }
            Capture("time-portal-islands.png");
            Click("PortalSquad20001"); yield return AwaitButton("StartBattle");
            if (checkMode == "portal-enter")
            {
                var roster = Saved().team;
                Click("Hero"+roster.Last()); yield return null;
                Require(Saved().team.Length == roster.Length-1, "Portal squad did not remove a hero.");
                Click("Hero"+roster.Last()); yield return null;
            }
            Click("StartBattle"); yield return null;
            var attempt = Saved().attempt;
            Require(attempt?.Kind == StageAttemptKind.TimePortal && attempt.stageId == 20001 &&
                attempt.team.SequenceEqual(Saved().team) && Saved().energy == before.energy,
                "Portal entry did not commit the party or changed campaign energy.");
            if (checkMode == "portal-enter") yield break;
            yield return PlayIslandFight(false,20001);
            Require(!CampaignProgress.Pending(Saved()) && (Saved().portalIslands?.Count ?? 0) == 0
                && Saved().GetItemCount(169) == 0, "Defeat granted a win or consumed today's reward.");
            Click("Retry"); yield return AwaitButton("StartBattle");
            Require(ButtonNamed("StartBattle"),"Defeated party could not retry.");
        }

        IEnumerator PlayIslandFight(bool expectWin, int islandId)
        {
            var team = Saved().team;
            bool sawWaveThree = false;
            float deadline = Time.realtimeSinceStartup+120;
            Time.timeScale = 5;
            try
            {
                while (!ButtonNamed("Campaign") && Time.realtimeSinceStartup < deadline)
                {
                    var wave = GameObject.Find("Wave");
                    if (!sawWaveThree && wave && wave.GetComponent<Text>().text == "Волна 3 / 3")
                    {
                        sawWaveThree = true;
                        Capture("time-portal-"+islandId+"-wave3.png");
                    }
                    foreach (var id in team) if (ButtonNamed("Ultimate"+id)) Click("Ultimate"+id);
                    yield return null;
                }
            }
            finally { Time.timeScale = 1; }
            Require(ButtonNamed("Campaign") && (expectWin ? sawWaveThree && !ButtonNamed("Retry") : ButtonNamed("Retry")),
                "Unexpected end of the island battle "+islandId);
        }
    }
}
#endif
