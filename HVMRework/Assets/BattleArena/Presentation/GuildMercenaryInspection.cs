using System;
using System.IO;
using System.Linq;
using BattleArena.Collection;
using BattleArena.Combat;
using BattleArena.Items;
using BattleArena.Online;
using BattleArena.Progression;
using UnityEngine;
using BattleArena.Tables;
using BattleArena.Ports;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        void DrawCampInspection(Action back,Action redraw)
        {
            var offer=campInspected;
            var fighter=FighterCatalog.Load();
            if(offer==null || !fighter.TryGetFighter(offer.hero.unitId,out var definition))
            {
                campPage=CampPage.Alliance;
                redraw();
                return;
            }
            var hero=offer.hero;
            var p=OpenGameWindow("Guilds","MercenaryHeroCard",480,310,back);
            WindowArt(p,"HeroPower",6,6,15,20);
            EpisodeModalText(p,"MercenaryPower",offer.power.ToString(),22,4,46,24,12,TextAnchor.MiddleLeft);
            EpisodeModalText(p,"MercenaryName",definition.DisplayName,71,5,145,24,15);
            DrawHeroStage(p,hero.unitId,6,30);
            var figure=Figure(p,hero.unitId,0,false,143,177,87,0);
            if(figure!=null)
            {
                windowFigures.Add(figure);
                EpisodeClick(p,"GreetMercenary",91,68,105,133,figure.PreviewCheer);
            }
            else EpisodePortraitCell(p,CampFace(hero),99,88,88);
            for(int i=1;definition.UnitFields.TryGetText("tags["+i+"]",out var tag);i++)
                WindowArt(p,"Tag_"+tag,11+(i-1)*17,39,20,20);
            WindowArt(p,"Price",87,43,108,16);
            EpisodeArt(p,"LevelStar",68,37,30,30);
            EpisodeModalText(p,"MercenaryLevel",hero.level.ToString(),68,37,30,29,12);
            var required=GameData.Read<HeroExperienceTable>("BattleArena/HeroExperience").thresholds;
            if(hero.level>0 && hero.level<=required.Length)
                EpisodeModalText(p,"MercenaryExperience","0 / "+required[hero.level-1],91,41,98,18,11);
            var grade=HeroRankStyle.At(hero.rank);
            WindowArt(p,"HeroPromotionFrame",98,208,90,26).color=grade.Colour;
            EpisodeModalText(p,"MercenaryRank",grade.Name,98,208,90,26,12,color:grade.Colour);
            int stars=VisibleEpisodeStars(hero.stars);
            for(int i=0;i<stars;i++)
                EpisodeArt(p,EpisodeStarArt(hero.stars,"SmallStar"),13+(178-stars*21)/2+i*21,257,20,19);
            EpisodeModalText(p,"MercenaryDetail","Владелец: "+offer.ownerName,13,272,178,25,12).supportRichText=false;

            void Popup(string title,string body){campTooltip=title+"\n"+body;redraw();}
            DrawCampGear(p,hero,Popup);
            void Tab(bool stats,string name,string art,float x)
            {
                var face=WindowArt(p,stats==campShowStats?"HeroTabSelected":"HeroTabNormal",x,5,40,27);
                WindowArt(p,art,x+9,10,22,20);
                EpisodeClick(p,name,x,5,40,27,()=>{campShowStats=stats;campTooltip=null;redraw();},face:face);
            }
            Tab(false,"CampSkillsTab","HeroSkillsTab",289);
            Tab(true,"CampStatsTab","HeroInfoTab",327);
            if(campShowStats) DrawCampStats(p,hero,definition,fighter);
            else DrawCampSkills(p,hero,definition,fighter,Popup);

            var entries=CampEntries();
            if(entries.Length>1)
            {
                int index=Array.FindIndex(entries,item=>item.postingId==offer.postingId);
                void Move(int step){campInspected=entries[(index+step+entries.Length)%entries.Length];campTooltip=null;redraw();}
                var prev=WindowArt(p,"MercenaryPrevious",-29,131,29,49);
                var next=WindowArt(p,"MercenaryNext",480,131,29,49);
                EpisodeClick(p,"CampPrevious",-29,131,29,49,()=>Move(-1),face:prev);
                EpisodeClick(p,"CampNext",480,131,29,49,()=>Move(1),face:next);
            }
            if(campTooltip==null) return;
            var tip=Area(p,"CampTip",0,0,480,310);
            EpisodeClick(tip,"DismissCampTip",0,0,480,310,back);
            WindowArt(tip,"HeroPlate",91,85,299,121);
            EpisodeModalText(tip,"CampTipText",campTooltip,99,92,283,106,12).supportRichText=false;
        }

        void DrawCampGear(RectTransform p,NetworkArenaHero hero,Action<string,string> explain)
        {
            var items=ItemCatalog.Load();
            if(!items.TryGetEquipment(hero.unitId,hero.rank,out var rank)) return;
            (int x,int y)[] positions={(50,105),(194,105),(15,125),(229,125),(50,144),(194,144)};
            for(int slot=0;slot<rank.ItemIds.Length && slot<positions.Length;slot++)
            {
                int worn=hero.equipment!=null && slot<hero.equipment.Length?hero.equipment[slot]:0;
                if(!items.TryGetItem(worn>0?worn:rank.ItemIds[slot],out var item)) continue;
                var (x,y)=positions[slot];
                var mask=EpisodeArt(p,"ItemMask",x,y,44,39);
                mask.gameObject.AddComponent<UnityEngine.UI.Mask>().showMaskGraphic=false;
                var icon=Picture(mask.rectTransform,"CampGearIcon"+slot,0,0,44,39,GameAssets.Load<Texture2D>("BattleArena/ItemIcons/"+item.Icon),true);
                if(worn==0) icon.color=new Color(.32f,.32f,.32f);
                EpisodeArt(p,"ItemFrame",x,y,44,39);
                EpisodeClick(p,"CampGear"+slot,x,y,44,39,()=>explain(item.Name,item.Description));
            }
        }

        void DrawCampSkills(RectTransform p,NetworkArenaHero hero,FighterDefinition definition,FighterCatalog catalog,Action<string,string> explain)
        {
            var list=Scroll(p,"CampSkillList",290,41,184,256,definition.AssignedSkills.Count*53);
            for(int i=0;i<definition.AssignedSkills.Count;i++)
            {
                var slot=definition.AssignedSkills[i];
                if(!catalog.TryGetSkill(slot.SkillId,out var skill)) continue;
                bool basic=slot.SkillId==definition.BasicSkillId;
                int rank=(int)slot.Fields.Number("unlock",1);
                int learned=basic?1:hero.skills?.FirstOrDefault(s=>s.skillId==slot.SkillId)?.level??(int)slot.Fields.Number("init_level",1);
                bool locked=!basic && hero.rank<rank;
                string name=HeroSkillDetails.ReadName(definition,skill);
                var row=Area(list.content,"CampSkillRow"+slot.SkillId,0,i*53,178,50);
                WindowArt(row,"HeroPlate",0,0,178,50);
                var icon=Picture(row,"CampSkillIcon"+skill.Id,6,4,50,44,GameAssets.Load<Texture2D>("BattleArena/SkillIcons/"+Path.GetFileNameWithoutExtension(slot.IconPath??"")),true);
                if(locked){icon.color=new Color(.48f,.48f,.48f);WindowArt(row,"HeroSkillLock",31,0,22,22);}
                EpisodeModalText(row,"CampSkillName"+skill.Id,name,58,3,117,20,11,TextAnchor.MiddleLeft);
                var grade=HeroRankStyle.At(rank);
                EpisodeModalText(row,"CampSkillLevel"+skill.Id,locked?"Требуется ["+grade.Name+"]":"Уровень "+learned,58,22,118,21,10,TextAnchor.MiddleLeft,color:locked?(Color)grade.Colour:Color.white);
                EpisodeClick(row,"CampSkill"+skill.Id,0,0,178,50,()=>explain(name,HeroSkillDetails.ReadDescription(skill)));
            }
        }

        void DrawCampStats(RectTransform p,NetworkArenaHero hero,FighterDefinition definition,FighterCatalog catalog)
        {
            var stats=new BattleFighter(catalog,definition,1,hero.level,hero.stars,false,false,0,1,1,hero.equipment,default,
                _=>false,hero.rank,(_,id)=>hero.skills?.FirstOrDefault(s=>s.skillId==id)?.level??-1,
                enchantmentLevels:hero.enchantments,petBond:hero.ToPetBond());
            (string label,string key)[] fields={("Здоровье","HP"),("Сила","STRENGTH"),("Ловкость","AGILITY"),("Интеллект","INTELLIGENCE"),
                ("Физическая атака","PHYSICAL_DAMAGE"),("Магическая сила","MAGIC_STRENGTH"),("Броня","PHYSICAL_ARMOR"),
                ("Сопротивление магии","MAGIC_RESISTANCE"),("Критический удар","PHYSICAL_CRIT"),("Магический крит","MAGICAL_CRIT")};
            var list=Scroll(p,"CampStats",290,41,183,256,fields.Length*26);
            for(int i=0;i<fields.Length;i++)
            {
                var field=fields[i];float top=i*26;
                WindowArt(list.content,"HeroPlate",0,top,177,25);
                EpisodeModalText(list.content,"CampStatName"+i,field.label,5,top,127,25,10,TextAnchor.MiddleLeft);
                EpisodeModalText(list.content,"CampStat"+i,Math.Floor(stats.GetAttribute(field.key)).ToString(),130,top,40,25,11,TextAnchor.MiddleRight);
            }
        }
    }
}
