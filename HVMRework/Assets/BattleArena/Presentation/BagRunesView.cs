using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.CityEvents;
using BattleArena.Items;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    internal sealed class BagRunesView
    {

        readonly CampaignCanvas core;
        internal BagRunesView(CampaignCanvas core) => this.core = core;
        internal RawImage RunePicture(RectTransform parent,string name,int family,int quality,float x,float y,float size)
        {
            var image=UiWidgets.Picture(parent,name,x,y,size,size,core.Art("Windows/RuneAtlas"));
            image.uvRect=new Rect((quality-1)/8f,(8-family)/8f,1/8f,1/8f);
            return image;
        }

        internal void RuneBadge(RectTransform parent,HeroRuneStack row,float x,float y)
        {
            core.GameWindowsPart.WindowArt(parent,"RuneLevel",x,y,22,22).name="RuneBadgeFrame";
            core.FirstEpisodePart.EpisodeModalText(parent,"LevelValue",row.level.ToString(),x+3,y+5,16,11,9);
        }

        public void ShowBagRunes(HeroRuneStack[] rows,HeroRuneStack selected,string notice,Action<HeroRuneStack> select,Action manage,Action dissolve)
        {
            float position = core.BagSaleView.BagPosition(InventoryCategory.Runes);
            var window=core.GameWindowsPart.OpenGameWindow("Backpack",selected==null?"BagEmpty":"Bag",480,318,()=>core.BackRequested?.Invoke());
            core.BagSaleView.DrawBagTabs(window,InventoryCategory.Runes);
            if(selected==null)
            {
                core.FirstEpisodePart.EpisodeModalText(window,"Empty","Руны отсутствуют",13,100,454,80,14);
                if(!string.IsNullOrEmpty(notice)) core.FirstEpisodePart.EpisodeModalText(window,"RuneNotice",notice,16,204,448,28,12,color:CampaignCanvas.Gold);
                return;
            }
            core.BagSaleView.inventoryScroll=core.UiWidgets.Scroll(window,"RuneStacks",14,39,231,262,12+(rows.Length+3)/4*54);
            for(int i=0;i<rows.Length;i++)
            {
                var row=rows[i];
                float x=5+(i%4)*55,y=4+(i/4)*54;
                if(row==selected) core.FirstEpisodePart.EpisodeArt(core.BagSaleView.inventoryScroll.content,"ItemMask",x,y,51,51).color=new Color32(61,113,139,255);
                RunePicture(core.BagSaleView.inventoryScroll.content,"RuneIcon",row.group,row.quality,x,y,51);
                RuneBadge(core.BagSaleView.inventoryScroll.content,row,x,y);
                core.FirstEpisodePart.EpisodeModalText(core.BagSaleView.inventoryScroll.content,"Count","×"+row.count,x+7,y+31,43,17,10,TextAnchor.LowerRight);
                core.FirstEpisodePart.EpisodeClick(core.BagSaleView.inventoryScroll.content,$"RuneStack{row.group}-{row.quality}-{row.level}",x,y,51,51,()=>select(row));
            }
            core.BagSaleView.inventoryScroll.verticalNormalizedPosition=position;
            var detail=UiWidgets.Area(window,"RuneDetail",260,45,199,252);
            RunePicture(detail,"SelectedRune",selected.group,selected.quality,0,0,51);
            RuneBadge(detail,selected,0,0);
            core.FirstEpisodePart.EpisodeModalText(detail,"RuneName",selected.Name,60,-2,138,26,12,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(detail,"Available","В наличии:",60,23,80,16,10,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(detail,"RuneCount",selected.count.ToString(),142,23,54,16,10,TextAnchor.MiddleLeft,FirstEpisodePart.EpisodeIce);
            core.FirstEpisodePart.EpisodeModalText(detail,"Level","Уровень:",60,39,80,16,10,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(detail,"RuneLevel",selected.level.ToString(),142,39,54,16,10,TextAnchor.MiddleLeft,FirstEpisodePart.EpisodeIce);
            core.FirstEpisodePart.EpisodeModalText(detail,"RuneDescription",selected.Description,5,62,185,65,11,TextAnchor.UpperLeft);
            if(!string.IsNullOrEmpty(notice)) core.FirstEpisodePart.EpisodeModalText(detail,"RuneNotice",notice,4,140,190,38,11,TextAnchor.MiddleLeft,CampaignCanvas.Gold);
            core.GameWindowsPart.WindowButton(detail,"RuneManage","Улучшить","Green",0,190,199,28,manage);
            core.GameWindowsPart.WindowArt(detail,"Price",0,227,107,26);
            core.FirstEpisodePart.EpisodeModalText(detail,"RunePrice",selected.level==1?"Цена  1":"Цена  —",3,227,77,24,11,TextAnchor.MiddleRight);
            RunePicture(detail,"RefundSpark",8,selected.quality,81,228,22);
            core.GameWindowsPart.WindowButton(detail,"RuneDissolve","Распылить","Blue",109,226,90,28,dissolve,selected.level==1);
        }

        public void ShowRuneManagement(HeroRuneStack[] rows,HeroRuneStack row,int page,Func<int,long> balance,
            Action<HeroRuneStack> select,Action<int> changePage,Action dissolve,Action back)
        {
            var panel=core.GameWindowsPart.OpenGameWindow("RuneManagement","RuneEquipment",480,320,back);
            string[] captions={"Повышение уровня","Повышение качества","Распыление"};
            string[] hints={"Выберите руну для улучшения:","Выберите руны для слияния:","Выберите руну для распыления"};
            for(int i=0;i<captions.Length;i++)
            {
                int tab=i;
                core.GameWindowsPart.WindowButton(panel,"RuneToolsTab"+i,captions[i],i==page?"TabActive":"Tab",8+140*i,5,140,27,()=>changePage(tab));
            }
            core.FirstEpisodePart.EpisodeModalText(panel,"ChooseRune",hints[page],18,35,252,18,11);
            var list=core.UiWidgets.Scroll(panel,"AvailableRunes",16,55,259,246,3+(rows.Length+5)/6*43);
            for(int i=0;i<rows.Length;i++)
            {
                var candidate=rows[i];
                float x=i%6*42,y=i/6*43;
                RunePicture(list.content,"Rune",candidate.group,candidate.quality,x,y,42);
                core.FirstEpisodePart.EpisodeModalText(list.content,"Count","×"+candidate.count,x+8,y+26,32,14,9,TextAnchor.MiddleRight);
                core.FirstEpisodePart.EpisodeClick(list.content,"ToolsRune"+i,x,y,41,42,()=>select(candidate));
            }
            core.FirstEpisodePart.EpisodeModalText(panel,"RuneToolsName",row.Name,289,36,173,22,11);
            RunePicture(panel,"Rune",row.group,row.quality,292,60,51);
            core.FirstEpisodePart.EpisodeModalText(panel,"RuneToolsLevel","Уровень: "+row.level,348,62,112,22,11,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(panel,"RuneToolsGrade","Качество: "+row.quality,348,85,112,22,11,TextAnchor.MiddleLeft);
            if(page==0)
            {
                core.FirstEpisodePart.EpisodeModalText(panel,"Materials","Материалы для улучшения:",289,121,175,25,11);
                int index=0;
                for(int grade=1;grade<=8;grade++)
                {
                    long amount=balance(4009+grade);
                    if(amount==0) continue;
                    float x=296+(index%3)*53,y=145+(index/3)*38;
                    RunePicture(panel,"Spark",8,grade,x,y,33);
                    core.FirstEpisodePart.EpisodeModalText(panel,"Amount","×"+amount,x+11,y+19,41,16,9,TextAnchor.MiddleRight);
                    index++;
                }
                core.FirstEpisodePart.EpisodeModalText(panel,"RuneToolsCondition","Стоимость улучшения пока недоступна.",290,261,172,32,11);
            }
            else if(page==1)
            {
                core.FirstEpisodePart.EpisodeModalText(panel,"RuneToolsCondition","Выберите 4 максимально улучшенные руны одинакового качества для слияния.",291,120,171,71,11);
                core.GameWindowsPart.WindowButton(panel,"RuneMerge","Выполнить слияние","Green",290,269,171,28,null,false);
            }
            else
            {
                core.FirstEpisodePart.EpisodeModalText(panel,"RuneToolsPrice",row.level==1?"За 1 получите:  1":"Цена пока недоступна.",290,126,170,27,11);
                if(row.level==1) RunePicture(panel,"Refund",8,row.quality,418,128,21);
                core.GameWindowsPart.WindowButton(panel,"ToolsDissolve","Распылить","Blue",290,269,171,28,dissolve,row.level==1);
            }
        }

        public void ShowRuneDissolve(HeroRuneStack row,Action<long> confirm,Action back)
        {
            var panel=core.GameWindowsPart.OpenGameWindow("RuneDissolve","Sale",245,221,back);
            core.FirstEpisodePart.EpisodeModalText(panel,"Title","Распылить",32,4,181,25,14);
            RunePicture(panel,"Rune",row.group,row.quality,18,44,51);
            core.FirstEpisodePart.EpisodeModalText(panel,"RuneName",row.Name,82,43,142,27,12,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(panel,"Stock","В наличии:   "+row.count,82,66,142,14,10,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(panel,"UnitPrice","Цена одного:   1",82,79,87,14,10,TextAnchor.MiddleLeft);
            RunePicture(panel,"UnitSpark",8,row.quality,166,74,21);
            core.FirstEpisodePart.EpisodeModalText(panel,"Choose","Выберите сколько распылить",12,97,221,19,11);
            long quantity=1;
            core.GameWindowsPart.WindowButton(panel,"ConfirmRuneDissolve","","Green",13,180,219,28,()=>confirm(quantity));
            var label=panel.Find("ConfirmRuneDissolveLabel").GetComponent<Text>();
            RunePicture(panel,"RefundSpark",8,row.quality,195,182,23);
            core.BagQuantityInputComponent.BagQuantityInput(panel,"Rune",121,row.count,value=>
            {
                quantity=value;
                label.text="Распылить на "+quantity;
            });
        }

        public void ShowValorRuneChoice(ValorPrize node,string condition,Action<int[]> take,Action back)
        {
            var panel=core.GameWindowsPart.OpenGameWindow("ValorRuneChoice","RuneChoice",380,250,back);
            var chosen=new HashSet<int>();
            var title=core.FirstEpisodePart.EpisodeModalText(panel,"RuneChoiceTitle","",16,4,344,24,14,color:CampaignCanvas.Gold);
            int quality=int.Parse(node.tag);
            var markers=new RawImage[7];
            var borders=new RawImage[7];
            Button confirm=null;
            void Refresh()
            {
                title.text=$"Выберите руны   {chosen.Count} / {node.amount}";
                for(int index=0;index<markers.Length;index++)
                    borders[index].enabled=markers[index].enabled=chosen.Contains(index+1);
                confirm.interactable=condition==null && chosen.Count==node.amount;
            }
            for(int i=0;i<7;i++)
            {
                int family=i+1;
                float x=23+i%4*85+(i>=4?42:0),y=32+i/4*82;
                core.GameWindowsPart.WindowArt(panel,"RuneCell",x,y,80,80).color=new Color32(84,74,128,255);
                borders[i]=core.GameWindowsPart.WindowArt(panel,"RuneCellSelected",x,y,80,80);
                RunePicture(panel,"Rune",family,quality,x+15,y+26,51);
                core.FirstEpisodePart.EpisodeModalText(panel,"Family",HeroRuneStack.FamilyName(family),x+3,y+1,74,28,10);
                markers[i]=core.GameWindowsPart.WindowArt(panel,"RuneCheck",x+46,y+51,26,22);
                core.FirstEpisodePart.EpisodeClick(panel,"ChooseRune"+family,x,y,79,77,()=>
                {
                    if(!chosen.Remove(family) && chosen.Count<node.amount) chosen.Add(family);
                    Refresh();
                });
            }
            core.FirstEpisodePart.EpisodeModalText(panel,"RuneChoiceCondition",condition??(node.points+" очков доблести"),15,196,349,16,10);
            confirm=core.GameWindowsPart.WindowButton(panel,"ConfirmRuneChoice","Выбрать","Green",144,214,92,27,()=>take(chosen.OrderBy(g=>g).ToArray()));
            Refresh();
        }
    }
}
