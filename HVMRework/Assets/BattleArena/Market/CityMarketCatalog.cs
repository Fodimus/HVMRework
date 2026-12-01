using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Collection;
using UnityEngine;

namespace BattleArena.Market
{
    public enum MarketKind { City, Arena }

    [Serializable] public sealed class MarketOffer
    {
        public int slot, item, quantity, currency, total, requiredArenaLeague;
        public int purchases, purchaseLimit;
        public bool sold;
    }

    [Serializable] public sealed class MarketStock
    {
        public string batch;
        public long period, refreshDay;
        public int paidRefreshes;
        public MarketOffer[] offers;
    }

    public sealed class CityMarketCatalog
    {
        [Serializable] sealed class Price
        {
            public int id, category, quality, price_gold, price_gems, price_arena_coins;
            public int UnitPrice(int currency) => currency switch
            {
                1=>price_gold, 2=>price_gems, 4=>price_arena_coins, _=>0
            };
        }
        [Serializable] sealed class Variant { public int drop_type, quality, count, currency, min_level, max_level; public string[] filters; }
        [Serializable] sealed class Slot { public int id, count, unlock_level; public Variant[] variants; }
        [Serializable] sealed class Tier { public int num_from, price; }
        [Serializable] sealed class Market { public int[] reset_time; public int refresh_coins; public bool mix_slots; public Slot[] slots; public Tier[] refreshes; }
        [Serializable] sealed class Data { public int level; public Market market; public Price[] prices; }

        static readonly Dictionary<MarketKind,CityMarketCatalog> catalogs=new Dictionary<MarketKind,CityMarketCatalog>();
        readonly Data data;
        readonly HeroCollectionRules heroes;
        readonly MarketKind kind;
        public int RequiredLevel => data.level;
        public int RefreshCurrency => data.market.refresh_coins;
        public static CityMarketCatalog Load(MarketKind kind=MarketKind.City)
        {
            if (catalogs.TryGetValue(kind,out var existing)) return existing;
            var asset=Resources.Load<TextAsset>(kind==MarketKind.Arena ? "BattleArena/ArenaMarket" : "BattleArena/CityMarket");
            if (asset==null) throw new InvalidOperationException("Отсутствует каталог рынка.");
            return catalogs[kind]=new CityMarketCatalog(JsonUtility.FromJson<Data>(asset.text),kind);
        }
        CityMarketCatalog(Data data,MarketKind kind)
        {
            this.data=data;
            this.kind=kind;
            heroes=HeroCollectionRules.Load();
        }
        public long Period(long now)
        {
            long day=now/86400*86400;
            return day+data.market.reset_time.Where(t=>t<=now-day).DefaultIfEmpty(data.market.reset_time.Last()-86400).Max();
        }
        public long NextReset(long now)
        {
            long day=now/86400*86400;
            return day+data.market.reset_time.Where(t=>t>now-day).DefaultIfEmpty(86400+data.market.reset_time[0]).Min();
        }
        public int RefreshPrice(int alreadyPaid) =>
            data.market.refreshes.Last(t=>t.num_from<=alreadyPaid+1L).price;

        public MarketOffer[] Draw(int level,long now,System.Random random)
        {
            var offers=new List<MarketOffer>();
            var used=new HashSet<int>();
            foreach (var slot in data.market.slots)
            {
                if (kind==MarketKind.City && level<slot.unlock_level) continue;
                var variants=slot.variants.Where(v=>level>=v.min_level && (v.max_level==0 || level<=v.max_level)).ToArray();
                if (variants.Length==0) continue;
                for (int n=0;n<slot.count;n++)
                {
                    var variant=variants[random.Next(variants.Length)];
                    bool unique=variant.filters?.Contains("uniq()")==true;
                    var pool=data.prices.Where(p=>Matches(p,variant,now) && (!unique || !used.Contains(p.id))).ToArray();
                    if (pool.Length==0) throw new InvalidOperationException("В каталоге нет подходящего товара для ячейки "+slot.id+".");
                    var item=pool[random.Next(pool.Length)];
                    used.Add(item.id);
                    offers.Add(new MarketOffer { slot=slot.id*100+n, item=item.id, quantity=variant.count, currency=variant.currency,
                        requiredArenaLeague=kind==MarketKind.Arena ? slot.unlock_level : 0,
                        total=checked(variant.count*item.UnitPrice(variant.currency)) });
                }
            }
            if (data.market.mix_slots)
                for (int i=offers.Count-1;i>0;i--)
                {
                    int j=random.Next(i+1);
                    (offers[i],offers[j])=(offers[j],offers[i]);
                }
            return offers.ToArray();
        }
        bool Matches(Price item,Variant variant,long now)
        {
            if (item.UnitPrice(variant.currency)<=0) return false;
            if (variant.drop_type==4)
                return item.category==4 && heroes.TryGetBySoulStone(item.id,out var hero) &&
                    !hero.NoDrop && hero.ClassType==0 && hero.GetLevel==variant.quality && hero.InitialStars==1 &&
                    hero.UnlockedAt<=now && hero.LockDropTo<=now;
            int category=variant.drop_type switch { 1=>1, 7=>2, 3=>7, _=>0 };
            return category>0 && item.category==category && item.quality==variant.quality;
        }
    }
}
