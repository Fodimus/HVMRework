using BattleArena.Collection;
using BattleArena.Items;
using BattleArena.Items.Crafting;
using BattleArena.Progression;

namespace BattleArena.Campaign
{
    public sealed class StageTrophyDetails
    {
        public int RequiredLevel, TargetCount;
        public bool ShowStock;
        public string Description;

        internal static StageTrophyDetails Read(ItemDefinition item,PlayerJourney player)
        {
            var details=new StageTrophyDetails {
                RequiredLevel=item.Category is 1 or 2 or 6 ? item.RequiredHeroLevel : 0,
                ShowStock=item.Category!=10,
                Description=item.Category is 2 or 4 or 7 or 8 or 9 or 10 ? item.Description : null
            };
            if(item.Category==2 && EquipmentCraftingCatalog.Load().TryGetFragmentRecipe(item.Id,out var recipe))
                details.TargetCount=recipe.Ingredients[0].Count;
            if(item.Category==4)
            {
                var rules=HeroCollectionRules.Load();
                if(rules.TryGetBySoulStone(item.Id,out var definition))
                {
                    var hero=player.Hero(definition.UnitId);
                    HeroCollectionQuote quote;
                    bool hasTarget=hero==null ? rules.TryGetSummon(definition.UnitId,out quote)
                        : rules.TryGetEvolution(hero.unitId,hero.stars,out quote);
                    if(hasTarget) details.TargetCount=quote.StonesRequired;
                }
            }
            return details;
        }
    }
}
