#nullable disable
using System;
using System.Linq;

namespace BattleArena.Online
{
    public static class GuildRecruitmentRules
    {
        public const int Price = 100;
        public const int Period = 300;
        public const int Required = 3;
        public static readonly string[] Tags = { "active", "international", "newbies", "rating" };

        public static string[] Normalize(string[] tags)
        {
            if (tags == null || tags.Length != Required || tags.Any(t => !Tags.Contains(t)) ||
                tags.Distinct(StringComparer.Ordinal).Count() != Required) return null;
            return tags.ToArray();
        }
    }
}
