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
        void PrepareArenaEarlyAccess()
        {
            if (File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            var source = CampaignCatalog.Load();
            var store = ProfileStores.OpenJourney(folder,() => PlayerJourney.Create(source,30, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p =>
            {
                bool below = checkMode == "arena-below-access";
                p.teamLevel = below ? 7 : 8;
                p.teamRewardClaimedThrough = p.teamRewardEarnedThrough = p.teamLevel;
                p.introductoryBattleWon = true;
                p.completedStages.AddRange(Enumerable.Range(1,below ? 16 : 3));
                p.Hero(1).equipment = new[] {102};
            });
        }

        IEnumerator ArenaEarlyAccessScenario()
        {
            // A profile that passed stage four can reopen directly in Raven's quest journal.
            if (checkMode == "arena-below-access")
            {
                yield return ArenaWait(() => ButtonNamed("Arena") || ButtonNamed("DailyQuestTab"),15);
                if (ButtonNamed("DailyQuestTab"))
                {
                    Click("Back");
                    yield return ArenaWait(() => ButtonNamed("WorldChapter1") || ButtonNamed("Arena"),15);
                    if(ButtonNamed("WorldChapter1")) Click("WorldChapter1");
                }
            }
            yield return AwaitButton("Arena");
            Click("Arena"); yield return null;
            if (checkMode == "arena-below-access")
            {
                var entry = GameObject.Find("TrainingCamp")?.transform.Find("EntryLevel")?.GetComponent<Text>();
                Require(!ButtonNamed("ArenaTrain") && entry != null && entry.text.Contains("8") && Saved().completedStages.Contains(16),
                    "Completing stage 16 bypassed the level-eight gate");
                Capture("arena-level-seven-locked.png");
                yield break;
            }
            Require(Saved().completedStages.SequenceEqual(new[] {1,2,3}) && Saved().teamLevel == 8 && ButtonNamed("ArenaTrain"),
                "Arena is unavailable at the original early profile");
            yield return new WaitForEndOfFrame();
            var islandRenderer=GameObject.Find("League0").GetComponent<CanvasRenderer>();
            var firstPose=islandRenderer.GetMesh().vertices;
            Capture("arena-cloud-islands.png");
            yield return new WaitForSecondsRealtime(.4f);
            yield return new WaitForEndOfFrame();
            Require(firstPose.Length>100 && !islandRenderer.GetMesh().vertices.SequenceEqual(firstPose),
                "The training island is missing its animated mesh.");
            Click("ArenaIsland1");
            Require(ArenaLabel("League","LeagueCard").Contains("Огненный бастион") && ArenaLabel("RatingValue","LeagueCard")=="0"
                && ArenaLabel("Coins1","LeagueCard")=="30","Neighbouring league did not open its real entry and chest information.");
            Click("LeagueNext");
            Require(ArenaLabel("League","LeagueCard").Contains("Долина магии") && ArenaLabel("RatingValue","LeagueCard")=="400",
                "Next league did not update its entry requirement.");
            Click("LeaguePrevious");
            Require(ArenaLabel("League","LeagueCard").Contains("Огненный бастион"),"Previous did not restore the selected league.");
            yield return new WaitForEndOfFrame();
            Capture("arena-league-card.png");
            Click("ArenaLeagueClose"); yield return null;
            Require(!GameObject.Find("ArenaLeagueInfo") && ButtonNamed("ArenaTrain"),"Closing the league card did not restore the map.");
            foreach(var route in new[] { ("Collection","CollectionHero1"), ("Inventory","BagTabEquipment"), ("Quests","DailyQuestTab") })
            {
                Click(route.Item1);
                yield return AwaitButton(route.Item2);
                Require(!ButtonNamed("ArenaTrain"),"The active window leaked clicks to the arena.");
                Click("Back");
                yield return AwaitButton("ArenaTrain");
            }
            Click("Back"); yield return null;
            Click("Quests"); yield return null;
            Click("DailyQuestTab"); yield return null;
            Require(DailyRequirement(11).Contains("0/10"),"Initial Arena objective");
            Click("GoToArenaQuest11"); yield return null;
            Require(ButtonNamed("ArenaTrain"),"Journal did not open the eligible training camp");
            int energy = Saved().energy;
            int[] team = Saved().team;
            Click("ArenaTrain");
            yield return AwaitButton("StartBattle");
            yield return new WaitForEndOfFrame();
            Capture("arena-training-squad.png");
            yield return null;
            Click("StartBattle");
            yield return ArenaWait(HasArenaHud,15);
            Require(HasArenaHud() && Saved().attempt.stageId == -1 && Saved().energy == energy,
                "First training opponent failed to start");
            Require(ArenaLabel("PlayerName","EnemyPlayer")=="Мастер Лилия" && ArenaLabel("Level","EnemyPlayer")=="8" &&
                ArenaLabel("Timer","ClockPanel").Contains(":") && ButtonNamed("ArenaAuto"),
                "Training battle omitted the source opponent, level, clock or auto command.");
            Click("ArenaAuto"); Click("ArenaAuto");
            yield return new WaitForEndOfFrame();
            Capture("arena-level-eight-after-stage-three.png");
            Time.timeScale=6;
            float deadline=Time.realtimeSinceStartup+110f;
            while(!ButtonNamed("ArenaReturn") && Time.realtimeSinceStartup<deadline)
            {
                TryArenaUltimate(team);
                yield return null;
            }
            Time.timeScale=1;
            var saved=Saved();
            Require(ButtonNamed("ArenaReturn") && saved.lastArenaTrainingResult?.opponentId==1 &&
                !CampaignProgress.Pending(saved) && saved.energy==energy && saved.dailyQuests.arenaBattles==1, "Early training fight did not settle");
            yield return new WaitForEndOfFrame();
            Capture("arena-training-receipt.png");
            yield return null;
            Click("ArenaReturn"); yield return null;
            Require(ArenaLobbyOpen() && !ButtonNamed("ArenaQueue"), "Ranked access unlocked before five wins");
        }
    }
}
#endif
