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

namespace BattleArena.Progression
{
    using BattleArena.Market;

    public sealed partial class PlayerJourney
    {
        public long expeditionCoins;
        public GuildExpeditionStock guildExpeditionShop;
        public bool CanOpenGuildShop => teamLevel>=GuildExpeditionStock.RequiredTeamLevel &&
            (guildExpeditionShop?.HasStock==true || guildExpeditionShop?.newLevel>0);
    }

    public sealed partial class CampaignProgress
    {
        public PlayerJourney ReadGuildShopProfile() => Profile=store.Load();

        public bool BuyGuildExpeditionOffer(string expectedBatch, MarketOffer quoted)
        {
            bool bought=false;
            Profile=store.Change(p=>
            {
                var stock=p.guildExpeditionShop;
                if(!p.CanOpenGuildShop || stock.newLevel!=0 || string.IsNullOrEmpty(expectedBatch) ||
                    stock.batch!=expectedBatch || quoted==null)
                    throw new InvalidOperationException("Ассортимент изменился.");
                var row=stock.rows?.Find(r=>r.cell==quoted.slot);
                if(row==null) throw new InvalidOperationException("Товар отсутствует.");
                var offer=row.Quote(stock.level,out _,out string reason);
                if(offer==null || reason.Length!=0 || offer.item!=quoted.item || offer.quantity!=quoted.quantity ||
                    offer.total!=quoted.total || offer.currency!=quoted.currency)
                    throw new InvalidOperationException("Условия покупки изменились.");
                if(offer.sold) return;
                SpendMarketCurrency(p,offer.currency,offer.total);
                p.AddItem(offer.item,offer.quantity);
                row.buy_count=1;
                bought=true;
            });
            return bought;
        }
    }
}
