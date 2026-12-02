using System;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Guardians;
using BattleArena.Progression;
using BattleArena.Infrastructure;

namespace BattleArena.Editor
{
    public static class GuardianIslandVerification
    {
        public static string Run()
        {
            var catalog = GuardianIslandCatalog.Load();
            var bossIds = new[] {152,148,150,149,151};
            var hp = new[] {2.8f,3.5f,20f,3.5f,1.75f};
            var hardLevels = new[] {236,236,236,232,178};
            Check(catalog.RequiredTeamLevel == 55 && catalog.Islands.Count == 5,"map and gate");
            for (int i = 0; i < bossIds.Length; i++)
            {
                var place = catalog.Islands[i];
                Check(place.Battles.Length == 2 && place.NodeId == 20006+i && place.Battles[1].Id == 95006+i,"stage IDs");
                foreach (var stage in place.Battles)
                {
                    var enemy = stage.Waves.Single().Enemies.Single();
                    Check(enemy.Slot == 1 && enemy.IsBoss && enemy.UnitId == bossIds[i] && enemy.StartingEnergy == 0,"guardian placement");
                }
                var low = place.Battles[0].Waves[0].Enemies[0];
                var high = place.Battles[1].Waves[0].Enemies[0];
                Check(low.Level == 65 && low.Stars == 5 && Math.Abs(low.HealthMultiplier-hp[i]) < .001 &&
                    high.Level == hardLevels[i] && high.Stars == 6,"guardian strength");
            }

            var campaign = CampaignCatalog.Load();
            string path = Path.Combine(Path.GetTempPath(),"ba-guardian-validation-"+Guid.NewGuid().ToString("N"));
            var store = ProfileStores.OpenJourney(path,() => PlayerJourney.Create(campaign,30, BattleArena.Infrastructure.ProfileStores.Now));
            try
            {
                store.Change(p => { p.teamLevel=54; p.energy=30; });
                var game = ProfileStores.OpenProgress(campaign,path);
                Refuses(() => game.GuardianIslandProgress.EnterGuardian(20006));
                store.Change(p => p.teamLevel=55);
                Refuses(() => game.GuardianIslandProgress.EnterGuardian(95006));
                Refuses(() => game.GuardianIslandProgress.EnterGuardian(24006));
                var token = game.GuardianIslandProgress.EnterGuardian(20006).token;
                Check(game.GuardianIslandProgress.EnterGuardian(20006).token == token && game.Profile.energy == 30,"idempotent start");
                Refuses(() => game.GuardianIslandProgress.EnterGuardian(20007));
                Refuses(() => game.GuardianIslandProgress.FinishGuardian(95006,token,true));
                Refuses(() => game.GuardianIslandProgress.FinishGuardian(20006,"unrelated",true));
                var resumed = ProfileStores.OpenProgress(campaign,path);
                Check(resumed.GuardianIslandProgress.EnterGuardian(20006).token == token && resumed.GuardianIslandProgress.FinishGuardian(20006,token,false) == 0 &&
                    !global::BattleArena.Progression.GuardianIslandProgress.CanEnterGuardian(resumed.Profile,95006),"loss and resume");
                long starting = resumed.Profile.coins;
                string first = resumed.GuardianIslandProgress.EnterGuardian(20006).token;
                Check(resumed.GuardianIslandProgress.FinishGuardian(20006,first,true) == 5000,"first win");
                Refuses(() => game.GuardianIslandProgress.FinishGuardian(20006,first,true));
                Check(global::BattleArena.Progression.GuardianIslandProgress.CanEnterGuardian(resumed.Profile,95006) &&
                    !global::BattleArena.Progression.GuardianIslandProgress.CanEnterGuardian(resumed.Profile,95007),"individual unlock");
                string repeat = game.GuardianIslandProgress.EnterGuardian(20006).token;
                Check(game.GuardianIslandProgress.FinishGuardian(20006,repeat,true) == 0,"repeat payout");
                string hard = resumed.GuardianIslandProgress.EnterGuardian(95006).token;
                store.Change(p => p.coins=long.MaxValue);
                try { resumed.GuardianIslandProgress.FinishGuardian(95006,hard,true); throw new Exception("Gold overflow was accepted."); }
                catch (OverflowException) { }
                var preserved = store.Load();
                Check(preserved.attempt.token == hard && preserved.GuardianIslandProgressComponent.GuardianWinCount(95006)==0,"overflow rollback");
                store.Change(p => p.coins=starting+5000);
                Check(resumed.GuardianIslandProgress.FinishGuardian(95006,hard,true)==20000,"advanced first win");
                var final = ProfileStores.OpenProgress(campaign,path).Profile;
                Check(final.coins==starting+25000 && final.GuardianIslandProgressComponent.GuardianWinCount(20006)==2 && final.GuardianIslandProgressComponent.GuardianWinCount(95006)==1 &&
                    final.completedStages.Count==0 && final.energy==30 && !CampaignProgress.Pending(final),"persistent payout and wallet");
            }
            finally { if (Directory.Exists(path)) Directory.Delete(path,true); }
            return "guardian-island-ok";
        }

        static void Refuses(Action action)
        {
            try { action(); } catch (InvalidOperationException) { return; }
            throw new Exception("Guardian request unexpectedly succeeded.");
        }
        static void Check(bool condition,string item) { if (!condition) throw new Exception("Guardian Island: " + item); }
    }
}
