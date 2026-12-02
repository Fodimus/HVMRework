using System;
using System.Collections;
using System.Linq;
using BattleArena.Collection;
using BattleArena.Items;
using BattleArena.Presentation;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        const string DungeonMarketTitle="Магазин Подземелья", DungeonMarketPage="DungeonMarket";
        int dungeonMarketGeneration;
        bool dungeonMarketConfirming;

        void OpenDungeonMarket() => ShowDungeonMarket("");

        void LeaveDungeonMarket()
        {
            if (dungeonMarketConfirming) OpenDungeonMarket();
            else ShowDungeon();
        }

        void ShowDungeonMarket(string notice,int openItem=0)
        {
            var stock=progress.GetDungeonMarket();
            if (stock==null) {ShowDungeon(); return;}
            current=Screen.DungeonMarket;
            int generation=++dungeonMarketGeneration;
            dungeonMarketConfirming=false;
            var p=progress.Profile;
            string wallet=$"Монеты Подземелья {p.dungeonCoins:N0}    Кристаллы {p.gems:N0}";
            long now=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
            int resetCost=CampaignProgress.CityMarketRefreshCost(stock,now);
            var cards=stock.offers.Select(o=>
            {
                if (!ItemCatalog.Load().TryGetItem(o.item,out var item))
                    throw new InvalidOperationException($"Неизвестный товар Подземелья №{o.item}.");
                var icon=ItemIcon(item);
                int quantumTarget=0;
                if (item.Category==4 && HeroCollectionRules.Load().TryGetBySoulStone(item.Id,out var hero))
                {
                    icon=Portrait(hero.UnitId);
                    var owned=p.Hero(hero.UnitId);
                    HeroCollectionQuote threshold;
                    bool canGrow=owned==null ? HeroCollectionRules.Load().TryGetSummon(hero.UnitId,out threshold) :
                        HeroCollectionRules.Load().TryGetEvolution(hero.UnitId,owned.stars,out threshold);
                    if (canGrow) quantumTarget=threshold.StonesRequired;
                }
                return new CityMarketCard {Offer=o,Name=item.Category==4?$"Кванты «{item.Name}»":item.Name,
                    Icon=icon,Owned=p.GetItemCount(item.Id),Affordable=p.dungeonCoins>=o.total,QuantumTarget=quantumTarget};
            }).ToArray();
            bool Active() => current==Screen.DungeonMarket && generation==dungeonMarketGeneration;
            void Confirm(CityMarketCard card)
            {
                if (!Active()) return;
                var unit=CampaignProgress.QuoteDungeonMarket(stock,card.Offer.item);
                var all=card.Offer.purchaseLimit>1 ? CampaignProgress.QuoteDungeonMarket(stock,card.Offer.item,true) : null;
                dungeonMarketConfirming=true;
                void Purchase(DungeonShopQuote quote)
                {
                    if (!Active() || !dungeonMarketConfirming) return;
                    try
                    {
                        progress.BuyDungeonMarket(quote);
                        audioPlayer.Interface("purchase_item");
                        int keep=card.Offer.purchaseLimit>1 && !quote.All ? quote.ItemId : 0;
                        ShowDungeonMarket($"Получено {card.Name} ×{quote.Quantity:N0}.",keep);
                    }
                    catch (InvalidOperationException e) {ShowDungeonMarket(e.Message);}
                }
                view.CityMarketView.ConfirmMarket(DungeonMarketTitle,wallet,card,()=>Purchase(unit),DungeonMarketPage,
                    all==null ? null : (Action)(()=>Purchase(all)),all?.Cost??0,all!=null && p.dungeonCoins>=all.Cost);
            }
            var selected=openItem==0 ? null : cards.FirstOrDefault(c=>c.Offer.item==openItem && !c.Offer.sold);
            if (selected!=null) Confirm(selected);
            else view.CityMarketView.ShowMarket(DungeonMarketTitle,wallet,"21:00 UTC",notice,cards,resetCost,Confirm,()=>
            {
                if (!Active()) return;
                dungeonMarketConfirming=true;
                view.CityMarketView.ConfirmMarketRefresh(DungeonMarketTitle,wallet,resetCost,p.gems>=resetCost,()=>
                {
                    if (!Active() || !dungeonMarketConfirming) return;
                    try {progress.RefreshDungeonMarket(stock.batch,resetCost); ShowDungeonMarket("Витрина обновлена.");}
                    catch (InvalidOperationException e) {ShowDungeonMarket(e.Message);}
                },DungeonMarketPage);
            },DungeonMarketPage);
            long next=Math.Min(stock.period+86400,(now/86400+1)*86400);
            StartCoroutine(WatchDungeonMarket(generation,next));
        }

        IEnumerator WatchDungeonMarket(int generation,long nextChange)
        {
            while (current==Screen.DungeonMarket && dungeonMarketGeneration==generation)
            {
                if (DateTimeOffset.UtcNow.ToUnixTimeSeconds()>=nextChange) {OpenDungeonMarket();yield break;}
                yield return new WaitForSecondsRealtime(1);
            }
        }
    }
}
