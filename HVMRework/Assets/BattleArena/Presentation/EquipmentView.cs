using System;
using System.Linq;
using UnityEngine.UI;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed class EquipmentCell
    {
        public string Name, Details;
        public Texture2D Icon;
        public bool Worn, CanEquip, HasCraftingRecipe, HasSource, CanInspectEnchant;
        public int Slot, ItemId;
    }

    internal sealed class EquipmentView
    {

        readonly CampaignCanvas core;
        internal EquipmentView(CampaignCanvas core) => this.core = core;
        public  Action InventoryRequested;
        public event Action<int> EquipmentHeroSelected, EquipSlotRequested, InspectEnchantRequested;
        public  Action<int> RankPromotionRequested;
        public  Action EquipAllRequested, EquipAllConfirmed;
        public event Action RankResultClosed;

        public void ShowEquipment(FighterCard[] heroes, EquipmentCell[] slots, int rank,
            string promotionStatus, bool canPromote)
        {
            var panel=core.GameWindowsPart.OpenGameWindow("Equipment","HeroDetail",480,310,()=>core.BackRequested?.Invoke());
            var hero=heroes.First(h=>h.Selected);
            core.FirstEpisodePart.EpisodeModalText(panel,"Heading",hero.Name,50,1,378,26,14);
            var list=core.UiWidgets.Scroll(panel,"Loadout",287,55,179,198,slots.Length*51);
            core.HeroEquipmentPart.DrawHeroEquipment(panel,hero.Id,hero.Portrait,slots,slot=>
            {
                int index=Array.IndexOf(slots,slot);
                float overflow=list.content.rect.height-list.viewport.rect.height;
                if (overflow>0) list.verticalNormalizedPosition=1-Mathf.Clamp01(index*51/overflow);
            },hero.StarterCostume);
            core.FirstEpisodePart.EpisodeModalText(panel,"Title","Снаряжение",290,31,178,21,12);
            for (int i=0;i<slots.Length;i++)
            {
                var slot=slots[i];
                var row=UiWidgets.Area(list.content,"ItemSlot"+slot.Slot,0,i*51,177,49);
                core.GameWindowsPart.WindowArt(row,"HeroPlate",0,0,177,49);
                UiWidgets.Picture(row,"Icon",3,4,25,24,slot.Icon,true);
                core.FirstEpisodePart.EpisodeModalText(row,"Name",slot.Name,31,1,142,15,10,TextAnchor.MiddleLeft);
                core.FirstEpisodePart.EpisodeModalText(row,"Stats",slot.Details,31,16,142,13,9,TextAnchor.MiddleLeft);
                if (slot.CanEquip)
                    core.GameWindowsPart.WindowButton(row,"Equip"+slot.Slot,"Надеть","Green",30,30,100,18,()=>EquipSlotRequested?.Invoke(slot.Slot));
                else if (slot.Worn && slot.CanInspectEnchant)
                    core.GameWindowsPart.WindowButton(row,"EnchantSlot"+slot.Slot,"Зачарование","Blue",30,30,120,18,()=>InspectEnchantRequested?.Invoke(slot.Slot));
                else if (slot.Worn)
                    core.FirstEpisodePart.EpisodeModalText(row,"Worn","Надето",31,30,133,16,10,TextAnchor.MiddleLeft);
                else
                {
                    if(slot.HasCraftingRecipe)
                        core.GameWindowsPart.WindowButton(row,"Recipe"+slot.Slot,"Рецепт","Blue",28,30,69,18,()=>core.EquipmentCraftingView.SlotRecipeRequested?.Invoke(slot.ItemId));
                    if(slot.HasSource)
                        core.GameWindowsPart.WindowButton(row,"SlotSource"+slot.Slot,"Добыть","Blue",slot.HasCraftingRecipe?99:28,30,70,18,
                            ()=>core.EquipmentSourcesView.EquipmentSourceRequested?.Invoke(slot.ItemId));
                }
            }
            var roster=core.UiWidgets.Scroll(panel,"Heroes",12,247,261,29,29);
            roster.horizontal=true; roster.vertical=false;
            roster.content.SetSizeWithCurrentAnchors(RectTransform.Axis.Horizontal,Mathf.Max(261,heroes.Length*32));
            for(int i=0;i<heroes.Length;i++)
            {
                var member=heroes[i];
                UiWidgets.Picture(roster.content,"Portrait"+member.Id,i*32+3,1,25,25,member.Portrait,true);
                core.FirstEpisodePart.EpisodeArt(roster.content,"HeroFrame",i*32+2,0,27,27);
                core.FirstEpisodePart.EpisodeClick(roster.content,"EquipHero"+member.Id,i*32,0,31,28,()=>EquipmentHeroSelected?.Invoke(member.Id));
            }
            int active=Array.IndexOf(heroes,hero);
            float excess=heroes.Length*32-261;
            if (excess>0) roster.horizontalNormalizedPosition=Mathf.Clamp01((active*32-114)/excess);
            core.FirstEpisodePart.EpisodeModalText(panel,"RankStatus",promotionStatus,12,207,261,37,9);
            if (!canPromote && Array.Exists(slots, s=>s.CanEquip))
                core.GameWindowsPart.WindowButton(panel,"EquipAll","Надеть все","Green",13,278,123,25,()=>EquipAllRequested?.Invoke());
            else core.GameWindowsPart.WindowButton(panel,"Promote","Слияние","Green",13,278,123,25,
                ()=>RankPromotionRequested?.Invoke(rank),canPromote);
            core.GameWindowsPart.WindowButton(panel,"OpenBag","Рюкзак","Blue",143,278,128,25,()=>core.BagSaleView.BagRequested?.Invoke());
            core.GameWindowsPart.WindowButton(panel,"Experience","Опыт","Blue",289,265,84,28,()=>core.HeroExperienceView.HeroExperienceRequested?.Invoke());
            core.GameWindowsPart.WindowButton(panel,"Skills","Навыки","Green",377,265,87,28,()=>core.HeroSkillsView.SkillsRequested?.Invoke());
        }

        public void ShowEquipAll(string profile, string heroName, EquipmentCell[] items)
        {
            int rows=Math.Max(1,(items.Length+4)/5);
            int height=179+51*(rows-1);
            var panel=core.GameWindowsPart.OpenGameWindow("EquipAll","HeroEquipAll"+rows,362,height,()=>core.BackRequested?.Invoke());
            core.FirstEpisodePart.EpisodeModalText(panel,"Heading","Надеть все предметы",29,5,304,22,14);
            core.FirstEpisodePart.EpisodeModalText(panel,"Question","Хотите надеть все доступные предметы на героя?",18,31,326,26,10);
            var caption=core.FirstEpisodePart.EpisodeModalText(panel,"ItemsHeading","Будет использовано:",13,60,336,20,11,color:CampaignCanvas.Gold);
            for(int i=0;i<items.Length;i++)
            {
                var item=items[i];
                float x=24+(i%5)*62, y=87+(i/5)*51;
                var slot=UiWidgets.Area(panel,"Slot"+item.Slot,x,y,59,47);
                var mask=core.FirstEpisodePart.EpisodeArt(slot,"ItemMask",0,0,59,47);
                mask.gameObject.AddComponent<Mask>().showMaskGraphic=false;
                UiWidgets.Picture(mask.rectTransform,"Icon",1,1,57,45,item.Icon,true);
                core.FirstEpisodePart.EpisodeArt(slot,"ItemFrame",0,0,59,47);
                core.FirstEpisodePart.EpisodeClick(slot,"ItemName"+item.Slot,0,0,59,47,()=>caption.text=item.Name);
            }
            core.GameWindowsPart.WindowButton(panel,"ConfirmEquipAll","Надеть","Green",136,height-33,90,28,()=>EquipAllConfirmed?.Invoke());
        }

        public void ShowRankResult(EpisodePortrait hero,int rank,int power,int powerDelta,
            (string Name,int Value,int Delta)[] stats,HeroSkillLink[] skills)
        {
            bool learned=skills.Length>0;
            var panel=core.GameWindowsPart.OpenGameWindow("RankResult",learned?"HeroPromotionSkill":"HeroPromotion",307,255,
                ()=>RankResultClosed?.Invoke());
            core.FirstEpisodePart.EpisodeModalText(panel,"Heading","Слияние",30,5,247,22,14);
            core.FirstEpisodePart.EpisodePortraitCell(panel,hero,51,39,49);
            core.FirstEpisodePart.EpisodeModalText(panel,"PowerLabel","Мощь:",115,42,54,17,10,TextAnchor.MiddleLeft);
            core.GameWindowsPart.WindowArt(panel,"HeroPower",176,44,12,13);
            string Amount(int value,int delta) => delta==0?value.ToString():
                $"{value} <color={(delta>0?"#a4ef50":"#ff785f")}>({delta:+#;-#;0})</color>";
            core.FirstEpisodePart.EpisodeModalText(panel,"Power",Amount(power,powerDelta),190,41,87,18,10,TextAnchor.MiddleLeft)
                .supportRichText=true;
            core.FirstEpisodePart.EpisodeModalText(panel,"FrameTitle","Новая рамка:",115,67,62,17,10,TextAnchor.MiddleLeft);
            var frame=core.GameWindowsPart.WindowArt(panel,"HeroPromotionFrame",176,63,80,26);
            var (rankName,colour)=HeroRankStyle.At(rank);
            frame.color=colour;
            core.FirstEpisodePart.EpisodeModalText(panel,"Rank",rankName,177,63,78,26,11,color:colour);
            int viewport=learned?50:85;
            var scroll=core.UiWidgets.Scroll(panel,"Attributes",16,101,275,viewport,Math.Max(viewport,17*((stats.Length+1)/2)));
            for(int i=0;i<stats.Length;i++)
            {
                var stat=stats[i];
                float x=i%2*139, y=i/2*17;
                core.FirstEpisodePart.EpisodeModalText(scroll.content,"StatName"+i,stat.Name+":",x+5,y,73,16,10,TextAnchor.MiddleLeft);
                core.FirstEpisodePart.EpisodeModalText(scroll.content,"StatValue"+i,Amount(stat.Value,stat.Delta),x+74,y,64,16,10,TextAnchor.MiddleLeft)
                    .supportRichText=true;
            }
            if(learned)
            {
                var name=core.FirstEpisodePart.EpisodeModalText(panel,"Unlocked","Новый навык:",43,151,221,16,10);
                for(int i=0;i<skills.Length;i++)
                {
                    var skill=skills[i];
                    float x=153-skills.Length*23+i*46;
                    UiWidgets.Picture(panel,"NewSkill"+skill.SkillId,x,169,44,39,skill.Icon,true);
                    core.FirstEpisodePart.EpisodeArt(panel,"ItemFrame",x-1,168,46,40).color=colour;
                    core.FirstEpisodePart.EpisodeClick(panel,"NewSkillName"+skill.SkillId,x,169,44,39,()=>name.text=skill.Name);
                }
            }
            core.GameWindowsPart.WindowButton(panel,"RankContinue","OK","Green",111,216,85,28,()=>RankResultClosed?.Invoke());
        }
    }
}
