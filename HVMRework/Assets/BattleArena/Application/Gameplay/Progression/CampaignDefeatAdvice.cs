using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Collection;
using BattleArena.Items;
using BattleArena.Items.Crafting;
using BattleArena.Pets;
namespace BattleArena.Progression
{

    internal sealed class CampaignDefeatAdvice
    {

        readonly CampaignProgress core;
        internal CampaignDefeatAdvice(CampaignProgress core) => this.core = core;
        public DefeatSuggestion[] DefeatSuggestions(int petId,Func<int,bool> farmable)
        {
            var xp=new DefeatSuggestion(DefeatAction.Experience);
            var evolution=new DefeatSuggestion(DefeatAction.Evolution);
            var skills=new DefeatSuggestion(DefeatAction.Skills);
            var equipment=new DefeatSuggestion(DefeatAction.Equipment);
            var enchant=new DefeatSuggestion(DefeatAction.Enchantment);
            var items=ItemCatalog.Load();
            var grades=EquipmentEnchantmentCatalog.Load();
            var rules=HeroCollectionRules.Load();
            core.campaign.TryGetTeamLevel(core.Profile.teamLevel,out var team);
            foreach(int id in core.Profile.team)
            {
                var hero=core.Profile.Hero(id);
                if(hero==null) continue;
                if(hero.level<team.MaxHeroLevel && core.HeroPotions.GetHeroPotions(id).Sum(p=>p.Owned*p.Experience)>core.HeroExperienceRequired(hero.level)-hero.experience)
                    xp.Offer(id);
                if(hero.stars<rules.MaximumStars) evolution.Offer(id);
                if(FighterCatalog.Load().TryGetFighter(id,out var fighter))
                    for(int i=0;i<fighter.AssignedSkills.Count;i++)
                    {
                        int skillId=fighter.AssignedSkills[i].SkillId;
                        if(skillId!=fighter.BasicSkillId && core.SkillRules.TryGetUpgrade(id,i,hero.level,hero.rank,hero.SkillLevelOverride(skillId),out var quote) && quote.CanIncrease)
                            skills.Offer(id);
                    }
                if(!items.TryGetEquipment(id,hero.rank,out var rank)) continue;
                for(int slot=0;slot<rank.ItemIds.Length;slot++)
                {
                    if(!items.TryGetItem(rank.ItemIds[slot],out var item)) continue;
                    bool worn=hero.equipment!=null && slot<hero.equipment.Length && hero.equipment[slot]==item.Id;
                    if(!worn && equipment.UnitId==0 && hero.level>=item.RequiredHeroLevel &&
                        Obtainable(item.Id,1,new Dictionary<int,long>(),farmable)) equipment.Offer(id);
                    if(worn && core.Profile.teamLevel>=grades.OpenLevel && (grades.Grade(item.Quality)?.Capacity??0)>hero.EquipmentEnchantingComponent.EnchantmentPoints(slot))
                        enchant.Offer(id,slot:slot);
                }
                if(equipment.UnitId==0 && core.HeroRankPromotionComponent.GetRankPromotion(id).CanPromote) equipment.Offer(id);
            }
            var pet=core.Profile.PlayerJourneyPetProgress.GetPet(petId);
            if(pet!=null)
            {
                var catalog=PetCatalog.Load();
                var option=core.PetProgressComponent.GetPetOptions(petId);
                if(pet.level<catalog.MaxLevel(core.Profile.teamLevel) && catalog.Potions.Sum(p=>core.Profile.GetItemCount(p.ItemId)*p.Experience)>option.ExperienceRequired-pet.experience)
                    xp.Offer(petId,true);
                if(catalog.Star(pet.stars+1)!=null) evolution.Offer(petId,true);
                if(PetDevelopment.HasGearMaterials(core.Profile,option.Definition,pet)) equipment.Offer(petId,true);
            }
            return new[]{xp,evolution,skills,equipment,enchant};
        }

        internal bool Obtainable(int itemId,long required,Dictionary<int,long> reserved,Func<int,bool> farmable)
        {
            reserved.TryGetValue(itemId,out long used);
            long take=Math.Min(required,Math.Max(0,core.Profile.GetItemCount(itemId)-used));
            reserved[itemId]=used+take;
            long missing=required-take;
            if(missing==0 || farmable(itemId)) return true;
            if(!EquipmentCraftingCatalog.Load().TryGetRecipe(itemId,out var recipe)) return false;
            return recipe.Ingredients.All(part=>Obtainable(part.ItemId,missing*part.Count,reserved,farmable));
        }
    }
}
