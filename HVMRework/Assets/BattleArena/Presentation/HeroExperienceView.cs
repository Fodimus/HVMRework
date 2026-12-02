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

        readonly CampaignView core;
        internal HeroExperienceView(CampaignView core) => this.core = core;
        public  Action HeroExperienceRequested;
        public event Action<int> PotionRequested;

        public void ShowExperience(string profile, string name, Texture2D portrait, int level, long experience,
            int needed, PotionCard[] potions)
        {
            core.Open("HeroExperience");
            CampaignView.Picture(core.screen,"Hall",0,0,CampaignView.Width,CampaignView.Height,core.Art("Interface/SquadHall"),true);
            CampaignView.Box(core.screen,"Shade",0,0,CampaignView.Width,CampaignView.Height,new Color32(12,23,32,178));
            core.TopBar("Опыт героя",profile,true);
            var panel=CampaignView.Box(core.screen,"ExperiencePanel",145,108,1150,663,CampaignView.Navy).rectTransform;
            CampaignView.Picture(panel,"Portrait",29,22,95,100,portrait);
            core.Label(panel,"Name",name,145,17,660,51,33,CampaignView.Paper,bold:true);
            core.Label(panel,"CurrentLevel",$"Уровень {level}    ·    Опыт {experience} / {needed}",145,73,930,48,23,CampaignView.Gold);
            for(int i=0;i<potions.Length;i++)
            {
                var potion=potions[i];
                var row=CampaignView.Box(panel,"Potion"+potion.Id,23,148+i*122,1104,111,CampaignView.PanelLight).rectTransform;
                CampaignView.Picture(row,"Icon",14,11,85,85,potion.Icon);
                core.Label(row,"Name",potion.Name,118,5,590,50,25,CampaignView.Paper,bold:true);
                core.Label(row,"Details",$"+{potion.Experience} опыта    ·    В рюкзаке {potion.Owned}",118,54,590,43,20,CampaignView.Muted);
                if(potion.CanUse)
                    core.ActionButton(row,"UsePotion"+potion.Id,"Использовать",771,27,306,55,()=>PotionRequested?.Invoke(potion.Id),true,true);
                else core.Label(row,"Reason",potion.Reason,725,14,350,79,19,CampaignView.Muted,TextAnchor.MiddleRight);
            }
        }
    }
}
