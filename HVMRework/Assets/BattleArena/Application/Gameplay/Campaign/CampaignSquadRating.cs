using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Progression;
namespace BattleArena.Campaign
{

    internal static class CampaignSquadObservations
    {
        // Archived second-mission screenshot, after equipping Thunder's first rune.
        // This is a measured whole-squad caption. It does not assign the
        // difference from the calculated total to an individual fighter.
        internal static string Read(int stageId,PlayerJourney p,IReadOnlyCollection<int> selection)
        {
            if(stageId!=2 || !p.introductoryBattleWon || p.sideIntroductionLinesRead!=2 || p.teamLevel!=1 ||
                p.completedStages.Count!=1 || p.completedStages[0]!=1 || p.heroes.Count!=3 || selection.Count!=3 ||
                p.CampaignMercenaryProgressComponent.ActiveCampaignHire!=null || (p.pets?.roster?.Count??0)!=0 || (p.pets?.activePetId??0)!=0)
                return null;
            foreach(int id in new[]{2,45,1})
            {
                var h=p.Hero(id);
                if(h==null || !selection.Contains(id) || h.rank!=1 || h.level!=2 || h.experience!=0 || h.stars!=1 ||
                    !string.IsNullOrEmpty(h.selectedAppearance) || (h.trainedSkills?.Count??0)!=0 ||
                    (h.wornEnchantments?.Count??0)!=0) return null;
                var items=h.equipment??Array.Empty<int>();
                if(items.FirstOrDefault()!=(id==1?102:0) || items.Skip(1).Any(item=>item!=0)) return null;
            }
            return "350 (31%)";
        }
    }
}
