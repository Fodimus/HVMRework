using System;

namespace BattleArena.Online
{
    public static class GuildEntryRules
    {
        public const int Capacity = 50, MaxMinFame = 13500, Open = 0, ByRequest = 1, Closed = 2;
        public static readonly string[] Regions = { "any", "en", "ru", "zh", "sp", "fr", "ptbr", "de", "ja", "it", "tr", "ko" };
        static readonly string[] Languages = { "Любой", "Английский", "Русский", "Китайский", "Испанский", "Французский",
            "Португальский", "Немецкий", "Японский", "Итальянский", "Турецкий", "Корейский" };
        public static string Language(string region) => Languages[Math.Max(0, Array.IndexOf(Regions, region))];
        public static string TypeName(int type) => type switch
        {
            Open => "Открытый", ByRequest => "По заявке", Closed => "Закрытый", _ => "Любой"
        };
    }
}
