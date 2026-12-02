using System.Collections.Generic;
using System.IO;
using BattleArena.Collection;
using BattleArena.Presentation;
using UnityEngine;
using BattleArena.Ports;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        int skillDetailHero;

        internal Texture2D AssignedSkillIcon(SkillAssignment assignment)
        {
            string key = Path.GetFileNameWithoutExtension(assignment.IconPath ?? "");
            if (string.IsNullOrEmpty(key)) return null;
            if (skillIcons.TryGetValue(key, out var texture)) return texture;
            texture = GameAssets.Load<Texture2D>("BattleArena/SkillIcons/" + key);
            skillIcons[key] = texture;
            return texture;
        }

        HeroSkillLink[] CollectionSkills(FighterDefinition hero)
        {
            var links = new List<HeroSkillLink>(hero.AssignedSkills.Count);
            var owned=progress.Profile.Hero(hero.UnitId);
            for(int i=0;i<hero.AssignedSkills.Count;i++)
            {
                var slot=hero.AssignedSkills[i];
                if (!fighters.TryGetSkill(slot.SkillId, out var skill)) continue;
                var link=new HeroSkillLink { SkillId=skill.Id,Slot=i,Basic=slot.SkillId==hero.BasicSkillId,
                    Name=HeroSkillDetails.ReadName(hero,skill),Icon=AssignedSkillIcon(slot) };
                if(owned!=null && progress.SkillRules.TryGetUpgrade(hero.UnitId,i,owned.level,owned.rank,
                    owned.SkillLevelOverride(skill.Id),out var quote))
                {
                    link.Level=quote.CurrentLevel;
                    link.UnlockRank=quote.UnlockedAtRank;
                    link.UpgradeGold=quote.CanIncrease?quote.GoldCost:0;
                    link.CanTrain=quote.CanIncrease && progress.Profile.coins>=quote.GoldCost &&
                        progress.Profile.skillPoints>=quote.SkillPointCost;
                }
                links.Add(link);
            }
            return links.ToArray();
        }

        void InspectHeroSkill(int skillId)
        {
            int heroId = current switch
            {
                Screen.CollectionHero => collectionHero,
                Screen.Skills => inspectingHero,
                Screen.SkillDetails => skillDetailHero,
                _ => 0
            };
            if (heroId == 0) return;
            if (!fighters.TryGetFighter(heroId, out var hero) || !fighters.TryGetSkill(skillId, out var skill)) return;
            for (int i = 0; i < hero.AssignedSkills.Count; i++)
            {
                var slot = hero.AssignedSkills[i];
                if (slot.SkillId != skillId) continue;
                var info = HeroSkillDetails.Read(hero, i, skill, progress.Profile.Hero(heroId), progress.SkillRules);
                if (current == Screen.CollectionHero)
                    RememberWindowOrigin(Screen.SkillDetails, () => ShowCollectionHero(heroId));
                else if (current == Screen.Skills)
                    RememberWindowOrigin(Screen.SkillDetails, () => ShowSkills(heroId));
                skillDetailHero = heroId;
                current = Screen.SkillDetails;
                view.IndividualSkillView.ShowIndividualSkill(ProfileText(), heroId, hero.DisplayName, OwnedHeroPortrait(heroId), CollectionSkills(hero),
                    AssignedSkillIcon(slot), info);
                return;
            }
        }
    }
}
