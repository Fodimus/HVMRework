using System;
using System.Collections;
using System.Linq;
using BattleArena.Collection;
using BattleArena.Items;
using BattleArena.Market;
using BattleArena.Presentation;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        int marketGeneration;
        bool confirmingMarket;
        int marketArenaLeague;

        void OpenCityMarket() => DrawCityMarket(MarketKind.City,"");
        void OpenArenaMarket(int currentLeague)
        {
            arenaGeneration++;
            arenaBusy=false;
            marketArenaLeague=currentLeague;
            DrawCityMarket(MarketKind.Arena,"");
        }
        void LeaveCityMarket()
        {
            bool arena=current==Screen.ArenaMarket;
            if (confirmingMarket) DrawCityMarket(arena ? MarketKind.Arena : MarketKind.City,"");
            else if (arena) OpenArena();
            else ShowCity();
        }
        void DrawCityMarket(MarketKind kind,string notice)
        {
            bool isArena=kind==MarketKind.Arena;
            var marketScreen=isArena ? Screen.ArenaMarket : Screen.CityMarket;
            current=marketScreen;
            confirmingMarket=false;
            int generation=++marketGeneration;
            int league=isArena ? marketArenaLeague : 0;
            var stock=progress.GetCityMarket(kind,league);
            var profile=progress.Profile;
            var catalog=CityMarketCatalog.Load(kind);
            string title=isArena ? "Магазин Арены" : "Рынок";
            string wallet=(isArena ? $"Монеты Арены {profile.arenaCoins:N0}" : $"Золото {profile.coins:N0}")+
                $"    Кристаллы {profile.gems:N0}";
            if (stock==null)
            {
                string explanation=isArena && profile.teamLevel>=catalog.RequiredLevel ?
                    "Завершите тренировки и войдите в рейтинговый поиск, чтобы открыть магазин Арены." :
                    $"Рынок откроется на {catalog.RequiredLevel}-м уровне отряда";
                view.CityMarketView.ShowMarketLocked(title,wallet,explanation);
                return;
            }
            long now=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
            long next=catalog.NextReset(Math.Max(stock.period,now));
            int refreshCost=CampaignProgress.CityMarketRefreshCost(stock,now,kind);
            string reset=DateTimeOffset.FromUnixTimeSeconds(next).ToString("HH:mm")+" UTC";
            var cards=stock.offers.Select(offer=>
            {
                if (!ItemCatalog.Load().TryGetItem(offer.item,out var item))
                    throw new InvalidOperationException("Не найден товар "+offer.item);
                var icon=ItemIcon(item);
                if (!icon && item.Category==4 && HeroCollectionRules.Load().TryGetBySoulStone(item.Id,out var hero))
                    icon=Portrait(hero.UnitId);
                return new CityMarketCard { Offer=offer, Name=item.Category==4 ? $"Кванты «{item.Name}»" : item.Name,
                    Owned=profile.GetItemCount(item.Id), Icon=icon,
                    LeagueLocked=offer.requiredArenaLeague>league, Affordable=profile.MarketBalance(offer.currency)>=offer.total };
            }).ToArray();
            view.CityMarketView.ShowMarket(title,wallet,reset,notice,cards,refreshCost,card=>
            {
                if (current!=marketScreen || generation!=marketGeneration) return;
                confirmingMarket=true;
                view.CityMarketView.ConfirmMarket(title,wallet,card,()=>
                {
                    if (!confirmingMarket || current!=marketScreen || generation!=marketGeneration) return;
                    try
                    {
                        bool bought=progress.BuyCityMarketOffer(stock.batch,card.Offer.slot,kind,league);
                        if (bought) audioPlayer.Interface("purchase_item");
                        DrawCityMarket(kind,bought ? $"Получено: {card.Name} ×{card.Offer.quantity}." : "Товар уже куплен.");
                    }
                    catch(InvalidOperationException e) { DrawCityMarket(kind,e.Message); }
                });
            },()=>
            {
                if (current!=marketScreen || generation!=marketGeneration) return;
                confirmingMarket=true;
                view.CityMarketView.ConfirmMarketRefresh(title,wallet,refreshCost,profile.gems>=refreshCost,()=>
                {
                    if (!confirmingMarket || current!=marketScreen || generation!=marketGeneration) return;
                    try { progress.RefreshCityMarket(stock.batch,refreshCost,kind,league); DrawCityMarket(kind,"Ассортимент обновлён."); }
                    catch(InvalidOperationException e) { DrawCityMarket(kind,e.Message); }
                });
            });
            long midnight=(now/86400+1)*86400;
            StartCoroutine(WatchMarketReset(kind,marketScreen,generation,Math.Min(next,midnight),next<=midnight));
        }
        IEnumerator WatchMarketReset(MarketKind kind,Screen marketScreen,int generation,long next,bool rotates)
        {
            while(current==marketScreen && generation==marketGeneration)
            {
                if(DateTimeOffset.UtcNow.ToUnixTimeSeconds()>=next)
                {
                    DrawCityMarket(kind,rotates ? "Новый ассортимент." : "");
                    yield break;
                }
                yield return new WaitForSecondsRealtime(1);
            }
        }
    }
}
