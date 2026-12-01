using System;
using System.Linq;
using UnityEngine;

namespace BattleArena.Titans
{
    [Serializable] public sealed class TitanMapPoint
    {
        public int Id, Opponent, X, Y, OriginX, OriginY;
        public string Kind;
    }
    [Serializable] public sealed class TitanFlag
    {
        public string Kind;
        public int X,Y,Width,Height;
    }
    [Serializable] public sealed class TitanPotion { public int ItemId,Experience; }
    [Serializable] public sealed class TitanMapCatalog
    {
        public int Width,Height;
        public TitanMapPoint[] Home,Points;
        public TitanFlag[] Markers;
        public TitanPotion[] Potions;
        public static TitanMapCatalog Load()
        {
            var content=Resources.Load<TextAsset>("BattleArena/TitanMaps/Maps");
            if (!content) throw new InvalidOperationException("Отсутствует карта титанов.");
            return JsonUtility.FromJson<TitanMapCatalog>(content.text);
        }
        public TitanFlag Flag(string kind) => Markers.First(m=>m.Kind==kind);
        public static string TypeName(string kind) => kind switch
        {
            "common"=>"Обычный противник", "titans"=>"Титаны", "security"=>"Охрана",
            "guard"=>"Страж", "double_boss"=>"Двойной босс", "main_boss"=>"Главный босс",
            _=>throw new ArgumentException(kind)
        };
        public static string HomeName(int id) => id switch
        {
            1=>"Коллекция титанов", 2=>"Сундуки титанов", 3=>"Карта PvE", 4=>"Инвентарь титанов",
            5=>"Магазин титанов", 7=>"Арена титанов", _=>throw new ArgumentOutOfRangeException(nameof(id))
        };
    }

    public sealed class TitanStockItem
    {
        public int Id, Experience;
        public string Name;
        public long Count;
        public Texture2D Icon;
    }
}
