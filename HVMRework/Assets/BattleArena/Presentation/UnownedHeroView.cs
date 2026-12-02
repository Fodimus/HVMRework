using System;
using System.Linq;
using BattleArena.Collection;
using BattleArena.Combat;
using BattleArena.Items;
using UnityEngine;
using BattleArena.Ports;

namespace BattleArena.Presentation
{
    internal sealed class UnownedHeroView
    {

        readonly CampaignCanvas core;
        internal UnownedHeroView(CampaignCanvas core) => this.core = core;
        internal void ShowUnownedHero(CollectionDetail detail)
        {
            if (!FighterCatalog.Load().TryGetFighter(detail.Id,out var fighter) ||
                !HeroCollectionRules.Load().TryGetHero(detail.Id,out var entry)) return;
            var window=core.GameWindowsPart.OpenGameWindow("CollectionHero","UnownedHero",480,310,()=>core.BackRequested?.Invoke());
            core.FirstEpisodePart.EpisodeModalText(window,"Name",detail.Name,64,5,157,24,14,
                color:entry.ClassType>0?CampaignCanvas.Gold:Color.white);
            for (int index=1;index<=3 && fighter.UnitFields.TryGetText($"tags[{index}]",out string tag);index++)
                core.GameWindowsPart.WindowArt(window,"Tag_"+tag,7+(index-1)*17,7,18,18);
            core.HeroEquipmentPart.DrawHeroEquipment(window,detail.Id,detail.Portrait,Array.Empty<EquipmentCell>(),null);
            core.FirstEpisodePart.EpisodeModalText(window,"OpeningStars","Открывается на "+detail.InitialStars,12,248,256,21,12);
            core.FirstEpisodePart.EpisodeArt(window,"SmallStar",176,252,14,14);
            core.GameWindowsPart.WindowArt(window,"Price",76,270,136,18);
            float fraction=detail.RequiredStones>0?Mathf.Clamp01((float)detail.Stones/detail.RequiredStones):0;
            if (fraction>0) UiWidgets.Box(window,"FragmentProgress",78,273,132*fraction,12,new Color32(254,113,0,255));
            core.GameWindowsPart.WindowArt(window,entry.ClassType switch {2=>"HeroSourceLegend",3=>"HeroSourceUnique",_=>"HeroSourceNormal"},
                60,266,26,26);
            core.FirstEpisodePart.EpisodeModalText(window,"Quanta",detail.Stones+"/"+detail.RequiredStones,80,270,128,18,11);
            float sourceX=detail.CanPurchase?26:207;
            var source=core.GameWindowsPart.WindowArt(window,"HeroSourceAdd",sourceX,266,25,26);
            core.FirstEpisodePart.EpisodeClick(window,"QuestSource",sourceX,266,25,26,()=>core.HeroDetailsView.StoneSourcesRequested?.Invoke(),face:source);
            if (detail.CanPurchase) core.GameWindowsPart.WindowButton(window,"PurchaseHero","Призвать","Green",213,267,65,26,
                ()=>core.CollectionView.CollectionPurchase?.Invoke());

            bool hasRunes=fighter.UnitFields.TryGetText("rune_tree",out string runeTree) && !string.IsNullOrEmpty(runeTree);
            RectTransform body=null;
            void Tab(int index)
            {
                if (body) { body.gameObject.SetActive(false); global::UnityEngine.Object.Destroy(body.gameObject); }
                body=UiWidgets.Area(window,"PreviewTabs",284,5,190,294);
                void Button(int slot,string name,string image,Action action)
                {
                    float x=2+slot*40;
                    core.GameWindowsPart.WindowButton(body,name,"",slot==index?"TabActive":"Tab",x,0,39,27,action);
                    core.GameWindowsPart.WindowArt(body,image,x+8,4,22,20);
                }
                Button(0,"UnownedSkillsTab","HeroSkillsTab",()=>Tab(0));
                Button(1,"UnownedInfoTab","HeroInfoTab",()=>Tab(1));
                Button(2,"HeroAppearanceTab","HeroSkinTab",()=>core.HeroAppearancesPart.OpenHeroAppearances(detail));
                if (hasRunes) Button(3,"UnownedRunesTab","HeroRunesTab",()=>Tab(3));
                if (index==0) DrawUnownedSkills(body,detail,fighter);
                else if (index==1) DrawUnownedInfo(body,detail,fighter,entry);
                else core.GameWindowsPart.WindowArt(body,"HeroUnownedRuneTree",3,29,180,265);
            }
            Tab(0);
        }

        internal void DrawUnownedSkills(RectTransform parent,CollectionDetail detail,FighterDefinition fighter)
        {
            var list=core.UiWidgets.Scroll(parent,"HeroSkillList",5,30,181,264,detail.Skills.Length*53);
            for (int i=0;i<detail.Skills.Length;i++)
            {
                var skill=detail.Skills[i];
                var tile=UiWidgets.Area(list.content,"SkillRow"+skill.SkillId,0,i*53,177,50);
                core.GameWindowsPart.WindowArt(tile,"HeroPlate",0,0,177,50);
                UiWidgets.Picture(tile,"SkillIcon"+skill.SkillId,3,3,49,44,skill.Icon,true);
                core.FirstEpisodePart.EpisodeModalText(tile,"SkillName"+skill.SkillId,skill.Name,54,2,120,23,11,TextAnchor.MiddleLeft);
                var slot=fighter.AssignedSkills.FirstOrDefault(s=>s.SkillId==skill.SkillId);
                int rank=slot==null?0:(int)slot.Fields.Number("unlock");
                var grade=HeroRankStyle.At(rank);
                string condition=rank>0
                    ? $"Требуется <color=#{ColorUtility.ToHtmlStringRGB(grade.Colour)}>[{grade.Name}]</color>"
                    : "Базовая атака";
                core.FirstEpisodePart.EpisodeModalText(tile,"OpeningRank",condition,54,26,119,20,10,TextAnchor.MiddleLeft,color:CampaignCanvas.Muted)
                    .supportRichText=true;
                core.FirstEpisodePart.EpisodeClick(tile,"InspectSkill"+skill.SkillId,0,0,177,50,()=>core.IndividualSkillView.InspectSkillRequested?.Invoke(skill.SkillId));
            }
        }

        internal void DrawUnownedInfo(RectTransform parent,CollectionDetail detail,FighterDefinition fighter,HeroCollectionEntry entry)
        {
            var list=core.UiWidgets.Scroll(parent,"UnownedInformation",4,30,182,264,264);
            core.GameWindowsPart.WindowArt(list.content,"HeroPlate",0,0,178,73);
            core.FirstEpisodePart.EpisodeModalText(list.content,"InfoHeading","Общие сведения",7,2,164,18,12);
            core.FirstEpisodePart.EpisodeModalText(list.content,"HeroSummary",detail.Summary,
                8,20,161,49,10,TextAnchor.MiddleLeft);
            var catalog=ItemCatalog.Load();
            if (!catalog.TryGetEquipment(detail.Id,entry.InitialRank,out var rank)) return;
            core.GameWindowsPart.WindowArt(list.content,"HeroPlate",0,77,178,66);
            core.FirstEpisodePart.EpisodeModalText(list.content,"GearHeading","Снаряжение",7,79,164,18,12);
            for (int i=0;i<rank.ItemIds.Length;i++)
            {
                if (!catalog.TryGetItem(rank.ItemIds[i],out var item)) continue;
                float x=4+i*28;
                var icon=GameAssets.Load<Texture2D>("BattleArena/ItemIcons/"+item.Icon);
                UiWidgets.Picture(list.content,"GearPreview"+i,x,104,27,26,icon,true);
                core.FirstEpisodePart.EpisodeArt(list.content,"ItemFrame",x,104,27,26);
            }
        }
    }
}
