using System.Collections.Generic;
using System.IO;
using BattleArena.Collection;
using BattleArena.Presentation;
using UnityEngine;
using BattleArena.Ports;

namespace BattleArena
{
    internal sealed class CampaignSkillDetails
    {

        readonly CampaignScene core;
        internal CampaignSkillDetails(CampaignScene core) => this.core = core;
        internal int skillDetailHero;

        internal Texture2D AssignedSkillIcon(SkillAssignment assignment)
        {
            string key = Path.GetFileNameWithoutExtension(assignment.IconPath ?? "");
            if (string.IsNullOrEmpty(key)) return null;
            if (core.skillIcons.TryGetValue(key, out var texture)) return texture;
            texture = GameAssets.Load<Texture2D>("BattleArena/SkillIcons/" + key);
            core.skillIcons[key] = texture;
            return texture;
        }

        internal HeroSkillLink[] CollectionSkills(FighterDefinition hero)
        {
            var links = new List<HeroSkillLink>(hero.AssignedSkills.Count);
            var owned=core.progress.Profile.Hero(hero.UnitId);
            for(int i=0;i<hero.AssignedSkills.Count;i++)
            {
                var slot=hero.AssignedSkills[i];
                if (!core.fighters.TryGetSkill(slot.SkillId, out var skill)) continue;
                var link=new HeroSkillLink { SkillId=skill.Id,Slot=i,Basic=slot.SkillId==hero.BasicSkillId,
                    Name=HeroSkillDetails.ReadName(hero,skill),Icon=AssignedSkillIcon(slot) };
                if(owned!=null && core.progress.SkillRules.TryGetUpgrade(hero.UnitId,i,owned.level,owned.rank,
                    owned.SkillLevelOverride(skill.Id),out var quote))
                {
                    link.Level=quote.CurrentLevel;
                    link.UnlockRank=quote.UnlockedAtRank;
                    link.UpgradeGold=quote.CanIncrease?quote.GoldCost:0;
                    link.CanTrain=quote.CanIncrease && core.progress.Profile.coins>=quote.GoldCost &&
                        core.progress.Profile.skillPoints>=quote.SkillPointCost;
                }
                links.Add(link);
            }
            return links.ToArray();
        }

        internal void InspectHeroSkill(int skillId)
        {
            int heroId = core.current switch
            {
                CampaignScreen.CollectionHero => core.CampaignCollection.collectionHero,
                CampaignScreen.Skills => core.inspectingHero,
                CampaignScreen.SkillDetails => skillDetailHero,
                _ => 0
            };
            if (heroId == 0) return;
            if (!core.fighters.TryGetFighter(heroId, out var hero) || !core.fighters.TryGetSkill(skillId, out var skill)) return;
            for (int i = 0; i < hero.AssignedSkills.Count; i++)
            {
                var slot = hero.AssignedSkills[i];
                if (slot.SkillId != skillId) continue;
                var info = HeroSkillDetails.Read(hero, i, skill, core.progress.Profile.Hero(heroId), core.progress.SkillRules);
                if (core.current == CampaignScreen.CollectionHero)
                    core.CampaignWindowNavigation.RememberWindowOrigin(CampaignScreen.SkillDetails, () => core.CampaignCollection.ShowCollectionHero(heroId));
                else if (core.current == CampaignScreen.Skills)
                    core.CampaignWindowNavigation.RememberWindowOrigin(CampaignScreen.SkillDetails, () => core.HeroSkillsScreen.ShowSkills(heroId));
                skillDetailHero = heroId;
                core.current = CampaignScreen.SkillDetails;
                core.view.IndividualSkillView.ShowIndividualSkill(core.CampaignFlow.ProfileText(), heroId, hero.DisplayName, core.CampaignCollection.OwnedHeroPortrait(heroId), CollectionSkills(hero),
                    AssignedSkillIcon(slot), info);
                return;
            }
        }
    }
}
