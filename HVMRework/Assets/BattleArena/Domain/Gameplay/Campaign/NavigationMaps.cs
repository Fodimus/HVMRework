using System;
using System.Linq;
using BattleArena.Tables;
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
            var maps = GameData.Read<NavigationMaps>("BattleArena/NavigationMaps");
            if (maps.Height <= 0 || maps.Width <= 0 || maps.Buildings==null ||
                !maps.Buildings.Select(b=>b.Id).OrderBy(id=>id).SequenceEqual(new[] {1,2,3,4,5,6,7,9,14,15,18,19,22,28}) || maps.Chapters?.Length != 24
                || maps.Chapters.Select(c => c.Id).Distinct().Count() != 24)
                throw new InvalidOperationException("Неверные данные карты.");
            return instance = maps;
        }
    }
}
