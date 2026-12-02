using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Items;
using BattleArena.Market;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena.Presentation
{
    internal sealed class GuildExpeditionShopView
    {

        readonly CampaignCanvas core;
        internal GuildExpeditionShopView(CampaignCanvas core) => this.core = core;
        public Func<PlayerJourney> GuildShopProfile;
        public Func<string,MarketOffer,bool> GuildShopBuy;
        public Func<ItemDefinition,Texture2D> GuildShopItemArt;
        internal bool guildShopOpen,guildShopHint;
        internal int guildShopCell;
        internal string guildShopMessage;

        internal void ResetGuildShop()
        {
            guildShopOpen=guildShopHint=false;
            guildShopCell=0;
            guildShopMessage=null;
        }

        internal bool BackGuildShop()
        {
            if(guildShopCell!=0) {guildShopCell=0; guildShopMessage=null; return true;}
            if(!guildShopOpen && !guildShopHint) return false;
            ResetGuildShop();
            return true;
        }

        internal void DrawGuildShopButton(RectTransform p,Action redraw)
        {
            var profile=GuildShopProfile?.Invoke();
            bool available=profile?.PlayerJourneyGuildExpeditionStock.CanOpenGuildShop==true;
            core.GameWindowsPart.WindowButton(p,"GuildExpeditionMarket","Магазин",available ? "GuildShopOpen" : "GuildShopClosed",
                323,114,70,28,()=>
                {
                    guildShopOpen=available;
                    guildShopHint=!available && !guildShopHint;
                    redraw();
                });
            if(available && profile.guildExpeditionShop.newLevel>0)
                core.GameWindowsPart.WindowArt(p,"GuildShopDot",381,115,11,11);
        }

        internal void DrawGuildShopHint(RectTransform p,Action redraw)
        {
            var profile=GuildShopProfile?.Invoke();
            void Dismiss() {guildShopHint=false;redraw();}
            core.FirstEpisodePart.EpisodeClick(p,"GuildShopHintBackdrop",0,0,480,320,Dismiss);
            var hint=UiWidgets.Area(p,"GuildShopUnavailable",257,51,203,63);
            UiWidgets.Box(hint,"HintFill",3,3,197,54,new Color32(16,31,42,255));
            core.FirstEpisodePart.EpisodeArt(hint,"Hint",0,0,203,63);
            string text=profile?.teamLevel<GuildExpeditionStock.RequiredTeamLevel ?
                $"Рейды альянса доступны с {GuildExpeditionStock.RequiredTeamLevel} уровня команды." :
                "Магазин станет доступен после прохождения этапа рейда альянса.";
            core.FirstEpisodePart.EpisodeModalText(hint,"GuildShopHintText",text,8,3,187,48,11);
            core.FirstEpisodePart.EpisodeClick(hint,"DismissGuildShopHint",0,0,203,63,Dismiss);
        }

        internal void DrawGuildShop(Action back,Action redraw)
        {
            var profile=GuildShopProfile?.Invoke();
            if(profile?.PlayerJourneyGuildExpeditionStock.CanOpenGuildShop!=true) {ResetGuildShop();redraw();return;}
            var stock=profile.guildExpeditionShop;
            var selected=stock.rows?.Find(r=>r.cell==guildShopCell);
            if(guildShopCell!=0 && selected!=null && stock.newLevel==0)
            {
                DrawGuildShopPurchase(profile,stock,selected,back,redraw);
                return;
            }
            guildShopCell=0;
            var p=core.GameWindowsPart.OpenGameWindow("GuildExpeditionShop","GuildShopWindow",473,320,back);
            core.FirstEpisodePart.EpisodeModalText(p,"Heading","Магазин рейда",34,2,405,25,15);
            core.GameWindowsPart.WindowArt(p,"Price",15,37,106,26);
            core.FirstEpisodePart.EpisodeModalText(p,"GuildShopWallet",profile.CityMarketProgressComponent.MarketBalance(GuildExpeditionStock.Currency).ToString("N0"),
                18,39,75,20,12,TextAnchor.MiddleRight);
            core.GameWindowsPart.WindowArt(p,"GuildShopCoin",95,41,22,18);
            core.GameWindowsPart.WindowArt(p,"Price",124,37,255,26);
            core.FirstEpisodePart.EpisodeModalText(p,"GuildShopStatus",guildShopMessage ??
                (stock.newLevel>0 ? "Новая поставка ожидается" : "Уровень рейда: "+stock.level),129,38,245,24,11);
            core.GameWindowsPart.WindowButton(p,"GuildShopRefresh","Обновить","GuildShopClosed",382,36,75,28,back,false);
            if(stock.newLevel>0)
            {
                core.FirstEpisodePart.EpisodeModalText(p,"GuildShopPending","Товары нового этапа рейда пока недоступны.",35,129,403,48,13);
                return;
            }
            var rows=stock.rows ?? new List<GuildExpeditionRow>();
            const int columns=3,canvasWidth=447,gap=7,cellHeight=98;
            const float cellWidth=(canvasWidth-(columns-1)*gap)/(float)columns;
            int margin=rows.Count>6 ? 1 : 3;
            int rowCount=(rows.Count+columns-1)/columns;
            int height=2*margin+rowCount*cellHeight+Math.Max(0,rowCount-1)*gap;
            var scroll=core.UiWidgets.Scroll(p,"GuildShopItems",11,64,462,248,Math.Max(248,height));
            scroll.content.SetSizeWithCurrentAnchors(RectTransform.Axis.Horizontal,canvasWidth);
            for(int i=0;i<rows.Count;i++)
            {
                var row=rows[i];
                var offer=row.Quote(stock.level,out var item,out string reason);
                var tile=UiWidgets.Area(scroll.content,"GuildShopCell"+row.cell,(i%columns)*(cellWidth+gap),
                    margin+(i/columns)*(cellHeight+gap),cellWidth,cellHeight);
                var face=core.GameWindowsPart.WindowArt(tile,"GuildShopTile",4,4,cellWidth-4,94);
                core.FirstEpisodePart.EpisodeModalText(tile,"Item",item?.Name ?? "Товар "+row.id,10,7,132,22,11);
                if(item!=null) core.BagSaleView.InventoryIcon(tile,49,34,item,GuildShopItemArt?.Invoke(item));
                if(row.count>1) core.FirstEpisodePart.EpisodeModalText(tile,"Count","×"+row.count,73,61,27,16,10,TextAnchor.MiddleRight);
                if(offer?.sold==true || reason.Length!=0)
                    core.FirstEpisodePart.EpisodeModalText(tile,"State",offer?.sold==true ? "Куплено" : reason,7,77,133,18,10);
                else
                {
                    core.FirstEpisodePart.EpisodeModalText(tile,"Price",offer.total.ToString("N0"),37,77,76,17,11,TextAnchor.MiddleRight);
                    core.GameWindowsPart.WindowArt(tile,"GuildShopCoin",117,77,20,17);
                }
                core.FirstEpisodePart.EpisodeClick(tile,"GuildShopOffer"+row.cell,4,4,cellWidth-4,94,()=>
                {guildShopCell=row.cell;guildShopMessage=null;redraw();},offer!=null && !offer.sold && reason.Length==0,face);
            }
        }

        internal void DrawGuildShopPurchase(PlayerJourney profile,GuildExpeditionStock stock,GuildExpeditionRow row,Action back,Action redraw)
        {
            var offer=row.Quote(stock.level,out var item,out string reason);
            if(offer==null || reason.Length!=0 || offer.sold) {guildShopCell=0;redraw();return;}
            var p=core.GameWindowsPart.OpenGameWindow("GuildExpeditionPurchase","GuildShopPurchase",353,281,back);
            core.FirstEpisodePart.EpisodeModalText(p,"Heading",item.Name,33,2,287,26,15);
            core.BagSaleView.InventoryIcon(p,25,57,item,GuildShopItemArt?.Invoke(item));
            core.FirstEpisodePart.EpisodeModalText(p,"Count","×"+offer.quantity,25,101,51,17,10);
            var stats=(item.Stats??Array.Empty<ItemStat>()).Where(s=>s.BaseValue!=0).ToArray();
            var improve=core.UiWidgets.Scroll(p,"Stats",103,45,233,80,Math.Max(80,stats.Length*18));
            for(int i=0;i<stats.Length;i++)
                core.FirstEpisodePart.EpisodeModalText(improve.content,"ItemStat"+i,EquipmentEnchantView.StatLabel(stats[i].Key)+"   "+stats[i].BaseValue.ToString("+0.##;-0.##"),
                    4,i*18,212,18,11,TextAnchor.MiddleLeft);
            if(stats.Length==0) core.FirstEpisodePart.EpisodeModalText(improve.content,"Description",item.Description,4,2,211,72,11,TextAnchor.UpperLeft);
            core.FirstEpisodePart.EpisodeModalText(p,"NeedFor","Требуется героям",14,140,324,24,12,TextAnchor.MiddleLeft);
            var heroes=profile.heroes.Where(h=>ItemCatalog.Load().TryGetEquipment(h.unitId,h.rank,out var gear) &&
                gear.ItemIds.Where((id,i)=>id==item.Id && (h.equipment==null || i>=h.equipment.Length || h.equipment[i]==0)).Any()).ToArray();
            var recipients=core.UiWidgets.Scroll(p,"GuildShopRecipients",13,165,327,52,52);
            recipients.horizontal=true; recipients.vertical=false;
            recipients.content.SetSizeWithCurrentAnchors(RectTransform.Axis.Horizontal,Math.Max(327,heroes.Length*46));
            for(int i=0;i<heroes.Length;i++)
            {
                var fighter=heroes[i];
                var portrait=core.GuildMercenaryView.GuildCampPortrait?.Invoke(fighter.unitId,fighter.level,fighter.stars);
                if(portrait!=null) core.FirstEpisodePart.EpisodePortraitCell(recipients.content,portrait,i*46+2,3,42);
            }
            core.FirstEpisodePart.EpisodeModalText(p,"Owned","В рюкзаке: "+profile.GetItemCount(item.Id),13,241,205,26,11);
            bool funds=profile.CityMarketProgressComponent.MarketBalance(offer.currency)>=offer.total;
            if(!funds || !string.IsNullOrEmpty(guildShopMessage))
                core.FirstEpisodePart.EpisodeModalText(p,"PurchaseStatus",guildShopMessage ?? "Недостаточно монет экспедиции.",15,215,323,21,11);
            core.GameWindowsPart.WindowButton(p,"GuildShopBuy",offer.total.ToString("N0"),funds ? "GuildShopOpen" : "GuildShopClosed",
                220,240,118,28,()=>
                {
                    try
                    {
                        bool bought=GuildShopBuy?.Invoke(stock.batch,offer)==true;
                        guildShopMessage=bought ? "Получено: "+item.Name+" ×"+offer.quantity : "Товар уже куплен.";
                        guildShopCell=0;
                    }
                    catch(InvalidOperationException e){guildShopMessage=e.Message;}
                    redraw();
                },funds);
            core.GameWindowsPart.WindowArt(p,"GuildShopCoin",302,245,21,17);
        }
    }
}
