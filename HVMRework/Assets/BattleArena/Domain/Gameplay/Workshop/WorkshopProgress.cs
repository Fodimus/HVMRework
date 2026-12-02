using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.BossRaids;
using BattleArena.Collection;
using BattleArena.Quests;
using BattleArena.Tables;
namespace BattleArena.Progression
{
    [Serializable] public sealed class WorkshopOffer
    {
        public int ChestId, Currency, PackSize, FreePerDay, FreeInterval;
        public int[] SinglePrices, PackPrices;
        public int Price(int level,bool pack)
        {
            int[] prices = pack ? PackPrices : SinglePrices;
            return prices[Math.Min(level,prices.Length)-1];
        }
    }

    internal static class WorkshopCatalog
    {
        [Serializable] sealed class Data { public WorkshopOffer[] Offers; }
        static WorkshopOffer[] offers;
        internal static WorkshopOffer[] Offers
        {
            get
            {
                if (offers != null) return offers;
                return offers = GameData.Read<Data>("BattleArena/WorkshopOffers").Offers;
            }
        }
    }

    [Serializable] public sealed class WorkshopStock
    {
        public int chestId, freeUsed;
        public long day, nextFree;
    }

    [Serializable] public sealed class WorkshopReceipt
    {
        public string id;
        public int chestId, count, price, currency, level;
        public bool free;
        public List<BossRaidChestReward> rewards;
    }

    public sealed class WorkshopCard
    {
        public WorkshopOffer Offer;
        public int FreeLeft, Level;
        public int[] FeaturedHeroes;
        public long NextFree;
        public bool FreeReady(long now) => FreeLeft > 0 && NextFree <= now;
    }
}
