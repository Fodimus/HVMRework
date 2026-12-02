#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.IO;
using System.Linq;
using BattleArena.BossRaids;
using BattleArena.Campaign;
using BattleArena.Collection;
using BattleArena.Progression;
using BattleArena.Quests;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public static class WorkshopCheck
    {
        sealed class AtWeight : Random
        {
            readonly int weight;
            internal AtWeight(int weight) => this.weight=weight;
            public override int Next(int maxValue) => maxValue == 10 ? weight : 0;
        }

        public static string Run()
        {
            var campaign=CampaignCatalog.Load();
            string folder=Path.Combine(Path.GetTempPath(),"battle-workshop-"+Guid.NewGuid().ToString("N"));
            long start=DateTimeOffset.UtcNow.ToUnixTimeSeconds()/86400*86400;
            try
            {
                var store=ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(campaign,30, BattleArena.Infrastructure.ProfileStores.Now));
                store.Change(p=>{p.workshopCreatedAt=start;p.coins=340000;p.gems=80;});
                var service=ProfileStores.OpenProgress(campaign,folder);
                var cards=service.WorkshopProgress.GetWorkshop(start);
                Check(cards.Select(c=>c.Offer.ChestId).SequenceEqual(new[]{1,2,45}) &&
                    cards.Select(c=>c.NextFree-start).SequenceEqual(new long[]{3600,172800,7200}),"Initial timers and three chests");
                var featured=cards[2].FeaturedHeroes;
                Check(featured.Length>6 && featured.Take(6).SequenceEqual(new[]{551,553,555,557,559,561}),"First two pages of legendary heroes");
                var allowed=HeroCollectionRules.Load().Heroes.Where(h=>featured.Contains(h.UnitId)).Select(h=>h.SoulStoneId).ToArray();
                for (int i=0;i<10;i++)
                {
                    var rolls=BossRaidChestCatalog.Load().Roll(45,start,new AtWeight(i),1,featured);
                    Check(rolls.Where(r=>allowed.Contains(r.itemId)).Sum(r=>r.amount)==(i<4 ? 1 : 0),"League-one legendary chance");
                    Check(rolls.Where(r=>!allowed.Contains(r.itemId)).Sum(r=>r.amount)==30,"Three stacks of ten ordinary quanta");
                }
                string token=Guid.NewGuid().ToString("N");
                Reject(()=>service.WorkshopProgress.OpenWorkshopChestAt(1,1,true,0,1,token,start+3599));
                Reject(()=>service.WorkshopProgress.OpenWorkshopChestAt(2,10,false,1800000,1,token,start));
                var free=service.WorkshopProgress.OpenWorkshopChestAt(1,1,true,0,1,token,start+3600);
                Check(free.price==0 && free.rewards.Count>0 && service.Profile.coins==340000,"Free opening");
                Reject(()=>service.WorkshopProgress.OpenWorkshopChestAt(1,1,true,0,1,Guid.NewGuid().ToString("N"),start+3601));
                var peer=ProfileStores.OpenProgress(campaign,folder);
                var again=peer.WorkshopProgress.OpenWorkshopChestAt(1,1,true,0,1,token,start+3700);
                Check(again.id==free.id && peer.Profile.workshopReceipts.Count==1,"Reopened confirmation");
                Reject(()=>peer.WorkshopProgress.OpenWorkshopChestAt(1,10,false,135000,1,token,start+3700));
                Reject(()=>peer.WorkshopProgress.OpenWorkshopChestAt(1,1,false,15000,1,Guid.NewGuid().ToString("N"),start+3500));
                Reject(()=>peer.WorkshopProgress.OpenWorkshopChestAt(1,10,false,150000,1,Guid.NewGuid().ToString("N"),start+3701));
                var pack=peer.WorkshopProgress.OpenWorkshopChestAt(1,10,false,135000,1,Guid.NewGuid().ToString("N"),start+3701);
                Check(peer.Profile.coins==205000 && pack.count==10 && peer.Profile.dailyQuests.Progress(DailyQuestCatalog.WorkshopChests)==5,
                    "Pack price, ten opening draws and five-quest cap");
                peer.WorkshopProgress.RememberWorkshopLeague(2,20);
                service.WorkshopProgress.RememberWorkshopLeague(1,19);
                Check(service.Profile.workshopLeague==2,"Older arena response replaced the current level");
                Reject(()=>peer.WorkshopProgress.OpenWorkshopChestAt(2,1,false,200000,1,Guid.NewGuid().ToString("N"),start+3702));
                var fee=peer.WorkshopProgress.GetWorkshop(start+3703).First(c=>c.Offer.ChestId==2);
                peer.WorkshopProgress.OpenWorkshopChestAt(2,1,false,fee.Offer.Price(fee.Level,false),fee.Level,Guid.NewGuid().ToString("N"),start+3703);
                Check(peer.Profile.coins==205000-fee.Offer.Price(fee.Level,false),"Repriced bronze");
                var saved=store.Load();
                Check(saved.workshopReceipts.Count==3 && saved.workshopStock.Single().nextFree==start+7200,"Persisted free clock and payments");
                for (int hour=2;hour<=5;hour++)
                {
                    long due=start+hour*3600L;
                    var iron=peer.WorkshopProgress.GetWorkshop(due).Single(c=>c.Offer.ChestId==1);
                    Check(iron.FreeReady(due) && iron.FreeLeft==6-hour,"Remaining daily iron openings");
                    peer.WorkshopProgress.OpenWorkshopChestAt(1,1,true,0,iron.Level,Guid.NewGuid().ToString("N"),due);
                }
                var exhausted=peer.WorkshopProgress.GetWorkshop(start+6*3600)[0];
                Check(exhausted.FreeLeft==0 && !exhausted.FreeReady(start+6*3600) && exhausted.NextFree==start+86400,
                    "A sixth free iron chest was available on the same day");
                Reject(()=>peer.WorkshopProgress.OpenWorkshopChestAt(1,1,true,0,exhausted.Level,Guid.NewGuid().ToString("N"),start+6*3600));
                var tomorrow=peer.WorkshopProgress.GetWorkshop(start+86400)[0];
                Check(tomorrow.FreeLeft==5 && tomorrow.FreeReady(start+86400),"Free iron openings did not reset");
                return "Three workshops, league-one loot, free cooldown, pack of ten, quest cap, two callers and persisted prices";
            }
            finally { if (Directory.Exists(folder)) Directory.Delete(folder,true); }
        }

        static void Reject(Action action)
        {
            try { action(); }
            catch (InvalidOperationException) { return; }
            throw new InvalidOperationException("Workshop accepted a stale, unaffordable or premature operation.");
        }
        static void Check(bool condition,string text)
        {
            if (!condition) throw new InvalidOperationException(text);
        }
    }
}
#endif
