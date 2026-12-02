using BattleArena.Progression;
using System;
using System.Linq;
using BattleArena.Collection;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed class CollectionDetail
    {
        public int Id, Cost,RequiredStones,InitialStars,Level,Rank,Stars,Power,NextExperience,SkillPoints,MaxSkillPoints;
        public long Stones,Experience,Gold;
        public int? PowerPercent;
        public string[] TagKeys;
        public string Name, Status, Tags, Price, Source, Action;
        public HeroSkillLink[] Skills;
        public EquipmentCell[] Equipment;
        public bool CanPurchase,Owned,CanPromote;
        public string Summary;
        public string ActiveLook;
        public Func<string,bool> CanWearLook;
        public Action<string> WearLook;
        public Func<HeroParameterValue[]> ReadParameters;
        public Texture2D Portrait;
        public HeroOverviewPage Overview;
        public bool ShowWardrobe,HasRuneTree;
        public Action OpenRuneBag;
        public HeroRelicStack[] HeroRelics;
        public int[] SocketQualities;
        public Action<int> OpenRelic;
    }

    internal sealed class CollectionView
    {

        readonly CampaignCanvas core;
        internal CollectionView(CampaignCanvas core) => this.core = core;
        public  Action CollectionRequested, QuestsRequested, CollectionPurchase;
        public  Action<int> CollectionSelected;
        internal         static readonly string[] CollectionTags = { "", "ready", "elf", "robot", "unholy", "dwarf",
            "ordu", "sea_guards", "beast", "hunter", "light", "fly" };
        internal int tabHero;
        internal OwnedHeroTab ownedHeroTab;

        public void ShowCollectionHero(CollectionDetail detail, Action equipment, Action<int> equipSlot,
            Action<HeroSkillLink> train, Action experience)
        {
            if(!detail.Owned) { core.UnownedHeroView.ShowUnownedHero(detail); return; }
            var panel=core.GameWindowsPart.OpenGameWindow("CollectionHero","HeroDetail",480,310,()=>core.BackRequested?.Invoke());
            core.FirstEpisodePart.EpisodeModalText(panel,"Name",detail.Name,70,4,194,24,14);
            core.GameWindowsPart.WindowArt(panel,"HeroPower",7,6,16,20);
            core.FirstEpisodePart.EpisodeModalText(panel,"Power",detail.Power.ToString(),25,4,54,detail.PowerPercent.HasValue?13:21,11,TextAnchor.MiddleLeft);
            if(detail.PowerPercent is int percent)
            {
                float value=Mathf.Clamp(percent,0,100)/50f;
                var tint=new Color(Mathf.Min(1,2-value),Mathf.Min(1,value),0);
                core.FirstEpisodePart.EpisodeModalText(panel,"PowerPercent","("+percent+"%)",25,16,51,12,10,TextAnchor.MiddleLeft,tint);
            }
            core.FirstEpisodePart.EpisodeClick(panel,"HeroStats",5,4,65,25,()=>core.HeroDetailsView.HeroSheetRequested?.Invoke());
            RectTransform tooltip=null;
            core.HeroEquipmentPart.DrawHeroEquipment(panel,detail.Id,detail.Portrait,detail.Equipment,slot =>
            {
                    if (tooltip) { tooltip.gameObject.SetActive(false); global::UnityEngine.Object.Destroy(tooltip.gameObject); }
                    tooltip=UiWidgets.Area(panel,"SlotInfo",39,151,209,75);
                    core.GameWindowsPart.WindowArt(tooltip,"HeroPlate",0,0,209,75).raycastTarget=true;
                    core.FirstEpisodePart.EpisodeModalText(tooltip,"ItemName",slot.Name,5,2,199,19,12);
                    core.FirstEpisodePart.EpisodeModalText(tooltip,"ItemRequirement",slot.Details,5,21,199,17,9);
                    core.GameWindowsPart.WindowButton(tooltip,"InspectEquipment",slot.CanEquip ? "Надеть" : "Снаряжение",
                        slot.CanEquip ? "Green" : "Blue",47,42,114,26,
                        slot.CanEquip ? () => equipSlot(slot.Slot) : equipment);
                    tooltip.SetAsLastSibling();
            },detail.ActiveLook!=null && detail.ActiveLook.EndsWith("_rare_1",StringComparison.Ordinal));
            int tagX=13;
            foreach(string tag in detail.TagKeys)
            {
                if(!CollectionTags.Contains(tag)) continue;
                core.GameWindowsPart.WindowArt(panel,"Tag_"+tag,tagX,40,22,22);
                tagX+=21;
            }
            core.GameWindowsPart.WindowArt(panel,"Price",78,42,118,17);
            if(detail.NextExperience>0)
                UiWidgets.Box(panel,"ExperienceFill",84,46,106*Mathf.Clamp01((float)detail.Experience/detail.NextExperience),9,new Color32(42,143,211,255));
            core.FirstEpisodePart.EpisodeModalText(panel,"Experience",detail.NextExperience>0?$"{detail.Experience}/{detail.NextExperience}":"Максимум",89,42,101,17,10);
            core.FirstEpisodePart.EpisodeArt(panel,"LevelStar",67,36,30,30);
            core.FirstEpisodePart.EpisodeModalText(panel,"HeroLevel",detail.Level.ToString(),68,37,28,27,11);
            core.GameWindowsPart.WindowButton(panel,"HeroExperience","+","Green",201,37,26,26,experience);
            if(detail.Equipment.Any(slot=>slot.CanEquip))
                core.GameWindowsPart.WindowButton(panel,"CardEquipAll","Надеть все","Green",42,208,95,26,()=>core.EquipmentView.EquipAllRequested?.Invoke());
            else core.GameWindowsPart.WindowButton(panel,"CardPromote","Слияние","Green",42,208,95,26,
                ()=>core.EquipmentView.RankPromotionRequested?.Invoke(detail.Rank),detail.CanPromote);
            core.GameWindowsPart.WindowArt(panel,"Price",153,208,93,26);
            var rank=HeroRankStyle.At(detail.Rank);
            core.FirstEpisodePart.EpisodeModalText(panel,"Status",rank.Name,153,208,93,26,12,color:rank.Colour);
            core.FirstEpisodePart.EpisodeClick(panel,"HeroEquipment",153,208,93,26,equipment);
            bool relics=detail.OpenRelic!=null;
            int filled=FirstEpisodePart.VisibleEpisodeStars(detail.Stars);
            for(int i=0;i<5;i++)
                core.FirstEpisodePart.EpisodeArt(panel,i<filled?FirstEpisodePart.EpisodeStarArt(detail.Stars,"SmallStar"):"EmptyStar",(relics?39:95)+i*18,250,18,18);
            float progressX=relics?14:51,progressW=relics?105:152;
            core.GameWindowsPart.WindowArt(panel,"Price",progressX,275,progressW,18);
            if(detail.RequiredStones>0)
                UiWidgets.Box(panel,"QuantumProgress",progressX+4,279,(progressW-8)*Mathf.Clamp01((float)detail.Stones/detail.RequiredStones),10,new Color32(231,123,20,255));
            core.FirstEpisodePart.EpisodeModalText(panel,"Requirements",detail.RequiredStones>0?$"{detail.Stones}/{detail.RequiredStones}":"Максимум",progressX+5,275,progressW-10,18,10);
            if(detail.CanPurchase)
                core.GameWindowsPart.WindowButton(panel,"PurchaseHero","Эволюция  "+detail.Cost,"Green",relics?12:42,270,relics?126:166,27,()=>CollectionPurchase?.Invoke());
            core.GameWindowsPart.WindowButton(panel,"QuestSource","+","Green",relics?146:212,271,26,26,()=>core.HeroDetailsView.StoneSourcesRequested?.Invoke());
            if(relics) core.HeroRelicSocketView.DrawHeroRelicPanel(panel,detail);
            DrawCollectionTabs(panel,detail,train);
        }

        internal void DrawCollectionTabs(RectTransform window,CollectionDetail detail,Action<HeroSkillLink> train)
        {
            RectTransform body=null;
            void Show(OwnedHeroTab tab)
            {
                if(body) { body.gameObject.SetActive(false); global::UnityEngine.Object.Destroy(body.gameObject); }
                if(tabHero!=detail.Id || ownedHeroTab!=tab) core.CollectionOverviewView.heroInfoScrollPosition=1;
                tabHero=detail.Id;
                ownedHeroTab=tab;
                body=UiWidgets.Area(window,"HeroTabs",0,0,480,310);
                core.CollectionHeroTabs.DrawOwnedHeroTabBar(body,detail,tab,next=>
                {
                    if(next==OwnedHeroTab.Wardrobe) core.HeroAppearancesPart.OpenHeroAppearances(detail);
                    else Show(next);
                });
                if(tab==OwnedHeroTab.Info) DrawCollectionInfo(body,detail);
                else if(tab==OwnedHeroTab.Runes) core.CollectionHeroTabs.DrawOwnedHeroRunes(body,detail);
                else DrawCollectionSkills(body,detail,train);
            }
            Show(tabHero==detail.Id && (ownedHeroTab!=OwnedHeroTab.Runes || detail.HasRuneTree)?ownedHeroTab:OwnedHeroTab.Skills);
        }

        internal void DrawCollectionInfo(RectTransform panel,CollectionDetail detail)
        {
            var page=detail.Overview;
            var scroll=core.UiWidgets.Scroll(panel,"HeroInfoList",290,41,180,256,1);
            var content=scroll.content;
            float y=2;
            RectTransform Section(string name,string title,float height)
            {
                var row=UiWidgets.Area(content,name,0,y,178,height);
                core.GameWindowsPart.WindowArt(row,"HeroSkillRow",0,0,178,height);
                core.FirstEpisodePart.EpisodeModalText(row,name+"Title",title,8,1,162,18,12);
                y+=height+4;
                return row;
            }
            var common=Section("CommonHeading","Общие сведения",65);
            core.FirstEpisodePart.EpisodeModalText(common,"Summary",detail.Summary,8,20,164,43,10,TextAnchor.MiddleLeft);
            var potential=Section("PotentialSection","Потенциал героя",50);
            core.FirstEpisodePart.EpisodeModalText(potential,"PotentialLevel","Уровень "+page.Potential,8,18,88,28,10,TextAnchor.MiddleLeft,CampaignCanvas.Gold);
            core.GameWindowsPart.WindowButton(potential,"OpenHeroPotential","Увеличить",page.PotentialUnlocked?"Green":"HeroGrayButton",
                103,18,70,28,()=>
                {
                    if(page.PotentialUnlocked) page.Open(HeroOverviewTab.Potential);
                    else core.CollectionOverviewView.HeroOverviewTip(panel,"Потенциал героя откроется на уровне команды "+
                        HeroOverviewPage.PotentialTeamLevel+".",260,78,204);
                });
            if(page.HasParagon)
            {
                var paragon=Section("ParagonSection","Возвышение",80);
                core.FirstEpisodePart.EpisodeModalText(paragon,"ParagonBonuses","Бонусы к характеристикам",2,17,174,15,10);
                for(int i=0;i<3;i++)
                    core.FirstEpisodePart.EpisodeModalText(paragon,"ParagonAttribute"+i,HeroOverviewPage.AttributeNames[i]+": "+page.ParagonBonus,
                        8,31+i*12,94,13,10,TextAnchor.MiddleLeft);
                core.GameWindowsPart.WindowButton(paragon,"OpenHeroParagon","Возвысить","Green",103,42,70,28,()=>page.Open(HeroOverviewTab.Paragon));
            }
            var bond=Section("PetBondSection","Связь с хозяином",75);
            if(page.BondedPet==null)
                core.GameWindowsPart.WindowButton(bond,"ChooseHeroPet","Выбрать питомца","Green",45,31,90,28,()=>page.Open(HeroOverviewTab.Pet));
            else
            {
                core.FirstEpisodePart.EpisodePortraitCell(bond,new EpisodePortrait{Id=page.BondedPet.Id,Image=page.BondedPet.Portrait,
                    Level=page.BondedPet.Level,Stars=page.BondedPet.Stars},62,20,50);
                core.FirstEpisodePart.EpisodeClick(bond,"ChooseHeroPet",60,19,54,53,()=>page.Open(HeroOverviewTab.Pet));
                core.GameWindowsPart.WindowArt(bond,"HeroSetupPet",106,19,18,18);
                core.FirstEpisodePart.EpisodeClick(bond,"SetupHeroPet",104,18,23,23,()=>page.Open(HeroOverviewTab.Pet));
            }
            var titan=Section("TitanPatronage","Покровительство",71);
            core.FirstEpisodePart.EpisodeModalText(titan,"NoTitanPatrons","Нет покровителей",15,30,148,28,11);
            var stats=Section("ParametersHeading","Параметры героя",171);
            core.GameWindowsPart.WindowButton(stats,"OpenParameterDetails","i","Blue",150,2,24,17,()=>core.HeroDetailsView.HeroSheetRequested?.Invoke());
            int offset=21;
            foreach(var value in detail.ReadParameters())
            {
                core.HeroDetailsView.HeroParameterLine(stats,"Card"+value.Label,value,8,offset,164,14);
                offset+=14;
            }
            var gearRow=Section("GearHeading","Снаряжение",69);
            foreach(var gear in detail.Equipment)
            {
                float x=3+gear.Slot*28;
                var image=UiWidgets.Picture(gearRow,"RankItem"+gear.Slot,x,27,26,23,gear.Icon,true);
                if(!gear.Worn) image.color=new Color(.62f,.62f,.62f);
                core.FirstEpisodePart.EpisodeArt(gearRow,"ItemFrame",x,27,26,23);
            }
            content.SetSizeWithCurrentAnchors(RectTransform.Axis.Vertical,y);
            scroll.verticalNormalizedPosition=core.CollectionOverviewView.heroInfoScrollPosition;
            scroll.onValueChanged.AddListener(position=>core.CollectionOverviewView.heroInfoScrollPosition=position.y);
        }

        internal void DrawCollectionSkills(RectTransform panel,CollectionDetail detail,Action<HeroSkillLink> train)
        {
            core.GameWindowsPart.WindowArt(panel,"Price",290,38,98,24);
            core.FirstEpisodePart.EpisodeModalText(panel,"SkillPoints","Очки   "+detail.SkillPoints+" / "+detail.MaxSkillPoints,291,38,96,24,10);
            core.GameWindowsPart.WindowArt(panel,"Price",392,38,76,24);
            core.FirstEpisodePart.EpisodeModalText(panel,"Gold",detail.Gold.ToString("N0"),393,38,52,24,10,TextAnchor.MiddleRight);
            core.FirstEpisodePart.EpisodeArt(panel,"Coin",447,41,18,18);
            var sorted=detail.Skills.OrderBy(skill=>skill.Basic).ToArray();
            var skills=core.UiWidgets.Scroll(panel,"HeroSkillList",290,65,180,233,sorted.Length*55);
            for(int i=0;i<sorted.Length;i++)
            {
                var skill=sorted[i];
                var row=UiWidgets.Area(skills.content,"SkillRow"+skill.SkillId,0,i*55,178,52);
                core.GameWindowsPart.WindowArt(row,"HeroSkillRow",0,0,178,52);
                UiWidgets.Picture(row,"SkillIcon"+skill.SkillId,3,4,50,44,skill.Icon,true);
                core.FirstEpisodePart.EpisodeModalText(row,"SkillName"+skill.SkillId,skill.Name,55,3,119,16,12,TextAnchor.MiddleLeft);
                string state=skill.Basic?"Базовая атака":skill.Level>0?"Уровень "+skill.Level:"Требуется ранг "+skill.UnlockRank;
                core.FirstEpisodePart.EpisodeModalText(row,"TrainingState",state,55,20,113,14,10,TextAnchor.MiddleLeft);
                if(!skill.Basic && skill.Level==0) core.GameWindowsPart.WindowArt(row,"HeroSkillLock",32,0,22,22);
                if(skill.UpgradeGold>0)
                {
                    core.FirstEpisodePart.EpisodeArt(row,"Coin",55,35,13,13);
                    core.FirstEpisodePart.EpisodeModalText(row,"UpgradeGold",skill.UpgradeGold.ToString(),70,34,70,15,10,TextAnchor.MiddleLeft);
                }
                core.FirstEpisodePart.EpisodeClick(row,"InspectSkill"+skill.SkillId,0,0,skill.UpgradeGold>0?143:178,52,
                    ()=>core.IndividualSkillView.InspectSkillRequested?.Invoke(skill.SkillId));
                if(skill.UpgradeGold>0) core.GameWindowsPart.WindowButton(row,"TrainHeroSkill"+skill.SkillId,"↑","Green",146,20,27,27,
                    ()=>train(skill),skill.CanTrain);
            }
        }
    }
}
