using System;
using System.IO;
using System.Linq;
using BattleArena.Items;
using UnityEngine;

namespace BattleArena.Progression
{
    [Serializable] public sealed class LoginMonth { public int month, type, hero, stone; }
    [Serializable] public sealed class LoginCalendarDay { public int day, drop_type, quality, count, vip_level, reward_type, reward_id; }
    [Serializable] public sealed class LoginPairRule { public int id, rounds, amount; }

    public sealed class LoginCalendarCatalog
    {
        [Serializable] sealed class Year { public int year; public LoginMonth[] months; }
        [Serializable] sealed class Template { public int id; public LoginCalendarDay[] days; }
        [Serializable] sealed class Item { public int kind, quality, id; }
        [Serializable] sealed class Data { public Year[] Years; public Template[] Types; public LoginPairRule[] Pairs; public Item[] Items; }
        static LoginCalendarCatalog instance;
        readonly Data data;
        LoginCalendarCatalog(Data rows) { data = rows; }

        public static LoginCalendarCatalog Load()
        {
            if (instance != null) return instance;
            var resource = Resources.Load<TextAsset>("BattleArena/LoginCalendar");
            if (!resource) throw new InvalidDataException("Не найден календарь подарков.");
            return instance = new LoginCalendarCatalog(JsonUtility.FromJson<Data>(resource.text));
        }

        public LoginMonth Month(int year, int month) =>
            data.Years.FirstOrDefault(y => y.year == year)?.months.FirstOrDefault(m => m.month == month)
            ?? data.Years.Single(y => y.year == -1).months.Single(m => m.month == -1);
        public LoginCalendarDay[] Days(LoginMonth month) => data.Types.Single(t => t.id == month.type).days;
        public LoginPairRule Pair(int id) => data.Pairs.Single(p => p.id == id);
        public int ItemId(LoginCalendarDay day, LoginMonth month) => day.drop_type == 11 ? month.stone :
            data.Items.FirstOrDefault(v => v.kind == day.drop_type && v.quality == day.quality)?.id ?? 0;
        public string RewardName(LoginCalendarDay day, LoginMonth month)
        {
            if (day.reward_type == 100) return "Сундук с выбором квантов";
            if (day.drop_type == 31) return "Знаки";
            if (day.drop_type == 12) return "Кристаллы";
            if (day.drop_type == 20) return "Энергия";
            return ItemCatalog.Load().TryGetItem(ItemId(day,month), out var item) ? item.Name :
                throw new InvalidDataException("Не найден предмет календаря.");
        }

        static readonly string[] MonthNames = { "январе", "феврале", "марте", "апреле", "мае", "июне",
            "июле", "августе", "сентябре", "октябре", "ноябре", "декабре" };
        public static string MonthName(int month) => MonthNames[month - 1];
    }
}
