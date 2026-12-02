using System;
using System.Collections;
using System.Linq;
using BattleArena.Collection;
using BattleArena.Items;
using BattleArena.Market;
using BattleArena.Presentation;
using BattleArena.Progression;
using UnityEngine;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena
{
    internal sealed class CityMarketScreen
    {

        readonly CampaignScene core;
        internal CityMarketScreen(CampaignScene core) => this.core = core;
        internal int marketGeneration;
        internal bool confirmingMarket;
        internal int marketArenaLeague;

        internal void OpenCityMarket() => DrawCityMarket(MarketKind.City,"");
        internal void OpenArenaMarket(int currentLeague)
        {
            core.CampaignArena.arenaGeneration++;
            core.CampaignArena.arenaBusy=false;
            marketArenaLeague=currentLeague;
            DrawCityMarket(MarketKind.Arena,"");
        }
        internal void LeaveCityMarket()
        {
            bool arena=core.current==CampaignScreen.ArenaMarket;
            if (confirmingMarket) DrawCityMarket(arena ? MarketKind.Arena : MarketKind.City,"");
            else if (arena) core.CampaignArena.OpenArena();
            else core.CampaignNavigation.ShowCity();
        }
        internal void DrawCityMarket(MarketKind kind,string notice)
        {
            bool isArena=kind==MarketKind.Arena;
            var marketScreen=isArena ? CampaignScreen.ArenaMarket : CampaignScreen.CityMarket;
            core.current=marketScreen;
            confirmingMarket=false;
            int generation=++marketGeneration;
            int league=isArena ? marketArenaLeague : 0;
            var stock=core.progress.CityMarketProgress.GetCityMarket(kind,league);
            var profile=core.progress.Profile;
            var catalog=CityMarketCatalog.Load(kind);
            string title=isArena ? "Магазин Арены" : "Рынок";
            string wallet=(isArena ? $"Монеты Арены {profile.arenaCoins:N0}" : $"Золото {profile.coins:N0}")+
                $"    Кристаллы {profile.gems:N0}";
            if (stock==null)
            {
                string explanation=isArena && profile.teamLevel>=catalog.RequiredLevel ?
                    "Завершите тренировки и войдите в рейтинговый поиск, чтобы открыть магазин Арены." :
                    $"Рынок откроется на {catalog.RequiredLevel}-м уровне отряда";
                core.view.CityMarketView.ShowMarketLocked(title,wallet,explanation);
                return;
            }
            long now=core.progress.UnixNow;
            long next=catalog.NextReset(Math.Max(stock.period,now));
            int refreshCost=global::BattleArena.Progression.CityMarketProgress.CityMarketRefreshCost(stock,now,kind);
            string reset=DateTimeOffset.FromUnixTimeSeconds(next).ToString("HH:mm")+" UTC";
            var cards=stock.offers.Select(offer=>
            {
                if (!ItemCatalog.Load().TryGetItem(offer.item,out var item))
                    throw new InvalidOperationException("Не найден товар "+offer.item);
                var icon=core.HeroCards.ItemIcon(item);
                if (!icon && item.Category==4 && HeroCollectionRules.Load().TryGetBySoulStone(item.Id,out var hero))
                    icon=core.HeroCards.Portrait(hero.UnitId);
                return new CityMarketCard { Offer=offer, Name=item.Category==4 ? $"Кванты «{item.Name}»" : item.Name,
                    Owned=profile.GetItemCount(item.Id), Icon=icon,
                    LeagueLocked=offer.requiredArenaLeague>league, Affordable=profile.CityMarketProgressComponent.MarketBalance(offer.currency)>=offer.total };
            }).ToArray();
            core.view.CityMarketView.ShowMarket(title,wallet,reset,notice,cards,refreshCost,card=>
            {
                if (core.current!=marketScreen || generation!=marketGeneration) return;
                confirmingMarket=true;
                core.view.CityMarketView.ConfirmMarket(title,wallet,card,()=>
                {
                    if (!confirmingMarket || core.current!=marketScreen || generation!=marketGeneration) return;
                    try
                    {
                        bool bought=core.progress.CityMarketProgress.BuyCityMarketOffer(stock.batch,card.Offer.slot,kind,league);
                        if (bought) core.CampaignAudio.audioPlayer.Interface("purchase_item");
                        DrawCityMarket(kind,bought ? $"Получено: {card.Name} ×{card.Offer.quantity}." : "Товар уже куплен.");
                    }
                    catch(InvalidOperationException e) { DrawCityMarket(kind,e.Message); }
                });
            },()=>
            {
                if (core.current!=marketScreen || generation!=marketGeneration) return;
                confirmingMarket=true;
                core.view.CityMarketView.ConfirmMarketRefresh(title,wallet,refreshCost,profile.gems>=refreshCost,()=>
                {
                    if (!confirmingMarket || core.current!=marketScreen || generation!=marketGeneration) return;
                    try { core.progress.CityMarketProgress.RefreshCityMarket(stock.batch,refreshCost,kind,league); DrawCityMarket(kind,"Ассортимент обновлён."); }
                    catch(InvalidOperationException e) { DrawCityMarket(kind,e.Message); }
                });
            });
            long midnight=(now/86400+1)*86400;
            WatchMarketReset(kind,marketScreen,generation,Math.Min(next,midnight),next<=midnight, cancel: core.destroyCancellationToken).Forget();
        }
        internal async UniTask WatchMarketReset(MarketKind kind,CampaignScreen marketScreen,int generation,long next,bool rotates, CancellationToken cancel)
        {
            while(core.current==marketScreen && generation==marketGeneration)
            {
                if(core.progress.UnixNow>=next)
                {
                    DrawCityMarket(kind,rotates ? "Новый ассортимент." : "");
                    return;
                }
                await Frames.Realtime(1, cancel);
            }
        }
    }
}
