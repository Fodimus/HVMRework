using System;
using System.Linq;
using BattleArena.Dungeon;
using BattleArena.Market;
using UnityEngine;
using BattleArena.Tables;
namespace BattleArena.Progression
{

    internal sealed class DungeonMarketProgressComponent { 
        readonly PlayerJourney core;
        internal DungeonMarketProgressComponent(PlayerJourney core) => this.core = core;
}

    internal sealed class DungeonMarketProgress
    {

        readonly CampaignProgress core;
        internal DungeonMarketProgress(CampaignProgress core) => this.core = core;
        internal         static bool CurrentDungeonMarket(MarketStock s,long period) =>
            s!=null && !string.IsNullOrEmpty(s.batch) && s.period>=period && s.offers!=null;

        internal 
        static MarketStock PrepareDungeonMarket(PlayerJourney p,long now)
        {
            if (p.teamLevel<DungeonCatalog.Load().RequiredTeamLevel) throw new InvalidOperationException("Подземелье ещё закрыто.");
            var period=DungeonShopCatalog.Period(now);
            if (!CurrentDungeonMarket(p.dungeonMarket,period))
            {
                p.dungeonMarket=new MarketStock {batch=Guid.NewGuid().ToString("N"),period=period,
                    refreshDay=p.dungeonMarket?.refreshDay??0,paidRefreshes=p.dungeonMarket?.paidRefreshes??0,
                    offers=DungeonShopCatalog.Load().Refill()};
            }
            return p.dungeonMarket;
        }

        public MarketStock GetDungeonMarket()
        {
            core.Profile=core.store.Load();
            if (core.Profile.teamLevel<DungeonCatalog.Load().RequiredTeamLevel) return null;
            long now=core.UnixNow;
            if (!CurrentDungeonMarket(core.Profile.dungeonMarket,DungeonShopCatalog.Period(now)))
                core.Profile=core.store.Change(p=>PrepareDungeonMarket(p,now));
            return core.Profile.dungeonMarket;
        }

        public static DungeonShopQuote QuoteDungeonMarket(MarketStock stock,int itemId,bool all=false)
        {
            var item=stock?.offers?.FirstOrDefault(o=>o.item==itemId);
            if (item==null) throw new InvalidOperationException("Этот товар отсутствует.");
            return new DungeonShopQuote(stock,item,all);
        }

        public void BuyDungeonMarket(DungeonShopQuote expected)
        {
            if (expected==null) throw new InvalidOperationException("Выберите товар.");
            core.Profile=core.store.Change(p=>
            {
                var stock=PrepareDungeonMarket(p,core.UnixNow);
                if (stock.batch!=expected.Batch) throw new InvalidOperationException("Витрина обновилась. Выберите товар заново.");
                var offer=stock.offers.FirstOrDefault(o=>o.item==expected.ItemId);
                if (offer==null || offer.purchases!=expected.PreviouslyBought) throw new InvalidOperationException("Остаток товара изменился.");
                var actual=new DungeonShopQuote(stock,offer,expected.All);
                if (actual.Cost!=expected.Cost || actual.Quantity!=expected.Quantity) throw new InvalidOperationException("Цена товара изменилась.");
                if (p.dungeonCoins<actual.Cost) throw new InvalidOperationException("Недостаточно монет Подземелья.");
                p.AddItem(actual.ItemId,actual.Quantity);
                p.dungeonCoins-=actual.Cost;
                offer.purchases+=actual.Quantity/offer.quantity;
                offer.sold=offer.purchases>=offer.purchaseLimit;
                if (!offer.sold && offer.item==DungeonShopCatalog.QuantumId)
                    offer.total=DungeonShopCatalog.QuantumCost(offer.purchases,1);
            });
        }

        public void RefreshDungeonMarket(string expectedBatch,int quotedGems)
        {
            core.Profile=core.store.Change(p=>
            {
                long now=core.UnixNow;
                var stock=PrepareDungeonMarket(p,now);
                int price=CityMarketProgress.CityMarketRefreshCost(stock,now);
                if (stock.batch!=expectedBatch || price!=quotedGems) throw new InvalidOperationException("Витрина или цена уже изменились.");
                if (p.gems<price) throw new InvalidOperationException("Недостаточно кристаллов.");
                long day=now/86400;
                stock.paidRefreshes=checked((stock.refreshDay>=day?stock.paidRefreshes:0)+1);
                stock.refreshDay=Math.Max(day,stock.refreshDay);
                p.gems-=price;
                if (price>0) p.IntroQuestProgressComponent.RecordIntroSpend(22,price);
                stock.batch=Guid.NewGuid().ToString("N");
                stock.offers=DungeonShopCatalog.Load().Refill();
            });
        }
    }
}
