using System;
using System.Linq;
using UnityEngine;

namespace BattleArena.Campaign
{
    public enum LandingMap { Chapter, City, World }

    [Serializable] public sealed class NavigationLandmark
    {
        public int Id, X, Y, Width, Height, AnchorX, AnchorY, Order;
        public string Name;
    }

    [Serializable] public sealed class NavigationMaps
    {
        public int Width, Height;
        public NavigationLandmark[] Buildings, Chapters;
        static NavigationMaps instance;

        public static NavigationMaps Load()
        {
            if (instance != null) return instance;
            var resource = Resources.Load<TextAsset>("BattleArena/NavigationMaps");
            if (!resource) throw new InvalidOperationException("Карты города и глав не найдены.");
            var maps = JsonUtility.FromJson<NavigationMaps>(resource.text);
            if (maps.Height <= 0 || maps.Width <= 0 || maps.Buildings==null ||
                !maps.Buildings.Select(b=>b.Id).OrderBy(id=>id).SequenceEqual(new[] {1,2,3,4,5,6,7,9,14,15,18,19,22,28}) || maps.Chapters?.Length != 24
                || maps.Chapters.Select(c => c.Id).Distinct().Count() != 24)
                throw new InvalidOperationException("Неверные данные карты.");
            return instance = maps;
        }
    }
}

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
