using System;
using System.IO;
using BattleArena.Campaign;
using UnityEditor;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Progression.Editor
{
    public static class StageAutoBattleVerification
    {
        [MenuItem("Tools/Battle Arena/Verify single stage autobattle")]
        public static void Run()
        {
            var folder = Path.Combine(Path.GetTempPath(),"ba-stage-autobattle-" + Guid.NewGuid().ToString("N"));
            try
            {
                var catalog = CampaignCatalog.Load();
                var game = ProfileStores.OpenProgress(catalog,folder);
                var second = ProfileStores.OpenProgress(catalog,folder);
                var store = ProfileStores.OpenJourney(folder,() => throw new InvalidOperationException("Missing profile"));
                Require(catalog.TryGetStage(1,out var one),"First stage missing");
                Require(catalog.TryGetStage(2,out var two),"Second stage missing");
                Reject(() => game.StageAutoBattle.RunStageAutoBattle(1,0));
                var attempt = game.Enter(one);
                game.Finish(one,attempt.token,true,3);
                var afterTutorial = game.Profile;
                Require(afterTutorial.CampaignStageStars.BestStageStars(1) == 3 && afterTutorial.GetItemCount(169) == 0 &&
                    game.StageAutoBattle.GetStageAutoBattle(1).CanRun && !game.StageAutoBattle.GetStageAutoBattle(2).CanRun,"Introductory gate");
                var outcome = game.StageAutoBattle.RunStageAutoBattle(1,0);
                Require(outcome.Gold == 292 && outcome.TeamExperience == 3 && outcome.ExperiencePerHero == 0 &&
                    game.Profile.energy == 27 && game.Profile.coins == 1292 && game.Profile.teamExperience == 3 &&
                    game.Profile.Hero(1).experience == 0 && game.Profile.GetItemCount(169) == 1 &&
                    game.Profile.dailyQuests.campaignWins == 2 && game.Profile.autoBattleSequence == 1 &&
                    !CampaignProgress.Pending(game.Profile), "Original guest receipt");
                Reject(() => second.StageAutoBattle.RunStageAutoBattle(1,0));
                Require(store.Load().energy == 27 && store.Load().GetItemCount(169) == 1,"Duplicate receipt");

                attempt = game.Enter(two);
                Reject(() => game.StageAutoBattle.RunStageAutoBattle(1,1));
                game.Finish(two,attempt.token,true,1);
                Require(game.Profile.CampaignStageStars.BestStageStars(2) == 1 && !game.StageAutoBattle.GetStageAutoBattle(2).CanRun,"One star permits skip");
                attempt = game.Enter(two);
                game.Finish(two,attempt.token,true,2);
                Require(game.Profile.CampaignStageStars.BestStageStars(2) == 2 && !game.StageAutoBattle.GetStageAutoBattle(2).CanRun,"Two stars permit skip");
                attempt = game.Enter(two);
                game.Finish(two,attempt.token,true,3);
                attempt = game.Enter(two);
                game.Finish(two,attempt.token,true,1);
                Require(game.Profile.CampaignStageStars.BestStageStars(2) == 3 && game.StageAutoBattle.GetStageAutoBattle(2).CanRun,"Best result was lost");
                game.Select(Array.Empty<int>());
                var before = game.Profile;
                game.StageAutoBattle.RunStageAutoBattle(2,1);
                Require(game.Profile.energy == before.energy - two.EnergyCost && game.Profile.GetItemCount(169) == before.GetItemCount(169) + 1 &&
                    game.Profile.coins == before.coins + 268,"Second episode, empty team and bonus");
                store.Change(p => { p.energy = 0; p.energyUpdatedAt = DateTimeOffset.UtcNow.ToUnixTimeSeconds(); });
                Reject(() => game.StageAutoBattle.RunStageAutoBattle(1,2));
                store.Change(p => { p.energy = 20; p.coins = long.MaxValue - 1; });
                try { game.StageAutoBattle.RunStageAutoBattle(1,2); throw new Exception("Overflow was accepted"); } catch (OverflowException) { }
                var reopened = ProfileStores.OpenProgress(catalog,folder).Profile;
                Require(reopened.energy == 20 && reopened.autoBattleSequence == 2 && reopened.CampaignStageStars.BestStageStars(2) == 3,
                    "Rejected operations altered save");
                store.Change(p => { p.threeStarStages.Remove(2); p.stageGrades = null; });
                Require(!ProfileStores.OpenProgress(catalog,folder).StageAutoBattle.GetStageAutoBattle(2).CanRun,"Unknown legacy score was inferred");
                store.Change(p =>
                {
                    p.completedStages.Add(3);
                    p.threeStarStages.Add(3);
                    p.coins = 3510;
                    p.teamLevel = 4;
                    p.teamExperience = 0;
                    p.teamRewardEarnedThrough = p.teamRewardClaimedThrough = 4;
                    p.items.RemoveAll(row => row.id == 169);
                    p.AddItem(169,5);
                });
                for (int i=0; i<6; i++) game.StageAutoBattle.RunStageAutoBattle(3,2+i);
                var series = ProfileStores.OpenProgress(catalog,folder).Profile;
                Require(series.GetItemCount(169) == 11 && series.coins == 3510 + 6 * 280 && series.energy == 2 &&
                    series.teamLevel == 8 && series.teamExperience == 0 && series.autoBattleSequence == 8,
                    "Six stage-three raids accumulated fractional XP or awarded the wrong wallet");
                Debug.Log("Single stage autobattle passed: original guest reward, empty party, stars, daily win, stale request, overflow and reopen.");
            }
            finally { if (Directory.Exists(folder)) Directory.Delete(folder,true); }
        }

        static void Reject(Action operation)
        {
            try { operation(); } catch (InvalidOperationException) { return; }
            throw new InvalidOperationException("Invalid autobattle was accepted.");
        }

        static void Require(bool assertion,string reason)
        {
            if (!assertion) throw new InvalidOperationException("Stage autobattle: " + reason);
        }
    }
}
