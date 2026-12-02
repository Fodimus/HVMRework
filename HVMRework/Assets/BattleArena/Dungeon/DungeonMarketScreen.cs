using System;
using System.Collections;
using System.Linq;
using BattleArena.Collection;
using BattleArena.Items;
using BattleArena.Presentation;
using BattleArena.Progression;
using UnityEngine;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena
{
    internal sealed class DungeonMarketScreen
    {

        readonly CampaignScene core;
        internal DungeonMarketScreen(CampaignScene core) => this.core = core;
        internal         const string DungeonMarketTitle="Магазин Подземелья", DungeonMarketPage="DungeonMarket";
        internal int dungeonMarketGeneration;
        internal bool dungeonMarketConfirming;

        internal void OpenDungeonMarket() => ShowDungeonMarket("");

        internal void LeaveDungeonMarket()
        {
            if (dungeonMarketConfirming) OpenDungeonMarket();
            else core.CampaignDungeon.ShowDungeon();
        }

        internal void ShowDungeonMarket(string notice,int openItem=0)
        {
            var stock=core.progress.DungeonMarketProgress.GetDungeonMarket();
            if (stock==null) {core.CampaignDungeon.ShowDungeon(); return;}
            core.current=CampaignScreen.DungeonMarket;
            int generation=++dungeonMarketGeneration;
            dungeonMarketConfirming=false;
            var p=core.progress.Profile;
            string wallet=$"Монеты Подземелья {p.dungeonCoins:N0}    Кристаллы {p.gems:N0}";
            long now=core.progress.UnixNow;
            int resetCost=global::BattleArena.Progression.CityMarketProgress.CityMarketRefreshCost(stock,now);
            var cards=stock.offers.Select(o=>
            {
                if (!ItemCatalog.Load().TryGetItem(o.item,out var item))
                    throw new InvalidOperationException($"Неизвестный товар Подземелья №{o.item}.");
                var icon=core.HeroCards.ItemIcon(item);
                int quantumTarget=0;
                if (item.Category==4 && HeroCollectionRules.Load().TryGetBySoulStone(item.Id,out var hero))
                {
                    icon=core.HeroCards.Portrait(hero.UnitId);
                    var owned=p.Hero(hero.UnitId);
                    HeroCollectionQuote threshold;
                    bool canGrow=owned==null ? HeroCollectionRules.Load().TryGetSummon(hero.UnitId,out threshold) :
                        HeroCollectionRules.Load().TryGetEvolution(hero.UnitId,owned.stars,out threshold);
                    if (canGrow) quantumTarget=threshold.StonesRequired;
                }
                return new CityMarketCard {Offer=o,Name=item.Category==4?$"Кванты «{item.Name}»":item.Name,
                    Icon=icon,Owned=p.GetItemCount(item.Id),Affordable=p.dungeonCoins>=o.total,QuantumTarget=quantumTarget};
            }).ToArray();
            bool Active() => core.current==CampaignScreen.DungeonMarket && generation==dungeonMarketGeneration;
            void Confirm(CityMarketCard card)
            {
                if (!Active()) return;
                var unit=global::BattleArena.Progression.DungeonMarketProgress.QuoteDungeonMarket(stock,card.Offer.item);
                var all=card.Offer.purchaseLimit>1 ? global::BattleArena.Progression.DungeonMarketProgress.QuoteDungeonMarket(stock,card.Offer.item,true) : null;
                dungeonMarketConfirming=true;
                void Purchase(DungeonShopQuote quote)
                {
                    if (!Active() || !dungeonMarketConfirming) return;
                    try
                    {
                        core.progress.DungeonMarketProgress.BuyDungeonMarket(quote);
                        core.CampaignAudio.audioPlayer.Interface("purchase_item");
                        int keep=card.Offer.purchaseLimit>1 && !quote.All ? quote.ItemId : 0;
                        ShowDungeonMarket($"Получено {card.Name} ×{quote.Quantity:N0}.",keep);
                    }
                    catch (InvalidOperationException e) {ShowDungeonMarket(e.Message);}
                }
                core.view.CityMarketView.ConfirmMarket(DungeonMarketTitle,wallet,card,()=>Purchase(unit),DungeonMarketPage,
                    all==null ? null : (Action)(()=>Purchase(all)),all?.Cost??0,all!=null && p.dungeonCoins>=all.Cost);
            }
            var selected=openItem==0 ? null : cards.FirstOrDefault(c=>c.Offer.item==openItem && !c.Offer.sold);
            if (selected!=null) Confirm(selected);
            else core.view.CityMarketView.ShowMarket(DungeonMarketTitle,wallet,"21:00 UTC",notice,cards,resetCost,Confirm,()=>
            {
                if (!Active()) return;
                dungeonMarketConfirming=true;
                core.view.CityMarketView.ConfirmMarketRefresh(DungeonMarketTitle,wallet,resetCost,p.gems>=resetCost,()=>
                {
                    if (!Active() || !dungeonMarketConfirming) return;
                    try {core.progress.DungeonMarketProgress.RefreshDungeonMarket(stock.batch,resetCost); ShowDungeonMarket("Витрина обновлена.");}
                    catch (InvalidOperationException e) {ShowDungeonMarket(e.Message);}
                },DungeonMarketPage);
            },DungeonMarketPage);
            long next=Math.Min(stock.period+86400,(now/86400+1)*86400);
            WatchDungeonMarket(generation,next, cancel: core.destroyCancellationToken).Forget();
        }

        internal async UniTask WatchDungeonMarket(int generation,long nextChange, CancellationToken cancel)
        {
            while (core.current==CampaignScreen.DungeonMarket && dungeonMarketGeneration==generation)
            {
                if (core.progress.UnixNow>=nextChange) {OpenDungeonMarket();return;}
                await Frames.Realtime(1, cancel);
            }
        }
    }
}
