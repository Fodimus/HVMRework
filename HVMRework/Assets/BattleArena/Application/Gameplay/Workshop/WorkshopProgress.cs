using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.BossRaids;
using BattleArena.Collection;
using BattleArena.Quests;
using UnityEngine;
using BattleArena.Tables;
namespace BattleArena.Progression
{

    internal sealed class WorkshopProgressComponent
    {

        readonly PlayerJourney core;
        internal WorkshopProgressComponent(PlayerJourney core) => this.core = core;

        internal WorkshopCard WorkshopCard(WorkshopOffer offer,long now)
        {
            var stock = core.workshopStock?.Find(s=>s.chestId == offer.ChestId);
            long day = now / 86400;
            int left = offer.FreePerDay == 0 ? 1 : offer.FreePerDay - (stock?.day == day ? stock.freeUsed : 0);
            long next = stock?.nextFree ?? (core.workshopCreatedAt > 0 ? checked(core.workshopCreatedAt+offer.FreeInterval) : 0);
            if (left <= 0) next = Math.Max(next,(day+1)*86400);
            int level=Math.Max(1,Math.Min(16,core.workshopLeague));
            var heroes = offer.ChestId == 45 ? HeroCollectionRules.Load().Heroes.Where(h=>h.ClassType==2 && h.Status==0 &&
                !h.NoDrop && h.GetLevel<=level && h.UnlockedAt<=now && h.LockDropTo<=now)
                .OrderBy(h=>h.UnitId).Select(h=>h.UnitId).ToArray() : null;
            return new WorkshopCard { Offer=offer, FreeLeft=Math.Max(0,left), NextFree=next, FeaturedHeroes=heroes, Level=level };
        }
    }

    internal sealed class WorkshopProgress
    {

        readonly CampaignProgress core;
        internal WorkshopProgress(CampaignProgress core) => this.core = core;
        public WorkshopCard[] GetWorkshop(long now)
        {
            core.Profile = core.store.Load();
            return WorkshopCatalog.Offers.Select(o=>core.Profile.WorkshopProgressComponent.WorkshopCard(o,now)).ToArray();
        }

        public void RememberWorkshopLeague(int league,long observedAt)
        {
            if (league < 0 || league > 16 || observedAt <= 0) return;
            core.Profile = core.store.Change(p=>
            {
                if (p.workshopLeagueCheckedAt > observedAt) return;
                p.workshopLeague=league;
                p.workshopLeagueCheckedAt=observedAt;
            });
        }

        public WorkshopReceipt OpenWorkshopChest(int chestId,int count,bool free,int quotedPrice,int quotedLevel,string requestId)
            => OpenWorkshopChestAt(chestId,count,free,quotedPrice,quotedLevel,requestId,core.UnixNow);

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
            core.Profile = core.store.Change(p=>
            {
                result = p.workshopReceipts?.Find(r=>r.id == id);
                if (result != null)
                {
                    if (result.chestId != chestId || result.count != count || result.free != free ||
                        result.price != quotedPrice || result.level != quotedLevel)
                        throw new InvalidOperationException("Это подтверждение относится к другому открытию.");
                    return;
                }
                if (CampaignProgress.Pending(p)) throw new InvalidOperationException("Сначала завершите текущий бой.");
                if (p.workshopLastOpened > now) throw new InvalidOperationException("Проверьте дату и время.");
                var card = p.WorkshopProgressComponent.WorkshopCard(offer,now);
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
                if (price > 0) p.IntroQuestProgressComponent.RecordIntroSpend(offer.Currency==1 ? 14 : 22,price);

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
                    p.DailyQuestProgressComponent.RecordDailyQuestEvent(core.DailyQuestProgress.CurrentQuestDay, DailyQuestCatalog.WorkshopChests);
                }
                p.BossRaidChestOpeningComponent.GrantChestLoot(combined);
                result = new WorkshopReceipt { id=id, chestId=chestId, count=count, free=free, price=price,
                    currency=offer.Currency, level=card.Level, rewards=combined };
                (p.workshopReceipts ??= new List<WorkshopReceipt>()).Add(result);
                p.workshopLastOpened=now;
            });
            return result;
        }
    }
}
