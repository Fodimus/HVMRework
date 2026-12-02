using System;
using BattleArena.Collection;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    internal sealed class HeroEquipmentPart
    {

        readonly CampaignView core;
        internal HeroEquipmentPart(CampaignView core) => this.core = core;
        // Confirmed default stages from the published hero cards. The client uses gothic
        // when the active skin has no background entry.
        internal         // Confirmed default stages from the published hero cards. The client uses gothic
        // when the active skin has no background entry.
        static string HeroStageTheme(int id) => id switch
        {
            1 or 666 => "vast",
            2 or 45 => "forest",
            _ => "gothic"
        };

        internal void DrawHeroStage(RectTransform parent,int id,float x,float y)
        {
            string theme=HeroStageTheme(id);
            bool premium=HeroCollectionRules.Load().TryGetHero(id,out var hero) && hero.ClassType is 2 or 3;
            core.GameWindowsPart.WindowArt(parent,"HeroStage_"+theme,x,y,274,215);
            core.GameWindowsPart.WindowArt(parent,"HeroStand_"+(premium?"leg":theme),x+86,y+131,102,46);
        }

        internal void DrawHeroEquipment(RectTransform panel,int id,Texture2D portrait,EquipmentCell[] gear,Action<EquipmentCell> select,bool starterCostume=false)
        {
            DrawHeroStage(panel,id,6,30);
            var figure=core.BattleFigureAnimation.Figure(panel,id,0,false,143,177,87,0,starterCostume);
            if (figure==null) core.FirstEpisodePart.EpisodePortraitCell(panel,new EpisodePortrait{Id=id,Image=portrait},99,88,88);
            else
            {
                core.BattleFigureAnimation.windowFigures.Add(figure);
                core.FirstEpisodePart.EpisodeClick(panel,"GreetHero",91,68,105,132,figure.CampaignViewActorMotion.PreviewCheer);
            }
            Vector2[] positions={ new(37,8),new(181,8),new(2,28),new(216,28),new(37,47),new(181,47) };
            foreach (var slot in gear)
            {
                if (slot.Slot<0 || slot.Slot>=positions.Length) continue;
                float x=13+positions[slot.Slot].x, y=97+positions[slot.Slot].y;
                var mask=core.FirstEpisodePart.EpisodeArt(panel,"ItemMask",x,y,44,39);
                mask.gameObject.AddComponent<Mask>().showMaskGraphic=false;
                var icon=CampaignView.Picture(mask.rectTransform,"EquipmentIcon"+slot.Slot,0,0,44,39,slot.Icon,true);
                if (!slot.Worn) icon.color=new Color(.21f,.21f,.21f);
                core.FirstEpisodePart.EpisodeArt(panel,"ItemFrame",x,y,44,39);
                if (!slot.Worn)
                {
                    core.GameWindowsPart.WindowArt(panel,slot.CanEquip?"HeroAddGear":"HeroFindGear",x+15,y+6,14,14);
                    core.FirstEpisodePart.EpisodeModalText(panel,"GearHint"+slot.Slot,slot.CanEquip?"Надеть":"Найти",
                        x+4,y+20,36,12,9,color:slot.CanEquip?new Color32(160,240,94,255):CampaignView.Gold);
                }
                core.FirstEpisodePart.EpisodeClick(panel,"HeroSlot"+slot.Slot,x,y,44,39,()=>select(slot));
            }
        }
    }
}
