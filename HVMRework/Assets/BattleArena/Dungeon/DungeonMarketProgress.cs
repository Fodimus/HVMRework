using System;
using System.Linq;
using BattleArena.Dungeon;
using BattleArena.Market;
using UnityEngine;

namespace BattleArena.Progression
{
    [Serializable]
    public sealed class DungeonShopRow
    {
        public int ItemId, Quantity, Price, Purchases;
    }

    public sealed class DungeonShopCatalog
    {
        [Serializable] sealed class Rows { public DungeonShopRow[] Offers; }
        static DungeonShopCatalog instance;
        readonly DungeonShopRow[] rows;
        DungeonShopCatalog(Rows source) { rows=source.Offers; }
        public const int QuantumId=157, ResetSeconds=21*3600;

        public static DungeonShopCatalog Load()
        {
            if (instance!=null) return instance;
            var asset=Resources.Load<TextAsset>("BattleArena/DungeonShop");
            if (asset==null) throw new InvalidOperationException("Не найден ассортимент Подземелья.");
            return instance=new DungeonShopCatalog(JsonUtility.FromJson<Rows>(asset.text));
        }

        internal MarketOffer[] Refill() => rows.Select(r=>new MarketOffer {slot=r.ItemId,item=r.ItemId,quantity=r.Quantity,
            total=r.Price,purchaseLimit=r.Purchases,currency=13}).ToArray();
        public static long Period(long unix) => (unix-ResetSeconds)/86400*86400+ResetSeconds;
        public static int QuantumCost(int alreadyBought,int count)
        {
            if (alreadyBought<0 || count<=0 || count>50-alreadyBought) throw new InvalidOperationException("Неверное число квантов.");
            return 10*count*(2*alreadyBought+count+1);
        }
    }

    public sealed partial class PlayerJourney { public MarketStock dungeonMarket; }

    public sealed class DungeonShopQuote
    {
        public string Batch {get;}
        public int ItemId {get;}
        public int PreviouslyBought {get;}
        public int Quantity {get;}
        public int Cost {get;}
        public bool All {get;}
        internal DungeonShopQuote(MarketStock stock,MarketOffer offer,bool all)
        {
            Batch=stock.batch; ItemId=offer.item; PreviouslyBought=offer.purchases; All=all;
            if (offer.sold || offer.purchases>=offer.purchaseLimit || all && ItemId!=DungeonShopCatalog.QuantumId)
                throw new InvalidOperationException("Этот товар закончился.");
            int purchases=all ? offer.purchaseLimit-offer.purchases : 1;
            Quantity=checked(purchases*offer.quantity);
            Cost=ItemId==DungeonShopCatalog.QuantumId ? DungeonShopCatalog.QuantumCost(PreviouslyBought,purchases) : offer.total;
        }
    }

    public sealed partial class CampaignProgress
    {
        static bool CurrentDungeonMarket(MarketStock s,long period) =>
            s!=null && !string.IsNullOrEmpty(s.batch) && s.period>=period && s.offers!=null;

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
            Profile=store.Load();
            if (Profile.teamLevel<DungeonCatalog.Load().RequiredTeamLevel) return null;
            long now=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
            if (!CurrentDungeonMarket(Profile.dungeonMarket,DungeonShopCatalog.Period(now)))
                Profile=store.Change(p=>PrepareDungeonMarket(p,now));
            return Profile.dungeonMarket;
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
            Profile=store.Change(p=>
            {
                var stock=PrepareDungeonMarket(p,DateTimeOffset.UtcNow.ToUnixTimeSeconds());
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
            Profile=store.Change(p=>
            {
                long now=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                var stock=PrepareDungeonMarket(p,now);
                int price=CityMarketRefreshCost(stock,now);
                if (stock.batch!=expectedBatch || price!=quotedGems) throw new InvalidOperationException("Витрина или цена уже изменились.");
                if (p.gems<price) throw new InvalidOperationException("Недостаточно кристаллов.");
                long day=now/86400;
                stock.paidRefreshes=checked((stock.refreshDay>=day?stock.paidRefreshes:0)+1);
                stock.refreshDay=Math.Max(day,stock.refreshDay);
                p.gems-=price;
                if (price>0) p.RecordIntroSpend(22,price);
                stock.batch=Guid.NewGuid().ToString("N");
                stock.offers=DungeonShopCatalog.Load().Refill();
            });
        }
    }
}
