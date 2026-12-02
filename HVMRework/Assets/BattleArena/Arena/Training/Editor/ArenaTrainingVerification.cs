using System;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEditor;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Arena.Training.Editor
{
    public static class ArenaTrainingVerification
    {
        [MenuItem("Tools/Battle Arena/Verify arena training progress")]
        public static void Run()
        {
            string directory = Path.Combine(Path.GetTempPath(), "battle-arena-training-" + Guid.NewGuid().ToString("N"));
            try
            {
                var catalog = ArenaTrainingCatalog.Load();
                var campaign = CampaignCatalog.Load();
                var service = ProfileStores.OpenProgress(campaign, directory);
                var store = ProfileStores.OpenJourney(directory, () => throw new InvalidOperationException("Lost test profile"));
                var initial = service.ArenaTrainingProgress.GetArenaTraining();
                Require(initial.RequiredTeamLevel == 8 && catalog.RequiredStageId == 16 && catalog.TimeoutSeconds == 180 &&
                    !initial.IsAccessible, "fresh access and training clock");
                Require(catalog.Opponents.Count == 5 && catalog.Opponents.All(o => o.Heroes.Length == 5) &&
                    catalog.Opponents.First().DisplayName == "Мастер Лилия" &&
                    catalog.Opponents.First().Heroes.Select(h => h.UnitId).SequenceEqual(new[] { 29, 18, 35, 28, 10 }), "rosters");
                Reject(() => service.ArenaTrainingProgress.EnterArenaTraining(1));
                store.Change(p => { p.teamLevel = 7; p.completedStages.Add(16); });
                Reject(() => service.ArenaTrainingProgress.EnterArenaTraining(1));
                store.Change(p => { p.teamLevel = 8; p.completedStages.Clear(); p.completedStages.AddRange(new[] {1,2,3}); });
                var player = store.Load();
                long gold = player.coins, gems = player.gems, experience = player.teamExperience;
                int energy = player.energy;
                Reject(() => service.ArenaTrainingProgress.EnterArenaTraining(2));
                var first = service.ArenaTrainingProgress.EnterArenaTraining(1);
                var reopened = ProfileStores.OpenProgress(campaign, directory);
                Require(reopened.ArenaTrainingProgress.GetArenaTraining().PendingOpponent?.Id == 1 && reopened.ArenaTrainingProgress.EnterArenaTraining(1).token == first.token, "resume");
                var trainingStage = new CampaignStage { Id = first.stageId };
                Reject(() => reopened.Enter(trainingStage));
                Reject(() => reopened.Finish(trainingStage, first.token, true));
                Require(reopened.ArenaTrainingProgress.GetArenaTraining().PendingOpponent?.Id == 1, "campaign API consumed a training token");
                Require(campaign.TryGetStage(1, out var stage), "missing campaign stage");
                Reject(() => reopened.Enter(stage));
                Reject(() => reopened.ArenaTrainingProgress.FinishArenaTraining("different-token", true));
                Require(!reopened.ArenaTrainingProgress.FinishArenaTraining(first.token, false).Victory, "loss");
                Require(!reopened.ArenaTrainingProgress.FinishArenaTraining(first.token, true).Victory && reopened.ArenaTrainingProgress.GetArenaTraining().Wins == 0 &&
                    reopened.Profile.dailyQuests.arenaBattles == 1, "loss replay or daily objective");
                string firstWin = null;
                for (int i = 1; i <= 5; i++)
                {
                    var next = service.ArenaTrainingProgress.EnterArenaTraining(i);
                    if (i == 1) firstWin = next.token;
                    var result = reopened.ArenaTrainingProgress.FinishArenaTraining(next.token, true);
                    Require(result.OpponentId == i && result.Wins == i && result.Completed == (i == 5), "win " + i);
                    Require(service.ArenaTrainingProgress.FinishArenaTraining(next.token, true).Wins == i, "duplicate " + i);
                }
                var final = ProfileStores.OpenProgress(campaign, directory);
                Require(final.ArenaTrainingProgress.GetArenaTraining().NextOpponent == null && final.ArenaTrainingProgress.GetArenaTraining().Completed, "five wins persisted");
                Require(final.ArenaTrainingProgress.FinishArenaTraining(firstWin, true).Wins == 5 && final.Profile.dailyQuests.arenaBattles == 6,
                    "old win retry or arena daily progress");
                Reject(() => final.ArenaTrainingProgress.EnterArenaTraining(1));
                var after = final.Profile;
                Require(after.coins == gold && after.gems == gems && after.energy == energy && after.teamExperience == experience &&
                    after.completedStages.SequenceEqual(new[] {1,2,3}) && after.items.Count == 0, "campaign balances or stage progress changed");
                Debug.Log("Arena training passed: five squads, gates, loss, restart, shared battle lock and five unique victories.");
            }
            finally { if (Directory.Exists(directory)) Directory.Delete(directory, true); }
        }

        private static void Require(bool ok, string info)
        {
            if (!ok) throw new InvalidOperationException("Training verification failed: " + info);
        }

        private static void Reject(Action action)
        {
            try { action(); }
            catch (InvalidOperationException) { return; }
            throw new InvalidOperationException("Unexpectedly accepted a training transition.");
        }
    }
}
