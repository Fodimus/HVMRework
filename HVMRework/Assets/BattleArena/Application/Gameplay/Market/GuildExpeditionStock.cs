using System;
using System.Collections.Generic;
using BattleArena.Items;
using BattleArena.Progression;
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
