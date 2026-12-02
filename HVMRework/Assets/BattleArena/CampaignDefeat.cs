using System.Linq;
using BattleArena.Combat;
using BattleArena.Portals;
using BattleArena.Progression;
using BattleArena.Trials;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        void ShowCampaignDefeat()
        {
            string heading=battle.Status==BattleStatus.Draw?"Ничья":battle.RemainingSeconds<=0?"Время вышло":"Поражение";
            var advice=progress.DefeatSuggestions(progress.Profile.pets?.activePetId??0,CanFarmEquipmentItem);
            view.DefeatPart.ShowEpisodeDefeat(heading,advice,OpenDefeatSuggestion,Back);
        }

        bool CanFarmEquipmentItem(int itemId)
        {
            if(ItemSources.ForItem(itemId).Any(source=>progress.IsUnlocked(source.Stage) &&
                (source.Repeat.Count>0 || !progress.Profile.completedStages.Contains(source.Stage.Id)))) return true;
            var portals=TimePortalCatalog.Load().Stages.Select(row=>row.ExerciseId)
                .Concat(TrialPortalCatalog.Load().Islands.Select(row=>row.NodeId));
            foreach(int node in portals)
            {
                var island=IslandRules.Get(node).island;
                if(island.Stages.Any(tier=>tier.Rewards.Any(drop=>drop.ItemId==itemId && drop.Max>0) &&
                    CampaignProgress.IslandEntryRequirement(progress.Profile,island,tier,IslandRules.Today)==null)) return true;
            }
            return false;
        }

        void OpenDefeatSuggestion(DefeatSuggestion suggestion)
        {
            if(current!=Screen.Result || suggestion.UnitId<=0) return;
            int id=suggestion.UnitId;
            if(suggestion.Pet)
            {
                current=Screen.Pets;
                petId=id; petRoom=PetRoom.Detail; petNotice="";
                RememberWindowOrigin(Screen.Pets,ReturnToMap);
                DrawPetBuilding();
                return;
            }
            inspectingHero=collectionHero=id;
            switch(suggestion.Action)
            {
                case DefeatAction.Experience:
                    RememberWindowOrigin(Screen.Potions,ReturnToMap);
                    OpenHeroExperience();
                    break;
                case DefeatAction.Evolution:
                    ShowCollectionHero(id);
                    RememberWindowOrigin(Screen.CollectionHero,ReturnToMap);
                    break;
                case DefeatAction.Skills:
                    RememberWindowOrigin(Screen.Skills,ReturnToMap);
                    ShowSkills(id);
                    break;
                case DefeatAction.Equipment:
                    RememberWindowOrigin(Screen.Equipment,ReturnToMap);
                    ShowEquipment(id);
                    break;
                case DefeatAction.Enchantment:
                    RememberWindowOrigin(Screen.Equipment,ReturnToMap);
                    OpenEnchanting(Screen.Equipment,suggestion.Slot);
                    break;
            }
        }
    }
}
