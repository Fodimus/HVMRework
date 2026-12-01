using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.BossRaids;
using BattleArena.Collection;
using BattleArena.Quests;
using UnityEngine;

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
                var text = Resources.Load<TextAsset>("BattleArena/WorkshopOffers");
                if (!text) throw new InvalidDataException("Отсутствуют цены Мастерской сундуков.");
                return offers = JsonUtility.FromJson<Data>(text.text).Offers;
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

    public sealed partial class PlayerJourney
    {
        public List<WorkshopStock> workshopStock;
        public List<WorkshopReceipt> workshopReceipts;
        public int workshopLeague;
        public long workshopLastOpened, workshopCreatedAt, workshopLeagueCheckedAt;

        internal WorkshopCard WorkshopCard(WorkshopOffer offer,long now)
        {
            var stock = workshopStock?.Find(s=>s.chestId == offer.ChestId);
            long day = now / 86400;
            int left = offer.FreePerDay == 0 ? 1 : offer.FreePerDay - (stock?.day == day ? stock.freeUsed : 0);
            long next = stock?.nextFree ?? (workshopCreatedAt > 0 ? checked(workshopCreatedAt+offer.FreeInterval) : 0);
            if (left <= 0) next = Math.Max(next,(day+1)*86400);
            int level=Math.Max(1,Math.Min(16,workshopLeague));
            var heroes = offer.ChestId == 45 ? HeroCollectionRules.Load().Heroes.Where(h=>h.ClassType==2 && h.Status==0 &&
                !h.NoDrop && h.GetLevel<=level && h.UnlockedAt<=now && h.LockDropTo<=now)
                .OrderBy(h=>h.UnitId).Select(h=>h.UnitId).ToArray() : null;
            return new WorkshopCard { Offer=offer, FreeLeft=Math.Max(0,left), NextFree=next, FeaturedHeroes=heroes, Level=level };
        }
    }

    public sealed partial class CampaignProgress
    {
        public WorkshopCard[] GetWorkshop(long now)
        {
            Profile = store.Load();
            return WorkshopCatalog.Offers.Select(o=>Profile.WorkshopCard(o,now)).ToArray();
        }

        public void RememberWorkshopLeague(int league,long observedAt)
        {
            if (league < 0 || league > 16 || observedAt <= 0) return;
            Profile = store.Change(p=>
            {
                if (p.workshopLeagueCheckedAt > observedAt) return;
                p.workshopLeague=league;
                p.workshopLeagueCheckedAt=observedAt;
            });
        }

        public WorkshopReceipt OpenWorkshopChest(int chestId,int count,bool free,int quotedPrice,int quotedLevel,string requestId)
            => OpenWorkshopChestAt(chestId,count,free,quotedPrice,quotedLevel,requestId,DateTimeOffset.UtcNow.ToUnixTimeSeconds());

        internal WorkshopReceipt OpenWorkshopChestAt(int chestId,int count,bool free,int quotedPrice,int quotedLevel,string requestId,long now)
        {
            if (!Guid.TryParseExact(requestId,"N",out var request) || request == Guid.Empty || now <= 0)
                throw new InvalidOperationException("Отсутствует подтверждение открытия.");
            var offer = Array.Find(WorkshopCatalog.Offers,o=>o.ChestId==chestId)
                ?? throw new InvalidOperationException("Этот сундук отсутствует в мастерской.");
            if (count != 1 && count != offer.PackSize || count <= 0 || free && count != 1)
                throw new InvalidOperationException("Выберите одно открытие или набор.");
            WorkshopReceipt result = null;
            string id = request.ToString("N");
            Profile = store.Change(p=>
            {
                result = p.workshopReceipts?.Find(r=>r.id == id);
                if (result != null)
                {
                    if (result.chestId != chestId || result.count != count || result.free != free ||
                        result.price != quotedPrice || result.level != quotedLevel)
                        throw new InvalidOperationException("Это подтверждение относится к другому открытию.");
                    return;
                }
                if (Pending(p)) throw new InvalidOperationException("Сначала завершите текущий бой.");
                if (p.workshopLastOpened > now) throw new InvalidOperationException("Проверьте дату и время.");
                var card = p.WorkshopCard(offer,now);
                int price = free ? 0 : offer.Price(card.Level,count > 1);
                if (price != quotedPrice || quotedLevel != card.Level)
                    throw new InvalidOperationException("Условия открытия изменились. Проверьте цену ещё раз.");
                if (free)
                {
                    if (!card.FreeReady(now)) throw new InvalidOperationException("Бесплатный сундук пока недоступен.");
                    p.workshopStock ??= new List<WorkshopStock>();
                    var stock = p.workshopStock.Find(s=>s.chestId == chestId);
                    if (stock == null) p.workshopStock.Add(stock = new WorkshopStock {chestId=chestId});
                    long day = now/86400;
                    if (stock.day != day) { stock.day=day; stock.freeUsed=0; }
                    stock.freeUsed++;
                    stock.nextFree = checked(now+offer.FreeInterval);
                }
                else if (offer.Currency == 1 && p.coins >= price) p.coins -= price;
                else if (offer.Currency == 2 && p.gems >= price) p.gems -= price;
                else throw new InvalidOperationException(offer.Currency == 1 ? "Недостаточно золота." : "Недостаточно самоцветов.");
                if (price > 0) p.RecordIntroSpend(offer.Currency==1 ? 14 : 22,price);

                var random = new System.Random(request.GetHashCode());
                var combined = new List<BossRaidChestReward>();
                for (int i=0;i<count;i++)
                {
                    foreach (var reward in BossRaidChestCatalog.Load().Roll(chestId,now,random,card.Level,card.FeaturedHeroes))
                    {
                        var prev = combined.Find(r=>r.type==reward.type && r.itemId==reward.itemId);
                        if (prev == null) combined.Add(reward);
                        else prev.amount=checked(prev.amount+reward.amount);
                    }
                    p.RecordDailyQuestEvent(DailyQuestCatalog.WorkshopChests);
                }
                p.GrantChestLoot(combined);
                result = new WorkshopReceipt { id=id, chestId=chestId, count=count, free=free, price=price,
                    currency=offer.Currency, level=card.Level, rewards=combined };
                (p.workshopReceipts ??= new List<WorkshopReceipt>()).Add(result);
                p.workshopLastOpened=now;
            });
            return result;
        }
    }
}
