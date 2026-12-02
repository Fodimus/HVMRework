using System;
using BattleArena.Market;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed class CityMarketCard
    {
        public MarketOffer Offer;
        public string Name;
        public Texture2D Icon;
        public long Owned;
        public int QuantumTarget;
        public bool Affordable, LeagueLocked;
    }

    internal sealed class CityMarketView
    {

        readonly CampaignCanvas core;
        internal CityMarketView(CampaignCanvas core) => this.core = core;
        internal void MarketBackdrop(string title,string wallet,string page="CityMarket")
        {
            core.Open(page);
            UiWidgets.Picture(core.screen,"Hall",0,0,CampaignCanvas.Width,CampaignCanvas.Height,core.Art("Interface/SquadHall"),true);
            UiWidgets.Box(core.screen,"Shade",0,0,CampaignCanvas.Width,CampaignCanvas.Height,new Color32(9,18,27,185));
            core.UiWidgets.TopBar(title,wallet,true);
        }
        internal         static string MarketPrice(int currency,int total) =>
            currency switch { 1=>$"{total:N0} золота", 4=>$"{total:N0} мон. Арены", 13=>$"{total:N0} мон. Подземелья", _=>$"{total:N0} крист." };

        public void ShowMarketLocked(string title,string wallet,string explanation)
        {
            MarketBackdrop(title,wallet);
            var panel=UiWidgets.Box(core.screen,"MarketLocked",383,250,674,225,CampaignCanvas.Navy).rectTransform;
            core.UiWidgets.Label(panel,"Level",explanation,35,54,604,108,30,CampaignCanvas.Gold,TextAnchor.MiddleCenter,true);
        }
        public void ShowMarket(string title,string wallet,string reset,string notice,CityMarketCard[] offers,int refreshCost,
            Action<CityMarketCard> choose,Action refresh,string page="CityMarket")
        {
            MarketBackdrop(title,wallet,page);
            core.UiWidgets.Label(core.screen,"MarketReset","Обновление в "+reset,48,105,390,50,23,CampaignCanvas.Paper);
            core.UiWidgets.Label(core.screen,"MarketNotice",notice,426,102,635,60,22,CampaignCanvas.Gold,TextAnchor.MiddleCenter);
            core.UiWidgets.ActionButton(core.screen,"MarketRefresh",$"Обновить · {MarketPrice(2,refreshCost)}",1074,99,317,60,refresh);
            var grid=core.UiWidgets.Scroll(core.screen,"MarketGoods",39,178,1362,603,((offers.Length+2)/3)*174+4);
            for (int i=0;i<offers.Length;i++)
            {
                var card=offers[i];
                var offer=card.Offer;
                var tile=UiWidgets.Box(grid.content,"MarketLot"+offer.slot,(i%3)*452,174*(i/3),437,158,CampaignCanvas.Navy).rectTransform;
                UiWidgets.Picture(tile,"Icon",13,19,77,77,card.Icon);
                core.UiWidgets.Label(tile,"Item",card.Name,102,9,319,61,23,CampaignCanvas.Paper,bold:true);
                string quantity=offer.purchaseLimit>1 ? $"В продаже {offer.purchaseLimit-offer.purchases}   ·   В рюкзаке {card.Owned}" :
                    $"×{offer.quantity}   ·   В рюкзаке {card.Owned}";
                core.UiWidgets.Label(tile,"Quantity",quantity,104,73,313,33,19,CampaignCanvas.Muted);
                string caption=card.LeagueLocked ? $"Нужна лига Арены {offer.requiredArenaLeague}" :
                    offer.sold ? "Куплено" : MarketPrice(offer.currency,offer.total);
                core.UiWidgets.ActionButton(tile,"MarketOffer"+offer.slot,caption,15,113,406,39,()=>choose(card),!offer.sold && !card.LeagueLocked);
            }
        }
        public void ConfirmMarket(string title,string wallet,CityMarketCard card,Action buy,
            string page="CityMarket",Action buyAll=null,int allCost=0,bool affordableAll=false)
        {
            MarketBackdrop(title,wallet,page);
            var panel=UiWidgets.Box(core.screen,"MarketConfirmation",331,190,778,405,CampaignCanvas.Navy).rectTransform;
            UiWidgets.Picture(panel,"Icon",28,37,125,125,card.Icon);
            core.UiWidgets.Label(panel,"Item",card.Name,178,30,570,82,34,CampaignCanvas.Gold,bold:true);
            string quantity=card.Offer.purchaseLimit>1 ? $"В продаже   {card.Offer.purchaseLimit-card.Offer.purchases}" :
                $"Количество   {card.Offer.quantity}";
            if (card.QuantumTarget>0) quantity+=$"    ·    Собрано {card.Owned}/{card.QuantumTarget}";
            core.UiWidgets.Label(panel,"Quantity",quantity,180,111,550,55,25,CampaignCanvas.Paper);
            core.UiWidgets.Label(panel,"Price","Цена   "+MarketPrice(card.Offer.currency,card.Offer.total),35,192,705,58,27,CampaignCanvas.Gold);
            if (!card.Affordable)
                core.UiWidgets.Label(panel,"MarketFunds",card.Offer.currency switch
                    { 1=>"Недостаточно золота", 4=>"Недостаточно монет Арены", 13=>"Недостаточно монет Подземелья", _=>"Недостаточно кристаллов" },
                    36,253,706,45,22,CampaignCanvas.Paper);
            if (buyAll==null) core.UiWidgets.ActionButton(panel,"MarketConfirm","Купить",229,315,320,63,buy,card.Affordable,card.Affordable);
            else
            {
                core.UiWidgets.ActionButton(panel,"MarketConfirm","Купить 1",30,315,249,63,buy,card.Affordable,card.Affordable);
                core.UiWidgets.ActionButton(panel,"DungeonMarketBuyAll",$"Купить все · {allCost:N0}",294,315,452,63,buyAll,affordableAll);
            }
        }
        public void ConfirmMarketRefresh(string title,string wallet,int cost,bool affordable,Action refresh,string page="CityMarket")
        {
            MarketBackdrop(title,wallet,page);
            var panel=UiWidgets.Box(core.screen,"MarketRefreshConfirmation",331,190,778,405,CampaignCanvas.Navy).rectTransform;
            core.UiWidgets.Label(panel,"Title","Обновить ассортимент?",26,48,726,70,34,CampaignCanvas.Paper,TextAnchor.MiddleCenter,true);
            core.UiWidgets.Label(panel,"Price","Цена   "+MarketPrice(2,cost),32,147,714,63,29,CampaignCanvas.Gold,TextAnchor.MiddleCenter);
            if(!affordable) core.UiWidgets.Label(panel,"MarketFunds","Недостаточно кристаллов",32,226,714,45,22,CampaignCanvas.Paper,TextAnchor.MiddleCenter);
            core.UiWidgets.ActionButton(panel,"MarketConfirmRefresh","Обновить",229,312,320,63,refresh,affordable,affordable);
        }
    }
}
