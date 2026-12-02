using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Progression;
using UnityEditor;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Campaign.Editor
{
    public static class CampaignTrophyRoadVerification
    {
        [MenuItem("Tools/Battle Arena/Verify campaign star milestones")]
        public static void Run()
        {
            var catalog=CampaignCatalog.Load();
            var rewards=CampaignTrophyRoadCatalog.Load();
            var rows=rewards.Milestones;
            Check(rows.Count==112 && rows[0].Stars==5 && rows[111].Stars==2172 &&
                rows.Count(r=>r.Stars<=catalog.Stages.Count*3)==92,"All published milestones and available stages");
            var folder=Path.Combine(Path.GetTempPath(),"ba-campaign-trophy-road-"+Guid.NewGuid().ToString("N"));
            try
            {
                var store=ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now));
                store.Change(p=>
                {
                    p.completedStages.AddRange(new[]{1,2,3,4});
                    p.threeStarStages.AddRange(new[]{1,1,9999999});
                    p.stageGrades=new List<CampaignStageGrade> {
                        Grade(1,2),Grade(2,1),Grade(2,1),Grade(9999998,3),Grade(3,4)};
                });
                var game=ProfileStores.OpenProgress(catalog,folder);
                Check(game.CampaignTrophyRoadProgress.CampaignTrophyStars(out int old)==4 && old==2,"Distinct published grades and old ungraded clears");
                Reject(()=>game.CampaignTrophyRoadProgress.ClaimCampaignTrophy(1)); Reject(()=>game.CampaignTrophyRoadProgress.ClaimCampaignTrophy(9999));
                store.Change(p=>p.stageGrades.Add(Grade(2,2)));
                game=ProfileStores.OpenProgress(catalog,folder);
                Check(game.CampaignTrophyRoadProgress.CampaignTrophyStars(out _)==5 && game.CampaignTrophyRoadProgress.ClaimCampaignTrophy(1) && game.Profile.GetItemCount(218)==2, "Five-star payment");
                var stale=ProfileStores.OpenProgress(catalog,folder);
                Check(!stale.CampaignTrophyRoadProgress.ClaimCampaignTrophy(1) && stale.Profile.GetItemCount(218)==2,"Retry item payment");
                store.Change(p=>
                {
                    p.stageGrades.Add(Grade(3,2)); p.stageGrades.Add(Grade(4,2)); p.coins=98;
                    p.attempt=new StageAttempt {token="pending",kind=StageAttemptKind.TimePortal};
                });
                game=ProfileStores.OpenProgress(catalog,folder);
                Check(game.CampaignTrophyRoadProgress.CampaignTrophyStars(out _)==9,"Nine stars");
                Reject(()=>game.CampaignTrophyRoadProgress.ClaimCampaignTrophy(2));
                store.Change(p=>p.stageGrades.Add(Grade(4,3)));
                Reject(()=>game.CampaignTrophyRoadProgress.ClaimCampaignTrophy(2));
                store.Change(p=>p.attempt=null);
                Check(game.CampaignTrophyRoadProgress.ClaimCampaignTrophy(2) && game.Profile.coins==50098 && !stale.CampaignTrophyRoadProgress.ClaimCampaignTrophy(2)
                    && stale.Profile.coins==50098,"Ten-star payment and stale reader");
                store.Change(p=>
                {
                    p.threeStarStages=catalog.Stages.Select(s=>s.Id).ToList();
                    p.energy=30; p.energyUpdatedAt=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                    p.coins=long.MaxValue;
                });
                bool overflow=false;
                try { game.CampaignTrophyRoadProgress.ClaimCampaignTrophy(5); } catch(OverflowException) { overflow=true; }
                Check(overflow && !store.Load().CampaignTrophyRoadProgressComponent.HasCampaignTrophy(5),"Overflow left a false receipt");
                Check(game.CampaignTrophyRoadProgress.ClaimCampaignTrophy(3) && game.Profile.BossRaidProgressComponent.BossRaidChestCount(23)==1 &&
                    game.CampaignTrophyRoadProgress.ClaimCampaignTrophy(4) && game.Profile.BossRaidProgressComponent.BossRaidChestCount(45)==5,"Typed ordinary chests");
                Check(game.CampaignTrophyRoadProgress.ClaimCampaignTrophy(7) && game.Profile.energy==60,"Energy retained beyond capacity");
                foreach(int id in new[]{21,24,27,30,33,28,38})
                    Check(game.CampaignTrophyRoadProgress.ClaimCampaignTrophy(id) && game.Profile.CampaignTrophyRoadProgressComponent.CampaignTrophyBalance(rows[id-1])==rows[id-1].Amount,
                        "Separate wallet types "+id);
                Reject(()=>game.CampaignTrophyRoadProgress.ClaimCampaignTrophy(93));
                var reread=ProfileStores.OpenProgress(catalog,folder);
                Check(reread.CampaignTrophyRoadProgress.CampaignTrophyStars(out _)==1878 && !reread.CampaignTrophyRoadProgress.ClaimCampaignTrophy(3) &&
                    reread.Profile.GetItemCount(218)==2 && reread.Profile.CampaignTrophyRoadProgressComponent.CampaignTrophyBalance(rows[27])==1,
                    "Reopened profile and distinct pair-chest IDs");
                Debug.Log("Campaign trophy road verified: 112 rows, 5/10/15 thresholds, shared chests and wallets, old saves, retry and rollback.");
            }
            finally { if (Directory.Exists(folder)) Directory.Delete(folder,true); }
        }

        static CampaignStageGrade Grade(int id,int stars) => new CampaignStageGrade {stageId=id,stars=stars};
        static void Reject(Action action)
        {
            try { action(); } catch(InvalidOperationException) { return; }
            throw new Exception("Unexpected campaign trophy payment");
        }
        static void Check(bool ok,string test) { if (!ok) throw new Exception("Campaign trophies: "+test); }
    }
}
