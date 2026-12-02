using System;
using System.Linq;
using BattleArena.Dungeon;
using BattleArena.Market;
using BattleArena.Tables;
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
            return instance=new DungeonShopCatalog(GameData.Read<Rows>("BattleArena/DungeonShop"));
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
}
