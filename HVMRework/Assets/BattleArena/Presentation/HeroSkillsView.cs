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

        readonly CampaignCanvas core;
        internal HeroSkillsView(CampaignCanvas core) => this.core = core;
        public  Action SkillsRequested;
        public event Action<int> SkillHeroSelected, TrainSkillRequested;

        public void ShowHeroSkills(string profile, FighterCard[] roster, HeroSkillCard[] skills, int points, int limit)
        {
            core.Open("Skills");
            UiWidgets.Picture(core.screen, "Hall", 0, 0, CampaignCanvas.Width, CampaignCanvas.Height, core.Art("Interface/SquadHall"), true);
            UiWidgets.Box(core.screen, "Shade", 0, 0, CampaignCanvas.Width, CampaignCanvas.Height, new Color32(11,22,32,165));
            core.UiWidgets.TopBar("Навыки героев", profile, true);
            core.UiWidgets.ActionButton(core.screen,"Experience","Опыт",477,19,112,47,()=>core.HeroExperienceView.HeroExperienceRequested?.Invoke());
            core.UiWidgets.ActionButton(core.screen,"Gear","Снаряжение",605,19,200,47,()=>core.EquipmentView.InventoryRequested?.Invoke());
            var list = UiWidgets.Box(core.screen,"Heroes",30,108,295,665,CampaignCanvas.Navy).rectTransform;
            core.UiWidgets.Label(list,"Title","Герои",18,9,258,53,32,CampaignCanvas.Paper,bold:true);
            var rosterList = core.UiWidgets.Scroll(list,"Roster",14,70,267,573,roster.Length*82);
            for (int i=0;i<roster.Length;i++)
            {
                var hero = roster[i];
                var row = UiWidgets.Box(rosterList.content,"SkillHero"+hero.Id,0,i*82,262,75,hero.Selected?CampaignCanvas.Teal:CampaignCanvas.PanelLight);
                UiWidgets.Picture(row.rectTransform,"Face",5,5,53,65,hero.Portrait);
                core.UiWidgets.Label(row.rectTransform,"Name",hero.Name,66,3,190,38,22,CampaignCanvas.Paper,bold:true);
                core.UiWidgets.Label(row.rectTransform,"Level",hero.Detail,66,40,192,27,17,CampaignCanvas.Muted);
                UiWidgets.ActionOn(row,()=>SkillHeroSelected?.Invoke(hero.Id),true);
            }
            var panel=UiWidgets.Box(core.screen,"SkillsPanel",346,108,1064,665,CampaignCanvas.Navy).rectTransform;
            core.UiWidgets.Label(panel,"Points",$"Очки навыков   {points} / {limit}",24,10,1005,50,27,CampaignCanvas.Gold,bold:true);
            var scroller=core.UiWidgets.Scroll(panel,"SkillsScroll",18,72,1024,575,skills.Length*137);
            for (int i=0;i<skills.Length;i++)
            {
                var skill=skills[i];
                var row=UiWidgets.Box(scroller.content,"Skill"+skill.Slot,0,i*137,1015,128,CampaignCanvas.PanelLight);
                UiWidgets.Picture(row.rectTransform,"Icon",14,19,78,78,skill.Icon);
                core.UiWidgets.Label(row.rectTransform,"Name",skill.Name,106,7,600,38,25,CampaignCanvas.Paper,bold:true);
                core.UiWidgets.Label(row.rectTransform,"Inspect","›",704,6,32,40,25,CampaignCanvas.Gold,TextAnchor.MiddleCenter);
                UiWidgets.ActionOn(row,()=>core.IndividualSkillView.InspectSkillRequested?.Invoke(skill.SkillId),true);
                core.UiWidgets.Label(row.rectTransform,"Description",skill.Description,106,44,636,73,17,CampaignCanvas.Muted);
                core.UiWidgets.Label(row.rectTransform,"Level",skill.Level>0?"Ур. "+skill.Level:"Закрыт",752,5,241,32,22,CampaignCanvas.Gold,
                    TextAnchor.MiddleCenter,true);
                if (skill.Available)
                    core.UiWidgets.ActionButton(row.rectTransform,"Train"+skill.Slot,skill.Requirement,754,68,239,45,
                        ()=>TrainSkillRequested?.Invoke(skill.Slot),true,true);
                else core.UiWidgets.Label(row.rectTransform,"Requirement",skill.Requirement,750,45,249,66,17,CampaignCanvas.Muted,TextAnchor.MiddleCenter);
            }
        }
    }
}
