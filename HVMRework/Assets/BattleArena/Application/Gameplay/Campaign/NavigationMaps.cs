using System;
using System.Linq;
using UnityEngine;
using BattleArena.Tables;
namespace BattleArena.Progression
{
    public sealed partial class PlayerJourney
    {
        public Campaign.LandingMap landingMap;
        public int mapChapter, mapDifficulty;
    }

    public sealed partial class CampaignProgress
    {
        public void RememberMap(Campaign.LandingMap map, int chapter, int difficulty)
        {
            if (Profile.landingMap == map && Profile.mapChapter == chapter && Profile.mapDifficulty == difficulty) return;
            Profile = store.Change(p =>
            {
                p.landingMap = map;
                p.mapChapter = chapter;
                p.mapDifficulty = difficulty;
            });
        }
    }
}
