using System;
using System.Linq;
using BattleArena.Online;
using UnityEngine;

namespace BattleArena.Presentation
{
    internal sealed class CampaignHireView
    {

        readonly CampaignCanvas core;
        internal CampaignHireView(CampaignCanvas core) => this.core = core;
        public void CloseCampaignHireLayers()
        {
            for(var origin=GameWindowsPart.OriginOf(core.screen);origin;origin=GameWindowsPart.OriginOf(origin))
            {
                if(origin.name!="Squad") continue;
                var layers=core.screen;
                origin.SetParent(core.canvasRect,false);
                core.screen=origin;
                core.screenType="Squad";
                layers.gameObject.SetActive(false);
                global::UnityEngine.Object.Destroy(layers.gameObject);
                break;
            }
        }

        internal void DrawCampaignHireButton(RectTransform panel,Action open,bool enabled)
        {
            // middle_panel is at (6,48), the mercenary control is at (0,164) on that panel.
            var face=core.GameWindowsPart.WindowArt(panel,enabled?"Green":"CampaignHireLocked",6,212,80,22);
            core.FirstEpisodePart.EpisodeModalText(panel,"CampaignHireLabel","Нанять",6,212,80,21,11);
            core.FirstEpisodePart.EpisodeClick(panel,"CampaignHire",6,212,80,22,open,enabled,face);
        }

        public void ShowHireMessage(string title,string body,string button,Action action,Action cancel)
        {
            var panel=core.GameWindowsPart.OpenGameWindow("CampaignHireMessage","CampaignHireMessage",226,124,cancel);
            core.GuildMercenaryView.CampTitle(panel,title,226);
            core.FirstEpisodePart.EpisodeModalText(panel,"HireMessage",body,13,33,200,45,11);
            if(button==null)
                core.GameWindowsPart.WindowButton(panel,"CancelCampaignHire","Закрыть","Blue",68,83,90,28,cancel);
            else
            {
                core.GameWindowsPart.WindowButton(panel,"CancelCampaignHire","Отменить","Blue",23,83,89,28,cancel);
                core.GameWindowsPart.WindowButton(panel,"HireMessageAction",button,"Green",114,83,89,28,action);
            }
        }

        public void ShowCampaignHireRoster(CampaignMercenaryOffer[] offers,CampaignMercenaryOffer chosen,string filter,string message,
            Func<int,int,int,EpisodePortrait> portrait,Func<CampaignMercenaryOffer,string> unavailable,Action<string> changeFilter,
            Action<CampaignMercenaryOffer> select,Action choose,Action back)
        {
            var p=core.GameWindowsPart.OpenGameWindow("CampaignHireRoster","MercenaryAlliance",473,309,back,"CampaignHireMessage");
            core.GuildMercenaryView.CampTitle(p,"Наемники вашего альянса",473);
            var tags=CollectionView.CollectionTags.Where(t=>t!="ready").ToArray();
            for(int i=0;i<tags.Length;i++)
            {
                string tag=tags[i];
                float x=i==0?10:96+(i-1)*32;
                core.GameWindowsPart.WindowButton(p,"HireFilter"+i,i==0?"Все":"",tag==filter?"TabActive":"Tab",
                    x,32,i==0?50:34,27,()=>changeFilter(tag));
                if(i>0) core.GameWindowsPart.WindowArt(p,"Tag_"+tag,x+5,34,24,24);
            }
            var list=core.UiWidgets.Scroll(p,"HireAllies",8,68,465,195,Math.Max(195,((offers.Length+1)/2)*62));
            if(offers.Length==0) core.FirstEpisodePart.EpisodeModalText(list.content,"HireEmpty","Нет наемников",10,82,437,33,14);
            for(int i=0;i<offers.Length;i++)
            {
                var offer=offers[i];
                var hero=offer.hero;
                var unit=portrait(hero.unitId,hero.level,hero.stars);
                float x=i%2*226,y=i/2*62;
                if(offer==chosen) UiWidgets.Box(list.content,"HireSelection",x,y,222,59,FirstEpisodePart.EpisodeIce);
                var face=core.GameWindowsPart.WindowArt(list.content,"MercenarySlot",x+57,y+1,164,56);
                core.FirstEpisodePart.EpisodePortraitCell(list.content,unit,x+2,y+1,55);
                core.FirstEpisodePart.EpisodeModalText(list.content,"HireHeroName"+i,unit.Name,x+63,y+1,151,18,12,TextAnchor.MiddleLeft);
                core.FirstEpisodePart.EpisodeModalText(list.content,"HireOwner"+i,offer.ownerName,x+63,y+20,151,16,11,TextAnchor.MiddleLeft,FirstEpisodePart.EpisodeIce).supportRichText=false;
                string reason=unavailable(offer);
                core.FirstEpisodePart.EpisodeModalText(list.content,"HireOffer"+i,reason??("Мощь: "+offer.power),x+63,y+36,151,20,10,TextAnchor.MiddleLeft,
                    reason==null?Color.white:CampaignCanvas.Gold);
                core.FirstEpisodePart.EpisodeClick(list.content,"HireAlly"+i,x,y,222,60,()=>select(offer),face:face);
            }
            core.GameWindowsPart.WindowArt(p,"Price",13,269,323,26);
            core.FirstEpisodePart.EpisodeModalText(p,"HireRosterNote",string.IsNullOrEmpty(message)?"Использовать наемника можно только 1 раз в сутки":message,
                16,268,317,28,11);
            core.GameWindowsPart.WindowButton(p,"ChooseHireAlly","Выбрать","Green",340,268,120,28,choose,chosen!=null);
        }

        public void ShowCampaignHireConfirmation(CampaignMercenaryOffer offer,EpisodePortrait hero,long gold,long price,
            string reason,string message,bool busy,Action confirm,Action cancel)
        {
            var p=core.GameWindowsPart.OpenGameWindow("CampaignHireConfirmation","CampaignHireConfirm",360,212,cancel,"CampaignHireRoster");
            core.GuildMercenaryView.CampTitle(p,"Подтверждение найма",360);
            core.FirstEpisodePart.EpisodeModalText(p,"HireGold",gold.ToString(),9,6,55,20,10,TextAnchor.MiddleRight,CampaignCanvas.Gold);
            core.FirstEpisodePart.EpisodeArt(p,"Coin",66,8,16,16);
            core.FirstEpisodePart.EpisodePortraitCell(p,hero,42,50,71);
            core.GameWindowsPart.WindowArt(p,"MercenarySlot",115,50,202,76);
            core.FirstEpisodePart.EpisodeModalText(p,"HireConfirmedName",hero.Name,121,50,180,20,13,TextAnchor.MiddleLeft);
            void Row(string key,string label,string value,int y)
            {
                core.FirstEpisodePart.EpisodeModalText(p,key+"Label",label,121,y,82,16,10,TextAnchor.MiddleLeft);
                core.FirstEpisodePart.EpisodeModalText(p,key,value,205,y,106,16,11,TextAnchor.MiddleLeft,FirstEpisodePart.EpisodeIce).supportRichText=false;
            }
            Row("HireConfirmedOwner","Владелец:",offer.ownerName,70);
            Row("HirePower","Мощь:",offer.power.ToString(),87);
            Row("HirePrice","Стоимость:",price.ToString(),104);
            core.FirstEpisodePart.EpisodeModalText(p,"HireStatus",!string.IsNullOrEmpty(message)?message:reason??"Стоимость найма в золоте рассчитывает сервер альянса.",
                15,141,330,28,10);
            core.GameWindowsPart.WindowButton(p,"CancelHirePayment","Отменить","Blue",60,180,118,28,cancel,!busy);
            core.GameWindowsPart.WindowButton(p,"ConfirmCampaignHire","Нанять","Green",180,180,118,28,confirm,!busy && reason==null);
        }
    }
}
