using System;
using System.IO;
using System.Linq;
using BattleArena.BossRaids;
using BattleArena.Campaign;
using BattleArena.Progression;
using BattleArena.Infrastructure;

namespace BattleArena.Editor
{
    public static class BossRaidProgressVerification
    {
        public static string Run()
        {
            var path = Path.Combine(Path.GetTempPath(),"arena-boss-raid-" + Guid.NewGuid().ToString("N"));
            var c = CampaignCatalog.Load();
            var raids = BossRaidCatalog.Load();
            try
            {
                if (raids.RequiredTeamLevel != 35 || raids.Stages.Count != 2 || !raids.TryGetStage(1001,out var raid) ||
                    !c.TryGetStage(1001,out var campaign) || raid.Battle.Waves[0].Enemies.Last().UnitId != 5033 ||
                    raid.Battle.Waves.Length != 1 || campaign.Waves.Length != 3) throw new Exception("Overlapping stage catalogs.");
                var storage = ProfileStores.OpenJourney(path, () => PlayerJourney.Create(c, 30, BattleArena.Infrastructure.ProfileStores.Now));
                var game = ProfileStores.OpenProgress(c,path);
                Reject(() => game.BossRaidProgress.EnterBossRaid(1001));
                storage.Change(p => { p.teamLevel=35; p.energy=19; });
                Reject(() => game.BossRaidProgress.EnterBossRaid(1001));
                storage.Change(p => { p.teamLevel=35; p.energy=120; });
                Reject(() => game.BossRaidProgress.EnterBossRaid(1002));
                var ticket = game.BossRaidProgress.EnterBossRaid(1001);
                if (game.Profile.energy != 100 || !ticket.IsBossRaid || game.BossRaidProgress.EnterBossRaid(1001).token != ticket.token ||
                    game.Profile.energy != 100) throw new Exception("Duplicate boss entry charged energy.");
                Reject(() => game.Enter(campaign));
                Reject(() => game.Finish(campaign,ticket.token,true));
                Reject(() => game.TimePortalProgress.EnterTimePortal(20001));
                Reject(() => game.BossRaidProgress.FinishBossRaid(1002,ticket.token,true));
                Reject(() => game.BossRaidProgress.FinishBossRaid(1001,Guid.NewGuid().ToString("N"),true));
                game = ProfileStores.OpenProgress(c,path);
                long gold = game.Profile.coins;
                game.BossRaidProgress.FinishBossRaid(1001,ticket.token,false);
                if (game.Profile.energy!=100 || game.Profile.coins!=gold || game.Profile.BossRaidProgressComponent.BossRaidWinCount(1001)!=0 ||
                    game.Profile.BossRaidProgressComponent.BossRaidChestCount(5)!=0) throw new Exception("Loss settlement.");
                storage.Change(p => { p.teamLevel=36; foreach(var h in p.heroes) { h.level=30; h.experience=0; } });
                foreach (var id in new[]{1001,1001,1002})
                {
                    var next = game.BossRaidProgress.EnterBossRaid(id);
                    var reward = game.BossRaidProgress.FinishBossRaid(id,next.token,true);
                    if (reward.ExperiencePerHero!=48 || reward.Gold!=2) throw new Exception("Experience or gold.");
                    Reject(() => game.BossRaidProgress.FinishBossRaid(id,next.token,true));
                }
                game = ProfileStores.OpenProgress(c,path);
                var end = game.Profile;
                if (end.energy!=40 || end.coins!=gold+6 || end.BossRaidProgressComponent.BossRaidWinCount(1001)!=2 || end.BossRaidProgressComponent.BossRaidWinCount(1002)!=1 ||
                    end.BossRaidProgressComponent.BossRaidChestCount(5)!=2 || end.BossRaidProgressComponent.BossRaidChestCount(4)!=1 || end.heroes.Any(h=>h.experience!=144) ||
                    end.completedStages.Count!=0 || end.GetItemCount(4)!=0 || end.GetItemCount(5)!=0 || CampaignProgress.Pending(end))
                    throw new Exception("Boss raid receipts, campaign IDs or inventory after reload.");
                return "BossRaidProgress OK";
            }
            finally { if (Directory.Exists(path)) Directory.Delete(path,true); }
        }

        static void Reject(Action work)
        {
            try { work(); }
            catch (InvalidOperationException) { return; }
            throw new Exception("An invalid raid transaction succeeded.");
        }
    }
}
