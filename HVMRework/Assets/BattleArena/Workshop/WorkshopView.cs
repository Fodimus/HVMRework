using System;
using System.Collections.Generic;
using BattleArena.Collection;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    internal sealed class WorkshopView
    {

        readonly CampaignCanvas core;
        internal WorkshopView(CampaignCanvas core) => this.core = core;
        internal         readonly Dictionary<int,Text> workshopTimers = new();
        internal         readonly RawImage[] workshopPortraits=new RawImage[3];
        internal         readonly RawImage[] incomingPortraits=new RawImage[3];
        internal         readonly Text[] workshopNames=new Text[3];
        internal Func<int,Texture2D> workshopPortrait;
        internal const double WorkshopPortraitSeconds=7.2;
        internal         const double WorkshopFadeSeconds=1.4;
        internal double workshopPreviewStart;
        internal int[] workshopLegendIds;
        internal int workshopFirstPortrait;

        public void ShowWorkshop(string profile,WorkshopCard[] cards,long now,long gold,long gems,string notice,
            Action<WorkshopCard,int,bool,int> open,Action lastReward,Func<int,Texture2D> portrait)
        {
            core.HeroDetailsView.HeroBackdrop("Workshop","Мастерская сундуков",profile,"Interface/WorkshopHall");
            core.UiWidgets.Label(core.screen,"WorkshopWallet",$"Кристаллы · {gems:N0}",62,103,265,50,23,CampaignCanvas.Gold,bold:true);
            core.UiWidgets.Label(core.screen,"WorkshopNotice",notice,336,103,690,50,20,CampaignCanvas.Paper,TextAnchor.MiddleCenter);
            if (lastReward!=null)
                core.UiWidgets.ActionButton(core.screen,"LastWorkshopLoot","Последняя награда",1075,106,300,46,lastReward);
            workshopTimers.Clear();
            workshopPortrait=portrait;
            workshopPreviewStart=Time.unscaledTimeAsDouble;
            workshopLegendIds=null;
            workshopFirstPortrait=-1;
            for (int i=0;i<cards.Length;i++)
            {
                var card=cards[i];
                var offer=card.Offer;
                var tile=UiWidgets.Box(core.screen,"WorkshopChest"+offer.ChestId,58+449*i,171,426,562,CampaignCanvas.Panel).rectTransform;
                UiWidgets.Box(tile,"Edge",0,0,426,3,CampaignCanvas.Brass);
                core.UiWidgets.Label(tile,"Name",DailyChestView.JournalChestName(offer.ChestId),14,18,398,55,30,CampaignCanvas.Gold,TextAnchor.MiddleCenter,true);
                workshopTimers[offer.ChestId]=core.UiWidgets.Label(tile,"FreeTimer",null,16,75,394,48,22,CampaignCanvas.Paper,TextAnchor.MiddleCenter);
                UiWidgets.Picture(tile,"ChestIcon",128,137,170,168,core.DailyChestView.JournalChestIcon(offer.ChestId));
                if (card.FeaturedHeroes != null && card.FeaturedHeroes.Length > 0)
                {
                    workshopLegendIds=card.FeaturedHeroes;
                    for (int h=0;h<3;h++)
                    {
                        workshopPortraits[h]=core.UiWidgets.Portrait(tile,53+h*133,303,53,null);
                        incomingPortraits[h]=UiWidgets.Picture(workshopPortraits[h].rectTransform,"NextPortrait",0,0,53,53,null);
                        workshopNames[h]=core.UiWidgets.Label(tile,"LegendName"+h,"",14+h*133,358,130,33,17,CampaignCanvas.Muted,TextAnchor.MiddleCenter);
                    }
                }
                else core.UiWidgets.Label(tile,"ArenaLevel","Арена · уровень "+card.Level,17,318,392,52,22,CampaignCanvas.Muted,TextAnchor.MiddleCenter);
                bool ready=card.FreeReady(now);
                int price=offer.Price(card.Level,false);
                long wallet=offer.Currency==1 ? gold : gems;
                string coin=offer.Currency==1 ? " золота" : " кристаллов";
                core.UiWidgets.ActionButton(tile,"WorkshopOpen"+offer.ChestId,ready ? "Открыть бесплатно" : price.ToString("N0")+coin,
                    28,399,370,63,()=>open(card,1,ready,ready ? 0 : price),ready || wallet>=price,true);
                if (offer.PackSize>1 && !ready)
                {
                    int packPrice=offer.Price(card.Level,true);
                    core.UiWidgets.ActionButton(tile,"WorkshopPack"+offer.ChestId,$"{offer.PackSize} шт. · {packPrice:N0}"+coin,
                        28,477,370,54,()=>open(card,offer.PackSize,false,packPrice),wallet>=packPrice);
                }
            }
            UpdateWorkshopTimers(cards,now);
            PaintWorkshopPortraits(0);
        }

        public void AnimateWorkshopPortraits() => PaintWorkshopPortraits(Time.unscaledTimeAsDouble-workshopPreviewStart);

        internal void PaintWorkshopPortraits(double elapsed)
        {
            var ids=workshopLegendIds;
            if (ids==null || ids.Length==0) return;
            elapsed=Math.Max(0,elapsed);
            long group=(long)(elapsed/WorkshopPortraitSeconds);
            int first=(int)(group%ids.Length*3%ids.Length);
            double phase=elapsed-group*WorkshopPortraitSeconds;
            float alpha=Mathf.Clamp01((float)((phase-WorkshopPortraitSeconds+WorkshopFadeSeconds)/WorkshopFadeSeconds));
            for (int i=0;i<3;i++)
            {
                var next=incomingPortraits[i];
                if (first!=workshopFirstPortrait)
                {
                    int id=ids[(first+i)%ids.Length];
                    workshopPortraits[i].texture=workshopPortrait(id);
                    workshopPortraits[i].enabled=workshopPortraits[i].texture!=null;
                    next.texture=workshopPortrait(ids[(first+i+3)%ids.Length]);
                    next.enabled=next.texture!=null;
                    if (HeroCollectionRules.Load().TryGetHero(id,out var entry)) workshopNames[i].text=entry.Name;
                }
                next.color=new Color(1,1,1,alpha);
            }
            workshopFirstPortrait=first;
        }

        public void UpdateWorkshopTimers(WorkshopCard[] cards,long now)
        {
            foreach (var card in cards)
            {
                if (!workshopTimers.TryGetValue(card.Offer.ChestId,out var label) || !label) continue;
                var delay=TimeSpan.FromSeconds(Math.Max(0,card.NextFree-now));
                if (card.FreeReady(now))
                    label.text=card.Offer.FreePerDay>0 ? $"Бесплатно · {card.FreeLeft}/{card.Offer.FreePerDay}" : "Бесплатное открытие доступно";
                else label.text="Бесплатно через " +
                    (delay.Days>0 ? $"{delay.Days} д. {delay.Hours} ч." : $"{(int)delay.TotalHours:D2}:{delay.Minutes:D2}:{delay.Seconds:D2}");
            }
        }
    }
}
