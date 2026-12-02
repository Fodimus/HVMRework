using System;
using System.IO;
using BattleArena.Campaign;
using BattleArena.Progression;
using BattleArena.Portals;
using BattleArena.Infrastructure;

namespace BattleArena.Editor
{
    public static class TimePortalProgressVerification
    {
        public static string Run()
        {
            using var sunday=IslandRules.UseVerificationDay(20786);
            var oldTicket = UnityEngine.JsonUtility.FromJson<StageAttempt>("{\"timePortal\":true,\"stageId\":20001}");
            if (oldTicket.Kind != StageAttemptKind.TimePortal || new StageAttempt().Kind != StageAttemptKind.Campaign)
                throw new Exception("Interrupted portal or legacy campaign could not be identified.");
            var catalog = CampaignCatalog.Load();
            catalog.TryGetTeamLevel(1,out var first);
            string path = Path.Combine(Path.GetTempPath(),"arena-portal-"+Guid.NewGuid().ToString("N"));
            try
            {
                var store = ProfileStores.OpenJourney(path, () => PlayerJourney.Create(catalog,first.MaxEnergy, BattleArena.Infrastructure.ProfileStores.Now));
                var game = ProfileStores.OpenProgress(catalog,path);
                const int well = 20001, mine = 20002;
                var rule = PortalEconomy.For(well);
                Refuses(() => game.TimePortalProgress.EnterTimePortal(well));
                store.Change(p => p.teamLevel = 14);
                var ticket = game.TimePortalProgress.EnterTimePortal(well);
                if (game.TimePortalProgress.EnterTimePortal(well).token != ticket.token) throw new Exception("Duplicate portal entry.");
                Refuses(() => game.TimePortalProgress.EnterTimePortal(mine));
                Refuses(() => game.TimePortalProgress.FinishTimePortal(mine,ticket.token,true));
                Refuses(() => game.TimePortalProgress.FinishTimePortal(well,Guid.NewGuid().ToString("N"),true));
                game = ProfileStores.OpenProgress(catalog,path);
                using (IslandRules.UseVerificationDay(20787))
                {
                    if (game.TimePortalProgress.EnterTimePortal(well).token!=ticket.token) throw new Exception("Midnight lost the active ticket.");
                    game.TimePortalProgress.FinishTimePortal(well,ticket.token,true);
                    Refuses(()=>game.TimePortalProgress.FinishTimePortal(well,ticket.token,true));
                    if (global::BattleArena.Progression.TimePortalProgress.RemainingPortalWins(game.Profile,rule,BattleArena.Portals.IslandRules.DayAt(BattleArena.Infrastructure.ProfileStores.Now))!=rule.DailyWins)
                        throw new Exception("Sunday's attempt consumed Monday's limit.");
                    for(int i=0;i<2;i++) {var next=game.TimePortalProgress.EnterTimePortal(well);game.TimePortalProgress.FinishTimePortal(well,next.token,true);}
                    Refuses(()=>game.TimePortalProgress.EnterTimePortal(well));
                    Refuses(()=>game.TimePortalProgress.EnterTimePortal(mine));
                }
                var p=game.Profile;
                if(p.GetItemCount(169)<30 || p.GetItemCount(169)>36 || p.GetItemCount(218)<6 || p.GetItemCount(218)>12 ||
                    p.portalIslands.Count!=1 || p.portalIslands[0].totalWins!=3 || p.completedStages.Count!=0 || CampaignProgress.Pending(p))
                    throw new Exception("Wrong native well settlement.");
                return "TimePortalProgress OK";
            }
            finally { if (Directory.Exists(path)) Directory.Delete(path,true); }
        }

        static void Refuses(Action action)
        {
            try { action(); }
            catch (InvalidOperationException) { return; }
            throw new Exception("The portal accepted an invalid transaction.");
        }
    }
}
