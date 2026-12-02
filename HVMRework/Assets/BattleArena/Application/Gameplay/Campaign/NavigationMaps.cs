using System;
using System.Linq;
using UnityEngine;
using BattleArena.Tables;
namespace BattleArena.Progression
{
    internal sealed class PlayerJourneyNavigationMaps
    {

        readonly PlayerJourney core;
        internal PlayerJourneyNavigationMaps(PlayerJourney core) => this.core = core;
    }

    internal sealed class NavigationMapsComponent
    {

        readonly CampaignProgress core;
        internal NavigationMapsComponent(CampaignProgress core) => this.core = core;
        public void RememberMap(Campaign.LandingMap map, int chapter, int difficulty)
        {
            if (core.Profile.landingMap == map && core.Profile.mapChapter == chapter && core.Profile.mapDifficulty == difficulty) return;
            core.Profile = core.store.Change(p =>
            {
                p.landingMap = map;
                p.mapChapter = chapter;
                p.mapDifficulty = difficulty;
            });
        }
    }
}
