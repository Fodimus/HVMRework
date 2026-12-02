using System;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using BattleArena.Infrastructure;

namespace BattleArena.Editor
{
    public static class DungeonMarketVerification
    {
        public static string Run()
        {
            string directory=Path.Combine(Path.GetTempPath(),"battle-arena-dungeon-market-"+Guid.NewGuid().ToString("N"));
            var catalog=CampaignCatalog.Load();
            try
            {
                var storage=ProfileStores.OpenJourney(directory,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now));
                var game=ProfileStores.OpenProgress(catalog,directory);
                Check(game.GetDungeonMarket()==null);
                storage.Change(p=>{p.teamLevel=18;p.dungeonCoins=50;p.gems=200;});
                var shelf=game.GetDungeonMarket();
                var ids=new[]{157,122,113,186,181,185,172,178,199,212,195,215,175,193,210};
                var batches=new[]{1,3,3,3,6,6,6,3,3,6,6,6,6,3,3};
                var prices=new[]{20,180,180,180,360,360,360,180,360,540,360,720,360,180,360};
                Check(shelf.offers.Select(o=>o.item).SequenceEqual(ids) && shelf.offers.Select(o=>o.quantity).SequenceEqual(batches) &&
                    shelf.offers.Select(o=>o.total).SequenceEqual(prices) && shelf.offers.All(o=>o.currency==13));
                var starter=game.Profile;
                long gold=starter.coins;
                long previousQuanta=starter.GetItemCount(157);
                var first=CampaignProgress.QuoteDungeonMarket(shelf,157);
                var whole=CampaignProgress.QuoteDungeonMarket(shelf,157,true);
                Check(first.Quantity==1 && first.Cost==20 && whole.Quantity==50 && whole.Cost==25500);
                Reject(()=>game.BuyDungeonMarket(whole));
                game.BuyDungeonMarket(first);
                Reject(()=>game.BuyDungeonMarket(first));
                Reject(()=>game.BuyDungeonMarket(whole));
                game=ProfileStores.OpenProgress(catalog,directory);
                shelf=game.GetDungeonMarket();
                var next=CampaignProgress.QuoteDungeonMarket(shelf,157);
                var remaining=CampaignProgress.QuoteDungeonMarket(shelf,157,true);
                Check(shelf.batch==first.Batch && next.Cost==40 && remaining.Cost==25480 && remaining.Quantity==49 &&
                    game.Profile.dungeonCoins==30 && game.Profile.GetItemCount(157)==previousQuanta+1 && game.Profile.coins==gold);
                storage.Change(p=>p.dungeonCoins=remaining.Cost);
                game.BuyDungeonMarket(remaining);
                Check(game.Profile.dungeonCoins==0 && game.Profile.GetItemCount(157)==previousQuanta+50);
                Reject(()=>game.BuyDungeonMarket(remaining));
                Reject(()=>CampaignProgress.QuoteDungeonMarket(game.GetDungeonMarket(),157));
                shelf=game.GetDungeonMarket();
                var armor=CampaignProgress.QuoteDungeonMarket(shelf,122);
                long oldArmor=game.Profile.GetItemCount(122);
                Check(armor.Quantity==3 && armor.Cost==180);
                storage.Change(p=>p.dungeonCoins=179);
                Reject(()=>game.BuyDungeonMarket(armor));
                storage.Change(p=>p.dungeonCoins=180);
                game.BuyDungeonMarket(armor);
                Reject(()=>game.BuyDungeonMarket(armor));
                Check(game.Profile.GetItemCount(122)==oldArmor+3 && game.Profile.dungeonCoins==0);
                var leftover=CampaignProgress.QuoteDungeonMarket(game.GetDungeonMarket(),113);
                Reject(()=>game.RefreshDungeonMarket(shelf.batch,80));
                game.RefreshDungeonMarket(shelf.batch,50);
                Reject(()=>game.RefreshDungeonMarket(shelf.batch,50));
                Reject(()=>game.BuyDungeonMarket(leftover));
                game=ProfileStores.OpenProgress(catalog,directory);
                var fresh=game.GetDungeonMarket();
                Check(game.Profile.coins==gold && game.Profile.gems==150 && fresh.batch!=shelf.batch &&
                    fresh.offers.All(o=>!o.sold) && CampaignProgress.QuoteDungeonMarket(fresh,157).Cost==20);
                long today=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                Check(CampaignProgress.CityMarketRefreshCost(fresh,today)==80);
                game.RefreshDungeonMarket(fresh.batch,80);
                Check(game.Profile.gems==70);
                Reject(()=>game.RefreshDungeonMarket(game.Profile.dungeonMarket.batch,80));
                long day=today/86400*86400, boundary=day+21*3600;
                Check(DungeonShopCatalog.Period(boundary-1)==boundary-86400 && DungeonShopCatalog.Period(boundary)==boundary);
                string oldBatch=game.Profile.dungeonMarket.batch;
                storage.Change(p=>p.dungeonMarket.period-=86400);
                var dayTwo=game.GetDungeonMarket();
                Check(dayTwo.batch!=oldBatch && dayTwo.offers.All(o=>!o.sold) && game.Profile.gems==70);
                Reject(()=>game.RefreshDungeonMarket(oldBatch,80));
                Check(DungeonShopCatalog.QuantumCost(49,1)==1000);
                return "DungeonMarket OK";
            }
            finally {if (Directory.Exists(directory)) Directory.Delete(directory,true);}
        }

        static void Check(bool result)
        {
            if (!result) throw new Exception("Неверное состояние покупки в магазине Подземелья.");
        }

        static void Reject(Action action)
        {
            try {action();} catch (InvalidOperationException) {return;}
            throw new Exception("Магазин принял недопустимую или повторную покупку.");
        }
    }
}
