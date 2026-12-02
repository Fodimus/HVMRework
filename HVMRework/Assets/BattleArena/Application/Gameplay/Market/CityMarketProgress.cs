using System;
using System.Linq;
using BattleArena.Market;
namespace BattleArena.Progression
{
    internal sealed class CityMarketProgressComponent
    {

        readonly PlayerJourney core;
        internal CityMarketProgressComponent(PlayerJourney core) => this.core = core;

        public long MarketBalance(int currency) => currency switch
        {
            1=>core.coins, 2=>core.gems, 4=>core.arenaCoins, GuildExpeditionStock.Currency=>core.expeditionCoins, _=>0
        };

        internal MarketStock Stock(MarketKind kind) => kind==MarketKind.Arena ? core.arenaMarket : core.cityMarket;
    }

    internal sealed class CityMarketProgress
    {

        readonly CampaignProgress core;
        internal CityMarketProgress(CampaignProgress core) => this.core = core;
        internal long MarketNow() => core.UnixNow;

        public MarketStock GetCityMarket(MarketKind kind=MarketKind.City,int arenaLeague=0)
        {
            core.Profile=core.store.Load();
            var catalog=CityMarketCatalog.Load(kind);
            long now=MarketNow();
            if (core.Profile.teamLevel<catalog.RequiredLevel || kind==MarketKind.Arena && arenaLeague<=0) return null;
            if (!MarketIsCurrent(core.Profile.CityMarketProgressComponent.Stock(kind),catalog.Period(now)))
                core.Profile=core.store.Change(p=>PrepareMarketStock(p,kind,arenaLeague,MarketNow()));
            return core.Profile.CityMarketProgressComponent.Stock(kind);
        }
        internal         static bool MarketIsCurrent(MarketStock stock,long period) =>
            stock!=null && !string.IsNullOrEmpty(stock.batch) && stock.offers!=null && stock.period>=period;

        internal 
        static MarketStock PrepareMarketStock(PlayerJourney p,MarketKind kind,int arenaLeague,long now)
        {
            var catalog=CityMarketCatalog.Load(kind);
            if (p.teamLevel<catalog.RequiredLevel) throw new InvalidOperationException("Рынок открывается с уровня "+catalog.RequiredLevel+".");
            if (kind==MarketKind.Arena && arenaLeague<=0) throw new InvalidOperationException("Сначала войдите в рейтинговый поиск Арены.");
            long period=catalog.Period(now);
            if (!MarketIsCurrent(p.CityMarketProgressComponent.Stock(kind),period))
                DrawMarket(p,kind,now,period);
            return p.CityMarketProgressComponent.Stock(kind);
        }
        internal         static void DrawMarket(PlayerJourney p,MarketKind kind,long now,long period)
        {
            var id=Guid.NewGuid();
            var old=p.CityMarketProgressComponent.Stock(kind);
            var next=new MarketStock { batch=id.ToString("N"),period=period,
                refreshDay=old?.refreshDay ?? 0,paidRefreshes=old?.paidRefreshes ?? 0,
                offers=CityMarketCatalog.Load(kind).Draw(p.teamLevel,now,new Random(id.GetHashCode())) };
            if (kind==MarketKind.Arena) p.arenaMarket=next;
            else p.cityMarket=next;
        }
        public static int CityMarketRefreshCost(MarketStock stock,long now,MarketKind kind=MarketKind.City) => CityMarketCatalog.Load(kind)
            .RefreshPrice(stock.refreshDay>=now/86400 ? stock.paidRefreshes : 0);

        public bool BuyCityMarketOffer(string expectedBatch,int slot,MarketKind kind=MarketKind.City,int arenaLeague=0)
        {
            bool bought=false;
            core.Profile=core.store.Change(p=>
            {
                var stock=PrepareMarketStock(p,kind,arenaLeague,MarketNow());
                if (stock.batch!=expectedBatch) throw new InvalidOperationException("Ассортимент изменился. Выберите товар ещё раз.");
                var offer=stock.offers.FirstOrDefault(o=>o.slot==slot);
                if (offer==null) throw new InvalidOperationException("Товар отсутствует.");
                if (arenaLeague<offer.requiredArenaLeague)
                    throw new InvalidOperationException("Для покупки нужна лига Арены "+offer.requiredArenaLeague+".");
                if (offer.sold) return;
                SpendMarketCurrency(p,offer.currency,offer.total);
                p.AddItem(offer.item,offer.quantity);
                offer.sold=true;
                bought=true;
            });
            return bought;
        }
        public void RefreshCityMarket(string expectedBatch,int quotedGems,MarketKind kind=MarketKind.City,int arenaLeague=0)
        {
            core.Profile=core.store.Change(p=>
            {
                long now=MarketNow();
                var stock=PrepareMarketStock(p,kind,arenaLeague,now);
                int cost=CityMarketRefreshCost(stock,now,kind);
                if (stock.batch!=expectedBatch || quotedGems!=cost)
                    throw new InvalidOperationException("Предложение обновления изменилось.");
                SpendMarketCurrency(p,CityMarketCatalog.Load(kind).RefreshCurrency,cost);
                long day=now/86400;
                stock.paidRefreshes=checked((stock.refreshDay>=day ? stock.paidRefreshes : 0)+1);
                stock.refreshDay=Math.Max(day,stock.refreshDay);
                DrawMarket(p,kind,now,stock.period);
            });
        }
        internal         static void SpendMarketCurrency(PlayerJourney p,int currency,int amount)
        {
            if (amount<=0 || (currency!=1 && currency!=2 && currency!=4 && currency!=GuildExpeditionStock.Currency)) throw new InvalidOperationException("Неизвестная цена рынка.");
            if (currency==1)
            {
                if (p.coins<amount) throw new InvalidOperationException("Недостаточно золота.");
                p.coins-=amount;
                p.IntroQuestProgressComponent.RecordIntroSpend(14,amount);
            }
            else if (currency==2)
            {
                if (p.gems<amount) throw new InvalidOperationException("Недостаточно кристаллов.");
                p.gems-=amount;
                p.IntroQuestProgressComponent.RecordIntroSpend(22,amount);
            }
            else if(currency==GuildExpeditionStock.Currency)
            {
                if(p.expeditionCoins<amount) throw new InvalidOperationException("Недостаточно монет экспедиции.");
                p.expeditionCoins-=amount;
            }
            else
            {
                if (p.arenaCoins<amount) throw new InvalidOperationException("Недостаточно монет Арены.");
                p.arenaCoins-=amount;
            }
        }
    }
}
