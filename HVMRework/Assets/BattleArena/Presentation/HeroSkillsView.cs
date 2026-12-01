using System;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed class HeroSkillCard
    {
        public int SkillId, Slot, Level;
        public string Name, Description, Requirement;
        public Texture2D Icon;
        public bool Available;
    }

    public sealed partial class CampaignView
    {
        public event Action SkillsRequested;
        public event Action<int> SkillHeroSelected, TrainSkillRequested;

        public void ShowHeroSkills(string profile, FighterCard[] roster, HeroSkillCard[] skills, int points, int limit)
        {
            Open("Skills");
            Picture(screen, "Hall", 0, 0, Width, Height, Art("Interface/SquadHall"), true);
            Box(screen, "Shade", 0, 0, Width, Height, new Color32(11,22,32,165));
            TopBar("Навыки героев", profile, true);
            ActionButton(screen,"Experience","Опыт",477,19,112,47,()=>HeroExperienceRequested?.Invoke());
            ActionButton(screen,"Gear","Снаряжение",605,19,200,47,()=>InventoryRequested?.Invoke());
            var list = Box(screen,"Heroes",30,108,295,665,Navy).rectTransform;
            Label(list,"Title","Герои",18,9,258,53,32,Paper,bold:true);
            var rosterList = Scroll(list,"Roster",14,70,267,573,roster.Length*82);
            for (int i=0;i<roster.Length;i++)
            {
                var hero = roster[i];
                var row = Box(rosterList.content,"SkillHero"+hero.Id,0,i*82,262,75,hero.Selected?Teal:PanelLight);
                Picture(row.rectTransform,"Face",5,5,53,65,hero.Portrait);
                Label(row.rectTransform,"Name",hero.Name,66,3,190,38,22,Paper,bold:true);
                Label(row.rectTransform,"Level",hero.Detail,66,40,192,27,17,Muted);
                ActionOn(row,()=>SkillHeroSelected?.Invoke(hero.Id),true);
            }
            var panel=Box(screen,"SkillsPanel",346,108,1064,665,Navy).rectTransform;
            Label(panel,"Points",$"Очки навыков   {points} / {limit}",24,10,1005,50,27,Gold,bold:true);
            var scroller=Scroll(panel,"SkillsScroll",18,72,1024,575,skills.Length*137);
            for (int i=0;i<skills.Length;i++)
            {
                var skill=skills[i];
                var row=Box(scroller.content,"Skill"+skill.Slot,0,i*137,1015,128,PanelLight);
                Picture(row.rectTransform,"Icon",14,19,78,78,skill.Icon);
                Label(row.rectTransform,"Name",skill.Name,106,7,600,38,25,Paper,bold:true);
                Label(row.rectTransform,"Inspect","›",704,6,32,40,25,Gold,TextAnchor.MiddleCenter);
                ActionOn(row,()=>InspectSkillRequested?.Invoke(skill.SkillId),true);
                Label(row.rectTransform,"Description",skill.Description,106,44,636,73,17,Muted);
                Label(row.rectTransform,"Level",skill.Level>0?"Ур. "+skill.Level:"Закрыт",752,5,241,32,22,Gold,
                    TextAnchor.MiddleCenter,true);
                if (skill.Available)
                    ActionButton(row.rectTransform,"Train"+skill.Slot,skill.Requirement,754,68,239,45,
                        ()=>TrainSkillRequested?.Invoke(skill.Slot),true,true);
                else Label(row.rectTransform,"Requirement",skill.Requirement,750,45,249,66,17,Muted,TextAnchor.MiddleCenter);
            }
        }
    }
}
