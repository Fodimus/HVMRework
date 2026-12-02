using System;
using System.Linq;
using BattleArena.Progression;
using Cysharp.Threading.Tasks;

namespace BattleArena
{
    internal sealed class CampaignWorkshop
    {

        readonly CampaignScene core;
        internal CampaignWorkshop(CampaignScene core) => this.core = core;
        internal bool workshopFromDaily;
        internal int workshopVisit;
        internal long displayedWorkshopTime;
        internal WorkshopCard[] workshopCards;

        internal 
        async UniTaskVoid OpenWorkshop(bool fromDaily)
        {
            workshopFromDaily = fromDaily;
            int visit = ++workshopVisit;
            DrawWorkshop("");
            if (!core.CampaignArena.OnlineClient.HasIdentity) return;
            try
            {
                long requestedAt=core.progress.Now.UtcTicks;
                var history = await core.CampaignArena.OnlineClient.ArenaServiceClient.ArenaHistory();
                if (!core || core.current != CampaignScreen.Workshop || workshopVisit != visit || history.self == null) return;
                int oldLevel = workshopCards[0].Level;
                core.progress.WorkshopProgress.RememberWorkshopLeague(history.self.league,requestedAt);
                if (oldLevel != Math.Max(1,history.self.league)) DrawWorkshop("");
            }
            catch (Exception e)
            {
                if (core && core.current == CampaignScreen.Workshop && workshopVisit == visit)
                    UnityEngine.Debug.LogWarning("Мастерская использует сохранённый уровень Арены. " + e.Message);
            }
        }

        internal void DrawWorkshop(string notice)
        {
            core.current = CampaignScreen.Workshop;
            displayedWorkshopTime = core.progress.UnixNow;
            workshopCards = core.progress.WorkshopProgress.GetWorkshop(displayedWorkshopTime);
            var last = core.progress.Profile.workshopReceipts?.LastOrDefault();
            string confirmation = Guid.NewGuid().ToString("N");
            core.view.WorkshopView.ShowWorkshop(core.CampaignFlow.ProfileText(),workshopCards,displayedWorkshopTime,core.progress.Profile.coins,core.progress.Profile.gems,notice,
                (card,count,free,price) => BuyWorkshop(card,count,free,price,confirmation,CampaignScreen.Workshop),
                last == null ? null : () => ShowWorkshopReceipt(last),core.HeroCards.Portrait);
        }

        internal void BuyWorkshop(WorkshopCard card,int count,bool free,int price,string confirmation,CampaignScreen origin)
        {
            if (core.current != origin) return;
            try { ShowWorkshopReceipt(core.progress.WorkshopProgress.OpenWorkshopChest(card.Offer.ChestId,count,free,price,card.Level,confirmation)); }
            catch (InvalidOperationException e) { DrawWorkshop(e.Message); }
            catch (Exception e) { core.CampaignFlow.ShowError(e); }
        }

        internal void UpdateWorkshopClock()
        {
            core.view.WorkshopView.AnimateWorkshopPortraits();
            long now = core.progress.UnixNow;
            if (now == displayedWorkshopTime) return;
            if (now/86400 != displayedWorkshopTime/86400 ||
                workshopCards.Any(c=>c.FreeReady(now) != c.FreeReady(displayedWorkshopTime)))
            {
                DrawWorkshop("");
                return;
            }
            displayedWorkshopTime=now;
            core.view.WorkshopView.UpdateWorkshopTimers(workshopCards,now);
        }

        internal void ShowWorkshopReceipt(WorkshopReceipt receipt)
        {
            core.current=CampaignScreen.WorkshopLoot;
            var card=core.progress.WorkshopProgress.GetWorkshop(core.progress.UnixNow).Single(c=>c.Offer.ChestId==receipt.chestId);
            int price=card.Offer.Price(card.Level,receipt.count>1);
            string repeatId=Guid.NewGuid().ToString("N");
            string caption=(receipt.count>1 ? $"Открыть ещё {receipt.count}" : "Открыть ещё")+" · "+
                price.ToString("N0")+(card.Offer.Currency==1 ? " золота" : " кристаллов");
            long balance=card.Offer.Currency==1 ? core.progress.Profile.coins : core.progress.Profile.gems;
            core.view.BossRaidView.ShowWorkshopLoot(core.CampaignFlow.ProfileText(),receipt.chestId,core.progress.Profile.gems,core.CampaignBossRaid.ChestLootRows(receipt.rewards),
                ()=>DrawWorkshop(""),caption,balance>=price,()=>BuyWorkshop(card,receipt.count,false,price,repeatId,CampaignScreen.WorkshopLoot));
        }
    }
}
