using System;
using System.Linq;
using BattleArena.Progression;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        bool workshopFromDaily;
        int workshopVisit;
        long displayedWorkshopTime;
        WorkshopCard[] workshopCards;

        async void OpenWorkshop(bool fromDaily)
        {
            workshopFromDaily = fromDaily;
            int visit = ++workshopVisit;
            DrawWorkshop("");
            if (!OnlineClient.HasIdentity) return;
            try
            {
                long requestedAt=DateTime.UtcNow.Ticks;
                var history = await OnlineClient.ArenaHistory();
                if (!this || current != Screen.Workshop || workshopVisit != visit || history.self == null) return;
                int oldLevel = workshopCards[0].Level;
                progress.RememberWorkshopLeague(history.self.league,requestedAt);
                if (oldLevel != Math.Max(1,history.self.league)) DrawWorkshop("");
            }
            catch (Exception e)
            {
                if (this && current == Screen.Workshop && workshopVisit == visit)
                    UnityEngine.Debug.LogWarning("Мастерская использует сохранённый уровень Арены. " + e.Message);
            }
        }

        void DrawWorkshop(string notice)
        {
            current = Screen.Workshop;
            displayedWorkshopTime = DateTimeOffset.UtcNow.ToUnixTimeSeconds();
            workshopCards = progress.GetWorkshop(displayedWorkshopTime);
            var last = progress.Profile.workshopReceipts?.LastOrDefault();
            string confirmation = Guid.NewGuid().ToString("N");
            view.WorkshopView.ShowWorkshop(ProfileText(),workshopCards,displayedWorkshopTime,progress.Profile.coins,progress.Profile.gems,notice,
                (card,count,free,price) => BuyWorkshop(card,count,free,price,confirmation,Screen.Workshop),
                last == null ? null : () => ShowWorkshopReceipt(last),Portrait);
        }

        void BuyWorkshop(WorkshopCard card,int count,bool free,int price,string confirmation,Screen origin)
        {
            if (current != origin) return;
            try { ShowWorkshopReceipt(progress.OpenWorkshopChest(card.Offer.ChestId,count,free,price,card.Level,confirmation)); }
            catch (InvalidOperationException e) { DrawWorkshop(e.Message); }
            catch (Exception e) { ShowError(e); }
        }

        void UpdateWorkshopClock()
        {
            view.WorkshopView.AnimateWorkshopPortraits();
            long now = DateTimeOffset.UtcNow.ToUnixTimeSeconds();
            if (now == displayedWorkshopTime) return;
            if (now/86400 != displayedWorkshopTime/86400 ||
                workshopCards.Any(c=>c.FreeReady(now) != c.FreeReady(displayedWorkshopTime)))
            {
                DrawWorkshop("");
                return;
            }
            displayedWorkshopTime=now;
            view.WorkshopView.UpdateWorkshopTimers(workshopCards,now);
        }

        void ShowWorkshopReceipt(WorkshopReceipt receipt)
        {
            current=Screen.WorkshopLoot;
            var card=progress.GetWorkshop(DateTimeOffset.UtcNow.ToUnixTimeSeconds()).Single(c=>c.Offer.ChestId==receipt.chestId);
            int price=card.Offer.Price(card.Level,receipt.count>1);
            string repeatId=Guid.NewGuid().ToString("N");
            string caption=(receipt.count>1 ? $"Открыть ещё {receipt.count}" : "Открыть ещё")+" · "+
                price.ToString("N0")+(card.Offer.Currency==1 ? " золота" : " кристаллов");
            long balance=card.Offer.Currency==1 ? progress.Profile.coins : progress.Profile.gems;
            view.BossRaidView.ShowWorkshopLoot(ProfileText(),receipt.chestId,progress.Profile.gems,ChestLootRows(receipt.rewards),
                ()=>DrawWorkshop(""),caption,balance>=price,()=>BuyWorkshop(card,receipt.count,false,price,repeatId,Screen.WorkshopLoot));
        }
    }
}
