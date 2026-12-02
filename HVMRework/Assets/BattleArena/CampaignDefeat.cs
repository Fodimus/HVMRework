using System.Linq;
using BattleArena.Combat;
using BattleArena.Portals;
using BattleArena.Progression;
using BattleArena.Trials;

namespace BattleArena
{
    internal sealed class CampaignDefeat
    {

        readonly CampaignScene core;
        internal CampaignDefeat(CampaignScene core) => this.core = core;
        internal void ShowCampaignDefeat()
        {
            string heading=core.battle.Status==BattleStatus.Draw?"Ничья":core.battle.RemainingSeconds<=0?"Время вышло":"Поражение";
            var advice=core.progress.CampaignDefeatAdvice.DefeatSuggestions(core.progress.Profile.pets?.activePetId??0,CanFarmEquipmentItem);
            core.view.DefeatPart.ShowEpisodeDefeat(heading,advice,OpenDefeatSuggestion,core.CampaignFlow.Back);
        }

        internal bool CanFarmEquipmentItem(int itemId)
        {
            if(core.CampaignItemSourceScreen.ItemSources.ForItem(itemId).Any(source=>core.progress.IsUnlocked(source.Stage) &&
                (source.Repeat.Count>0 || !core.progress.Profile.completedStages.Contains(source.Stage.Id)))) return true;
            var portals=TimePortalCatalog.Load().Stages.Select(row=>row.ExerciseId)
                .Concat(TrialPortalCatalog.Load().Islands.Select(row=>row.NodeId));
            foreach(int node in portals)
            {
                var island=IslandRules.Get(node).island;
                if(island.Stages.Any(tier=>tier.Rewards.Any(drop=>drop.ItemId==itemId && drop.Max>0) &&
                    global::BattleArena.Progression.IslandJourney.IslandEntryRequirement(core.progress.Profile,island,tier,IslandRules.DayAt(core.progress.UnixNow))==null)) return true;
            }
            return false;
        }

        internal void OpenDefeatSuggestion(DefeatSuggestion suggestion)
        {
            if(core.current!=CampaignScreen.Result || suggestion.UnitId<=0) return;
            int id=suggestion.UnitId;
            if(suggestion.Pet)
            {
                core.current=CampaignScreen.Pets;
                core.CampaignPetBuilding.petId=id; core.CampaignPetBuilding.petRoom=PetRoom.Detail; core.CampaignPetBuilding.petNotice="";
                core.CampaignWindowNavigation.RememberWindowOrigin(CampaignScreen.Pets,core.CampaignNavigation.ReturnToMap);
                core.CampaignPetBuilding.DrawPetBuilding();
                return;
            }
            core.inspectingHero=core.CampaignCollection.collectionHero=id;
            switch(suggestion.Action)
            {
                case DefeatAction.Experience:
                    core.CampaignWindowNavigation.RememberWindowOrigin(CampaignScreen.Potions,core.CampaignNavigation.ReturnToMap);
                    core.CampaignPotions.OpenHeroExperience();
                    break;
                case DefeatAction.Evolution:
                    core.CampaignCollection.ShowCollectionHero(id);
                    core.CampaignWindowNavigation.RememberWindowOrigin(CampaignScreen.CollectionHero,core.CampaignNavigation.ReturnToMap);
                    break;
                case DefeatAction.Skills:
                    core.CampaignWindowNavigation.RememberWindowOrigin(CampaignScreen.Skills,core.CampaignNavigation.ReturnToMap);
                    core.HeroSkillsScreen.ShowSkills(id);
                    break;
                case DefeatAction.Equipment:
                    core.CampaignWindowNavigation.RememberWindowOrigin(CampaignScreen.Equipment,core.CampaignNavigation.ReturnToMap);
                    core.HeroEquipmentScreen.ShowEquipment(id);
                    break;
                case DefeatAction.Enchantment:
                    core.CampaignWindowNavigation.RememberWindowOrigin(CampaignScreen.Equipment,core.CampaignNavigation.ReturnToMap);
                    core.CampaignEnchanting.OpenEnchanting(CampaignScreen.Equipment,suggestion.Slot);
                    break;
            }
        }
    }
}
