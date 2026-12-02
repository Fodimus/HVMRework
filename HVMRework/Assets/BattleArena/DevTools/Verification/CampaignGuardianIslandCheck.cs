#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignGuardianIslandCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignGuardianIslandCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareGuardianCheck()
        {
            if (File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var catalog = CampaignCatalog.Load();
            var store = ProfileStores.OpenJourney(core.folder,() => PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p =>
            {
                bool locked = core.checkMode == "guardian-island-locked";
                p.coins=1000;
                p.teamLevel = locked ? 54 : 290;
                p.teamRewardEarnedThrough = p.teamRewardClaimedThrough = p.teamLevel;
                if (locked) return;
                foreach (int id in new[] {4,593})
                    if (p.Hero(id) == null) p.heroes.Add(new HeroProgress {unitId=id});
                foreach (var hero in p.heroes) { hero.level=290; hero.stars=9; hero.rank=12; }
                p.SetTeam(new[] {1,2,45,4,593});
            });
        }

        internal IEnumerator GuardianScenario()
        {
            bool resume = core.checkMode == "guardian-island-resume";
            var initial = core.Saved();
            if (!resume)
            {
                yield return CampaignPlayerCheck.AwaitButton("Activities"); CampaignPlayerCheck.Click("Activities");
                yield return CampaignPlayerCheck.AwaitButton("GuardianIsland"); CampaignPlayerCheck.Click("GuardianIsland");
                yield return CampaignArenaCheck.ArenaWait(() => GameObject.Find("GuardianHub"),15);
                foreach (int id in new[] {20006,20007,20008,20009,20010})
                    CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("GuardianSelect" + id),"Missing guardian island " + id);
                if (core.checkMode == "guardian-island-locked")
                {
                    CampaignPlayerCheck.Require(initial.teamLevel == 54 && !CampaignPlayerCheck.ButtonNamed("GuardianSquad20006"),"Team level gate");
                    core.Capture("guardians-locked.png"); yield break;
                }
                if (core.checkMode == "guardian-island-restore")
                {
                    CampaignPlayerCheck.Require(initial.GuardianIslandProgressComponent.GuardianWinCount(20006) == 2 && initial.GuardianIslandProgressComponent.GuardianWinCount(95006) == 1 &&
                        initial.coins == 26000 && !CampaignProgress.Pending(initial) && CampaignPlayerCheck.ButtonNamed("GuardianSquad95006"),
                        "Guardian winnings did not survive restart");
                    core.Capture("guardians-restored.png"); yield break;
                }
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("GuardianSquad20006") && !CampaignPlayerCheck.ButtonNamed("GuardianSquad95006"),"Wrong initial difficulty");
                CampaignPlayerCheck.Click("GuardianSelect20010"); yield return CampaignPlayerCheck.AwaitButton("GuardianSquad20010");
                CampaignPlayerCheck.Click("GuardianSelect20006"); yield return CampaignPlayerCheck.AwaitButton("GuardianSquad20006");
                core.Capture("guardians-island.png");
            }
            var ids = resume || core.checkMode == "guardian-island-enter" ? new[] {20006} : new[] {20006,95006,20006};
            foreach (int id in ids)
            {
                var before = core.Saved();
                if (!resume)
                {
                    yield return CampaignPlayerCheck.AwaitButton("GuardianSquad"+id); CampaignPlayerCheck.Click("GuardianSquad"+id);
                    yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
                }
                yield return CampaignArenaCheck.ArenaWait(() => GameObject.Find("Enemy0"),15);
                var entered = core.Saved();
                CampaignPlayerCheck.Require(entered.attempt?.Kind == StageAttemptKind.GuardianIsland && entered.attempt.stageId == id &&
                    entered.attempt.team.SequenceEqual(initial.team) && entered.attempt.energyPaid == 0 &&
                    (!resume || entered.attempt.token == initial.attempt.token),"Guardian ticket was not retained");
                if (core.checkMode == "guardian-island-enter") { core.Capture("guardians-pending.png"); yield break; }
                float deadline = Time.realtimeSinceStartup + 130;
                Time.timeScale = 5;
                try
                {
                    while (!CampaignPlayerCheck.ButtonNamed("Campaign") && Time.realtimeSinceStartup < deadline)
                    {
                        foreach (int hero in initial.team) if (CampaignPlayerCheck.ButtonNamed("Ultimate"+hero)) CampaignPlayerCheck.Click("Ultimate"+hero);
                        yield return null;
                    }
                }
                finally { Time.timeScale = 1; }
                var after = core.Saved();
                long gold = before.GuardianIslandProgressComponent.GuardianWinCount(id) > 0 ? 0 : id == 20006 ? 5000 : 20000;
                CampaignPlayerCheck.Require(!CampaignProgress.Pending(after) && CampaignPlayerCheck.ButtonNamed("Campaign") && after.coins == before.coins + gold &&
                    after.GuardianIslandProgressComponent.GuardianWinCount(id) == before.GuardianIslandProgressComponent.GuardianWinCount(id) + 1 && after.completedStages.Count == 0,
                    "Incorrect guardian settlement for " + id);
                if (gold > 0) core.Capture("guardians-" + id + "-win.png");
                CampaignPlayerCheck.Click("Campaign"); yield return CampaignPlayerCheck.AwaitButton("GuardianSquad20006");
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("GuardianSquad95006"),"Advanced guardian did not unlock");
            }
        }
    }
}
#endif
