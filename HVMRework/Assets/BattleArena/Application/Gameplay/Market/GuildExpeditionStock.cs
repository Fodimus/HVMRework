using System;
using System.Collections.Generic;
using BattleArena.Items;
using BattleArena.Progression;
namespace BattleArena.Progression
{
    using BattleArena.Market;

    internal sealed class PlayerJourneyGuildExpeditionStock
    {

        readonly PlayerJourney core;
        internal PlayerJourneyGuildExpeditionStock(PlayerJourney core) => this.core = core;
        public bool CanOpenGuildShop => core.teamLevel>=GuildExpeditionStock.RequiredTeamLevel &&
            (core.guildExpeditionShop?.HasStock==true || core.guildExpeditionShop?.newLevel>0);
    }

    internal sealed class GuildExpeditionStockComponent
    {

        readonly CampaignProgress core;
        internal GuildExpeditionStockComponent(CampaignProgress core) => this.core = core;
        public PlayerJourney ReadGuildShopProfile() => core.Profile=core.store.Load();

        public bool BuyGuildExpeditionOffer(string expectedBatch, MarketOffer quoted)
        {
            bool bought=false;
            core.Profile=core.store.Change(p=>
            {
                var stock=p.guildExpeditionShop;
                if(!p.PlayerJourneyGuildExpeditionStock.CanOpenGuildShop || stock.newLevel!=0 || string.IsNullOrEmpty(expectedBatch) ||
                    stock.batch!=expectedBatch || quoted==null)
                    throw new InvalidOperationException("Ассортимент изменился.");
                var row=stock.rows?.Find(r=>r.cell==quoted.slot);
                if(row==null) throw new InvalidOperationException("Товар отсутствует.");
                var offer=row.Quote(stock.level,out _,out string reason);
                if(offer==null || reason.Length!=0 || offer.item!=quoted.item || offer.quantity!=quoted.quantity ||
                    offer.total!=quoted.total || offer.currency!=quoted.currency)
                    throw new InvalidOperationException("Условия покупки изменились.");
                if(offer.sold) return;
                CityMarketProgress.SpendMarketCurrency(p,offer.currency,offer.total);
                p.AddItem(offer.item,offer.quantity);
                row.buy_count=1;
                bought=true;
            });
            return bought;
        }
    }
}
