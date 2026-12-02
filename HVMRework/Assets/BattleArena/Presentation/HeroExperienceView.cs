using System;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed class PotionCard
    {
        public int Id, Experience;
        public long Owned;
        public string Name, Reason;
        public bool CanUse;
        public Texture2D Icon;
    }

    internal sealed class HeroExperienceView
    {

        readonly CampaignCanvas core;
        internal HeroExperienceView(CampaignCanvas core) => this.core = core;
        public  Action HeroExperienceRequested;
        public event Action<int> PotionRequested;

        public void ShowExperience(string profile, string name, Texture2D portrait, int level, long experience,
            int needed, PotionCard[] potions)
        {
            core.Open("HeroExperience");
            UiWidgets.Picture(core.screen,"Hall",0,0,CampaignCanvas.Width,CampaignCanvas.Height,core.Art("Interface/SquadHall"),true);
            UiWidgets.Box(core.screen,"Shade",0,0,CampaignCanvas.Width,CampaignCanvas.Height,new Color32(12,23,32,178));
            core.UiWidgets.TopBar("Опыт героя",profile,true);
            var panel=UiWidgets.Box(core.screen,"ExperiencePanel",145,108,1150,663,CampaignCanvas.Navy).rectTransform;
            UiWidgets.Picture(panel,"Portrait",29,22,95,100,portrait);
            core.UiWidgets.Label(panel,"Name",name,145,17,660,51,33,CampaignCanvas.Paper,bold:true);
            core.UiWidgets.Label(panel,"CurrentLevel",$"Уровень {level}    ·    Опыт {experience} / {needed}",145,73,930,48,23,CampaignCanvas.Gold);
            for(int i=0;i<potions.Length;i++)
            {
                var potion=potions[i];
                var row=UiWidgets.Box(panel,"Potion"+potion.Id,23,148+i*122,1104,111,CampaignCanvas.PanelLight).rectTransform;
                UiWidgets.Picture(row,"Icon",14,11,85,85,potion.Icon);
                core.UiWidgets.Label(row,"Name",potion.Name,118,5,590,50,25,CampaignCanvas.Paper,bold:true);
                core.UiWidgets.Label(row,"Details",$"+{potion.Experience} опыта    ·    В рюкзаке {potion.Owned}",118,54,590,43,20,CampaignCanvas.Muted);
                if(potion.CanUse)
                    core.UiWidgets.ActionButton(row,"UsePotion"+potion.Id,"Использовать",771,27,306,55,()=>PotionRequested?.Invoke(potion.Id),true,true);
                else core.UiWidgets.Label(row,"Reason",potion.Reason,725,14,350,79,19,CampaignCanvas.Muted,TextAnchor.MiddleRight);
            }
        }
    }
}
