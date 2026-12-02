using System;
using System.Collections.Generic;
using BattleArena.Items;
using BattleArena.Progression;
namespace BattleArena.Market
{
    [Serializable]
    public sealed class GuildExpeditionRow
    {
        public int cell, id, type, slot_id, count, buy_price, currency, discount, buy_count;
        public int unlockLevel;
        public bool hasUnlockLevel;

        public MarketOffer Quote(int expeditionLevel, out ItemDefinition item, out string reason)
        {
            item=null;
            reason="Условия покупки неизвестны";
            if(type!=0 || !ItemCatalog.Load().TryGetItem(id,out item)) return null;
            // Quantum prices use a separate progressive table and cannot be inferred from buy_price.
            if(item.Category==4 || currency!=GuildExpeditionStock.Currency || buy_price<=0 ||
                count<=0 || discount<0 || discount>100 || buy_count<0 || cell<=0 || slot_id<=0) return null;
            decimal total=decimal.Round((decimal)buy_price*count*(discount==0 ? 100 : discount)/100,
                0,MidpointRounding.AwayFromZero);
            if(total<=0 || total>int.MaxValue) return null;
            reason=!hasUnlockLevel ? "Условия ячейки неизвестны" :
                unlockLevel>expeditionLevel ? "Нужен уровень рейда "+unlockLevel : "";
            return new MarketOffer {slot=cell,item=id,quantity=count,total=(int)total,currency=currency,
                purchaseLimit=1,purchases=buy_count,sold=buy_count>0};
        }
    }

    [Serializable]
    public sealed class GuildExpeditionStock
    {
        public const int Currency=7, RequiredTeamLevel=45;
        public int level,line,newLevel,resetTimes;
        public long lastResetAt;
        public string batch;
        public List<GuildExpeditionRow> rows;
        public bool HasStock => rows!=null && rows.Count>0;
    }
}
