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
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareGuardianCheck()
        {
            if (File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            var catalog = CampaignCatalog.Load();
            var store = ProfileStores.OpenJourney(folder,() => PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p =>
            {
                bool locked = checkMode == "guardian-island-locked";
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

        IEnumerator GuardianScenario()
        {
            bool resume = checkMode == "guardian-island-resume";
            var initial = Saved();
            if (!resume)
            {
                yield return AwaitButton("Activities"); Click("Activities");
                yield return AwaitButton("GuardianIsland"); Click("GuardianIsland");
                yield return ArenaWait(() => GameObject.Find("GuardianHub"),15);
                foreach (int id in new[] {20006,20007,20008,20009,20010})
                    Require(ButtonNamed("GuardianSelect" + id),"Missing guardian island " + id);
                if (checkMode == "guardian-island-locked")
                {
                    Require(initial.teamLevel == 54 && !ButtonNamed("GuardianSquad20006"),"Team level gate");
                    Capture("guardians-locked.png"); yield break;
                }
                if (checkMode == "guardian-island-restore")
                {
                    Require(initial.GuardianWinCount(20006) == 2 && initial.GuardianWinCount(95006) == 1 &&
                        initial.coins == 26000 && !CampaignProgress.Pending(initial) && ButtonNamed("GuardianSquad95006"),
                        "Guardian winnings did not survive restart");
                    Capture("guardians-restored.png"); yield break;
                }
                Require(ButtonNamed("GuardianSquad20006") && !ButtonNamed("GuardianSquad95006"),"Wrong initial difficulty");
                Click("GuardianSelect20010"); yield return AwaitButton("GuardianSquad20010");
                Click("GuardianSelect20006"); yield return AwaitButton("GuardianSquad20006");
                Capture("guardians-island.png");
            }
            var ids = resume || checkMode == "guardian-island-enter" ? new[] {20006} : new[] {20006,95006,20006};
            foreach (int id in ids)
            {
                var before = Saved();
                if (!resume)
                {
                    yield return AwaitButton("GuardianSquad"+id); Click("GuardianSquad"+id);
                    yield return AwaitButton("StartBattle"); Click("StartBattle");
                }
                yield return ArenaWait(() => GameObject.Find("Enemy0"),15);
                var entered = Saved();
                Require(entered.attempt?.Kind == StageAttemptKind.GuardianIsland && entered.attempt.stageId == id &&
                    entered.attempt.team.SequenceEqual(initial.team) && entered.attempt.energyPaid == 0 &&
                    (!resume || entered.attempt.token == initial.attempt.token),"Guardian ticket was not retained");
                if (checkMode == "guardian-island-enter") { Capture("guardians-pending.png"); yield break; }
                float deadline = Time.realtimeSinceStartup + 130;
                Time.timeScale = 5;
                try
                {
                    while (!ButtonNamed("Campaign") && Time.realtimeSinceStartup < deadline)
                    {
                        foreach (int hero in initial.team) if (ButtonNamed("Ultimate"+hero)) Click("Ultimate"+hero);
                        yield return null;
                    }
                }
                finally { Time.timeScale = 1; }
                var after = Saved();
                long gold = before.GuardianWinCount(id) > 0 ? 0 : id == 20006 ? 5000 : 20000;
                Require(!CampaignProgress.Pending(after) && ButtonNamed("Campaign") && after.coins == before.coins + gold &&
                    after.GuardianWinCount(id) == before.GuardianWinCount(id) + 1 && after.completedStages.Count == 0,
                    "Incorrect guardian settlement for " + id);
                if (gold > 0) Capture("guardians-" + id + "-win.png");
                Click("Campaign"); yield return AwaitButton("GuardianSquad20006");
                Require(ButtonNamed("GuardianSquad95006"),"Advanced guardian did not unlock");
            }
        }
    }
}
#endif
