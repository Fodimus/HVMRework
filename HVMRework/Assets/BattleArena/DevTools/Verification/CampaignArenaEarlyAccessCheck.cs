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
    internal sealed class CampaignArenaEarlyAccessCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignArenaEarlyAccessCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareArenaEarlyAccess()
        {
            if (File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var source = CampaignCatalog.Load();
            var store = ProfileStores.OpenJourney(core.folder,() => PlayerJourney.Create(source,30, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p =>
            {
                bool below = core.checkMode == "arena-below-access";
                p.teamLevel = below ? 7 : 8;
                p.teamRewardClaimedThrough = p.teamRewardEarnedThrough = p.teamLevel;
                p.introductoryBattleWon = true;
                p.completedStages.AddRange(Enumerable.Range(1,below ? 16 : 3));
                p.Hero(1).equipment = new[] {102};
            });
        }

        internal IEnumerator ArenaEarlyAccessScenario()
        {
            // A profile that passed stage four can reopen directly in Raven's quest journal.
            if (core.checkMode == "arena-below-access")
            {
                yield return CampaignArenaCheck.ArenaWait(() => CampaignPlayerCheck.ButtonNamed("Arena") || CampaignPlayerCheck.ButtonNamed("DailyQuestTab"),15);
                if (CampaignPlayerCheck.ButtonNamed("DailyQuestTab"))
                {
                    CampaignPlayerCheck.Click("Back");
                    yield return CampaignArenaCheck.ArenaWait(() => CampaignPlayerCheck.ButtonNamed("WorldChapter1") || CampaignPlayerCheck.ButtonNamed("Arena"),15);
                    if(CampaignPlayerCheck.ButtonNamed("WorldChapter1")) CampaignPlayerCheck.Click("WorldChapter1");
                }
            }
            yield return CampaignPlayerCheck.AwaitButton("Arena");
            CampaignPlayerCheck.Click("Arena"); yield return null;
            if (core.checkMode == "arena-below-access")
            {
                var entry = GameObject.Find("TrainingCamp")?.transform.Find("EntryLevel")?.GetComponent<Text>();
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("ArenaTrain") && entry != null && entry.text.Contains("8") && core.Saved().completedStages.Contains(16),
                    "Completing stage 16 bypassed the level-eight gate");
                core.Capture("arena-level-seven-locked.png");
                yield break;
            }
            CampaignPlayerCheck.Require(core.Saved().completedStages.SequenceEqual(new[] {1,2,3}) && core.Saved().teamLevel == 8 && CampaignPlayerCheck.ButtonNamed("ArenaTrain"),
                "Arena is unavailable at the original early profile");
            yield return new WaitForEndOfFrame();
            var islandRenderer=GameObject.Find("League0").GetComponent<CanvasRenderer>();
            var firstPose=islandRenderer.GetMesh().vertices;
            core.Capture("arena-cloud-islands.png");
            yield return new WaitForSecondsRealtime(.4f);
            yield return new WaitForEndOfFrame();
            CampaignPlayerCheck.Require(firstPose.Length>100 && !islandRenderer.GetMesh().vertices.SequenceEqual(firstPose),
                "The training island is missing its animated mesh.");
            CampaignPlayerCheck.Click("ArenaIsland1");
            CampaignPlayerCheck.Require(CampaignArenaCheck.ArenaLabel("League","LeagueCard").Contains("Огненный бастион") && CampaignArenaCheck.ArenaLabel("RatingValue","LeagueCard")=="0"
                && CampaignArenaCheck.ArenaLabel("Coins1","LeagueCard")=="30","Neighbouring league did not open its real entry and chest information.");
            CampaignPlayerCheck.Click("LeagueNext");
            CampaignPlayerCheck.Require(CampaignArenaCheck.ArenaLabel("League","LeagueCard").Contains("Долина магии") && CampaignArenaCheck.ArenaLabel("RatingValue","LeagueCard")=="400",
                "Next league did not update its entry requirement.");
            CampaignPlayerCheck.Click("LeaguePrevious");
            CampaignPlayerCheck.Require(CampaignArenaCheck.ArenaLabel("League","LeagueCard").Contains("Огненный бастион"),"Previous did not restore the selected league.");
            yield return new WaitForEndOfFrame();
            core.Capture("arena-league-card.png");
            CampaignPlayerCheck.Click("ArenaLeagueClose"); yield return null;
            CampaignPlayerCheck.Require(!GameObject.Find("ArenaLeagueInfo") && CampaignPlayerCheck.ButtonNamed("ArenaTrain"),"Closing the league card did not restore the map.");
            foreach(var route in new[] { ("Collection","CollectionHero1"), ("Inventory","BagTabEquipment"), ("Quests","DailyQuestTab") })
            {
                CampaignPlayerCheck.Click(route.Item1);
                yield return CampaignPlayerCheck.AwaitButton(route.Item2);
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("ArenaTrain"),"The active window leaked clicks to the arena.");
                CampaignPlayerCheck.Click("Back");
                yield return CampaignPlayerCheck.AwaitButton("ArenaTrain");
            }
            CampaignPlayerCheck.Click("Back"); yield return null;
            CampaignPlayerCheck.Click("Quests"); yield return null;
            CampaignPlayerCheck.Click("DailyQuestTab"); yield return null;
            CampaignPlayerCheck.Require(CampaignDailyQuestCheck.DailyRequirement(11).Contains("0/10"),"Initial Arena objective");
            CampaignPlayerCheck.Click("GoToArenaQuest11"); yield return null;
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("ArenaTrain"),"Journal did not open the eligible training camp");
            int energy = core.Saved().energy;
            int[] team = core.Saved().team;
            CampaignPlayerCheck.Click("ArenaTrain");
            yield return CampaignPlayerCheck.AwaitButton("StartBattle");
            yield return new WaitForEndOfFrame();
            core.Capture("arena-training-squad.png");
            yield return null;
            CampaignPlayerCheck.Click("StartBattle");
            yield return CampaignArenaCheck.ArenaWait(CampaignArenaCheck.HasArenaHud,15);
            CampaignPlayerCheck.Require(CampaignArenaCheck.HasArenaHud() && core.Saved().attempt.stageId == -1 && core.Saved().energy == energy,
                "First training opponent failed to start");
            CampaignPlayerCheck.Require(CampaignArenaCheck.ArenaLabel("PlayerName","EnemyPlayer")=="Мастер Лилия" && CampaignArenaCheck.ArenaLabel("Level","EnemyPlayer")=="8" &&
                CampaignArenaCheck.ArenaLabel("Timer","ClockPanel").Contains(":") && CampaignPlayerCheck.ButtonNamed("ArenaAuto"),
                "Training battle omitted the source opponent, level, clock or auto command.");
            CampaignPlayerCheck.Click("ArenaAuto"); CampaignPlayerCheck.Click("ArenaAuto");
            yield return new WaitForEndOfFrame();
            core.Capture("arena-level-eight-after-stage-three.png");
            Time.timeScale=6;
            float deadline=Time.realtimeSinceStartup+110f;
            while(!CampaignPlayerCheck.ButtonNamed("ArenaReturn") && Time.realtimeSinceStartup<deadline)
            {
                core.CampaignArenaCheck.TryArenaUltimate(team);
                yield return null;
            }
            Time.timeScale=1;
            var saved=core.Saved();
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("ArenaReturn") && saved.lastArenaTrainingResult?.opponentId==1 &&
                !CampaignProgress.Pending(saved) && saved.energy==energy && saved.dailyQuests.arenaBattles==1, "Early training fight did not settle");
            yield return new WaitForEndOfFrame();
            core.Capture("arena-training-receipt.png");
            yield return null;
            CampaignPlayerCheck.Click("ArenaReturn"); yield return null;
            CampaignPlayerCheck.Require(CampaignArenaCheck.ArenaLobbyOpen() && !CampaignPlayerCheck.ButtonNamed("ArenaQueue"), "Ranked access unlocked before five wins");
        }
    }
}
#endif
