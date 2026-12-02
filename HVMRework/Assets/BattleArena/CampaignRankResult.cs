using System;
using System.Collections.Generic;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Presentation;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena
{
    internal sealed class CampaignRankResult
    {

        readonly CampaignGame core;
        internal CampaignRankResult(CampaignGame core) => this.core = core;
        internal void ShowRankResult(int previousRank,int beforePower)
        {
            var hero=core.progress.Profile.Hero(core.inspectingHero);
            if(!core.fighters.TryGetFighter(core.inspectingHero,out var unit)) throw new InvalidOperationException("Не найден герой.");
            // The original fusion receipt compares the permanent ranks with no gear in either projection.
            BattleFighter Project(int rank) => new BattleFighter(core.fighters,unit,1,hero.level,hero.stars,false,false,0,1,1,
                Array.Empty<int>(),new CampaignRankStats(),_=>false,rank,(id,skill)=>hero.SkillLevelOverride(skill),
                petBond:core.CampaignArena.PetBondFor(hero.unitId));
            var old=Project(previousRank);
            var promoted=Project(hero.rank);
            var stats=new List<(string Name,int Value,int Delta)>();
            void Add(string title,float before,float after)
            {
                int value=Mathf.FloorToInt(after+.5f);
                int delta=value-Mathf.FloorToInt(before+.5f);
                if (delta!=0 || title=="Здоровье") stats.Add((title,value,delta));
            }
            Add("Здоровье",old.MaxHealth,promoted.MaxHealth);
            Add("Сила",old.Strength,promoted.Strength);
            Add("Интеллект",old.Intelligence,promoted.Intelligence);
            Add("Ловкость",old.Agility,promoted.Agility);
            Add("Физ. атака",old.Attack,promoted.Attack);
            Add("Маг. сила",old.Magic,promoted.Magic);
            foreach(var (key,label) in new[]{
                ("PHYSICAL_ARMOR","Броня"),("MAGIC_RESISTANCE","Сопр. магии"),("PHYSICAL_CRIT","Физ. крит"),
                ("MAGICAL_CRIT","Маг. крит"),("HP_RECOVERY","Восст. здоровья"),("ENERGY_RECOVERY","Восст. энергии"),
                ("DODGE","Уклонение"),("HIT","Меткость"),("PHYSICAL_ARMOR_PENETRATION","Пробивание брони"),
                ("IGNORE_MAGIC_RESISTANCE","Маг. пробитие"),("VAMPIREV","Кража здоровья"),("HEAL","Исцеление"),
                ("REDUCE_ENERGY_CONSUMPTION","Экономия энергии"),("ENERGY_SUPPLY","Энергия в секунду"),
                ("HEALTH_SUPPLY","Здоровье в секунду"),("HASTEV","Скорость атаки")})
                Add(label,old.GetAttribute(key),promoted.GetAttribute(key));
            var unlocked=new List<HeroSkillLink>();
            foreach(var slot in unit.AssignedSkills)
                if(slot.SkillId!=unit.BasicSkillId && slot.Fields.TryGetNumber("unlock",out var threshold) &&
                    threshold>previousRank && threshold<=hero.rank && core.fighters.TryGetSkill(slot.SkillId,out var skill))
                    unlocked.Add(new HeroSkillLink{SkillId=skill.Id,Name=skill.DisplayName,Icon=core.CampaignSkillDetails.AssignedSkillIcon(slot)});
            core.current=CampaignGameScreen.RankResult;
            int power=(int)Math.Floor(global::BattleArena.Progression.SpaceportNetworkProgress.PortHeroPower(core.progress.Profile,hero));
            var portrait=new EpisodePortrait {Id=hero.unitId,Name=unit.DisplayName,Level=hero.level,
                Stars=hero.stars,Image=core.CampaignCollection.OwnedHeroPortrait(hero.unitId)};
            core.view.EquipmentView.ShowRankResult(portrait,hero.rank,power,power-beforePower,stats.ToArray(),unlocked.ToArray());
        }
    }
}
