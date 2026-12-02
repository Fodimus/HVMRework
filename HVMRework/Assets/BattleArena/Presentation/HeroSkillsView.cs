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

    internal sealed class HeroSkillsView
    {

        readonly CampaignView core;
        internal HeroSkillsView(CampaignView core) => this.core = core;
        public  Action SkillsRequested;
        public event Action<int> SkillHeroSelected, TrainSkillRequested;

        public void ShowHeroSkills(string profile, FighterCard[] roster, HeroSkillCard[] skills, int points, int limit)
        {
            core.Open("Skills");
            CampaignView.Picture(core.screen, "Hall", 0, 0, CampaignView.Width, CampaignView.Height, core.Art("Interface/SquadHall"), true);
            CampaignView.Box(core.screen, "Shade", 0, 0, CampaignView.Width, CampaignView.Height, new Color32(11,22,32,165));
            core.TopBar("Навыки героев", profile, true);
            core.ActionButton(core.screen,"Experience","Опыт",477,19,112,47,()=>core.HeroExperienceView.HeroExperienceRequested?.Invoke());
            core.ActionButton(core.screen,"Gear","Снаряжение",605,19,200,47,()=>core.EquipmentView.InventoryRequested?.Invoke());
            var list = CampaignView.Box(core.screen,"Heroes",30,108,295,665,CampaignView.Navy).rectTransform;
            core.Label(list,"Title","Герои",18,9,258,53,32,CampaignView.Paper,bold:true);
            var rosterList = core.Scroll(list,"Roster",14,70,267,573,roster.Length*82);
            for (int i=0;i<roster.Length;i++)
            {
                var hero = roster[i];
                var row = CampaignView.Box(rosterList.content,"SkillHero"+hero.Id,0,i*82,262,75,hero.Selected?CampaignView.Teal:CampaignView.PanelLight);
                CampaignView.Picture(row.rectTransform,"Face",5,5,53,65,hero.Portrait);
                core.Label(row.rectTransform,"Name",hero.Name,66,3,190,38,22,CampaignView.Paper,bold:true);
                core.Label(row.rectTransform,"Level",hero.Detail,66,40,192,27,17,CampaignView.Muted);
                CampaignView.ActionOn(row,()=>SkillHeroSelected?.Invoke(hero.Id),true);
            }
            var panel=CampaignView.Box(core.screen,"SkillsPanel",346,108,1064,665,CampaignView.Navy).rectTransform;
            core.Label(panel,"Points",$"Очки навыков   {points} / {limit}",24,10,1005,50,27,CampaignView.Gold,bold:true);
            var scroller=core.Scroll(panel,"SkillsScroll",18,72,1024,575,skills.Length*137);
            for (int i=0;i<skills.Length;i++)
            {
                var skill=skills[i];
                var row=CampaignView.Box(scroller.content,"Skill"+skill.Slot,0,i*137,1015,128,CampaignView.PanelLight);
                CampaignView.Picture(row.rectTransform,"Icon",14,19,78,78,skill.Icon);
                core.Label(row.rectTransform,"Name",skill.Name,106,7,600,38,25,CampaignView.Paper,bold:true);
                core.Label(row.rectTransform,"Inspect","›",704,6,32,40,25,CampaignView.Gold,TextAnchor.MiddleCenter);
                CampaignView.ActionOn(row,()=>core.IndividualSkillView.InspectSkillRequested?.Invoke(skill.SkillId),true);
                core.Label(row.rectTransform,"Description",skill.Description,106,44,636,73,17,CampaignView.Muted);
                core.Label(row.rectTransform,"Level",skill.Level>0?"Ур. "+skill.Level:"Закрыт",752,5,241,32,22,CampaignView.Gold,
                    TextAnchor.MiddleCenter,true);
                if (skill.Available)
                    core.ActionButton(row.rectTransform,"Train"+skill.Slot,skill.Requirement,754,68,239,45,
                        ()=>TrainSkillRequested?.Invoke(skill.Slot),true,true);
                else core.Label(row.rectTransform,"Requirement",skill.Requirement,750,45,249,66,17,CampaignView.Muted,TextAnchor.MiddleCenter);
            }
        }
    }
}
