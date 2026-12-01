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

    public sealed partial class CampaignView
    {
        public event Action HeroExperienceRequested;
        public event Action<int> PotionRequested;

        public void ShowExperience(string profile, string name, Texture2D portrait, int level, long experience,
            int needed, PotionCard[] potions)
        {
            Open("HeroExperience");
            Picture(screen,"Hall",0,0,Width,Height,Art("Interface/SquadHall"),true);
            Box(screen,"Shade",0,0,Width,Height,new Color32(12,23,32,178));
            TopBar("Опыт героя",profile,true);
            var panel=Box(screen,"ExperiencePanel",145,108,1150,663,Navy).rectTransform;
            Picture(panel,"Portrait",29,22,95,100,portrait);
            Label(panel,"Name",name,145,17,660,51,33,Paper,bold:true);
            Label(panel,"CurrentLevel",$"Уровень {level}    ·    Опыт {experience} / {needed}",145,73,930,48,23,Gold);
            for(int i=0;i<potions.Length;i++)
            {
                var potion=potions[i];
                var row=Box(panel,"Potion"+potion.Id,23,148+i*122,1104,111,PanelLight).rectTransform;
                Picture(row,"Icon",14,11,85,85,potion.Icon);
                Label(row,"Name",potion.Name,118,5,590,50,25,Paper,bold:true);
                Label(row,"Details",$"+{potion.Experience} опыта    ·    В рюкзаке {potion.Owned}",118,54,590,43,20,Muted);
                if(potion.CanUse)
                    ActionButton(row,"UsePotion"+potion.Id,"Использовать",771,27,306,55,()=>PotionRequested?.Invoke(potion.Id),true,true);
                else Label(row,"Reason",potion.Reason,725,14,350,79,19,Muted,TextAnchor.MiddleRight);
            }
        }
    }
}
