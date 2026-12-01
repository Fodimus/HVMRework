using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.RegularExpressions;
using UnityEngine;

namespace BattleArena.Items
{
    [Serializable]
    public sealed class HeroRelicSkill
    {
        public int id, index;
        public string name, description;
        public Source[] sources;
        [Serializable] public sealed class Source { public string kind; public int season; public long end; }

        public string SourceText() => sources == null ? "" : string.Join(" · ",
            sources.GroupBy(s => s.kind).Select(group =>
            {
                var last = group.OrderByDescending(s => s.end).First();
                return (last.kind == "tournament" ? "Турнир" : "Бастион") + $", сезон {last.season}";
            }));

        public string Description(string argument)
        {
            var text = Regex.Replace(description ?? "", @"#[0-9a-fA-F]{6}", "");
            return text.Replace("${arg0}", string.IsNullOrWhiteSpace(argument) ? "…" : argument);
        }
    }

    public static class HeroRelicCatalog
    {
        [Serializable] sealed class Data { public HeroRelicSkill[] skills; }
        static Dictionary<int, HeroRelicSkill> bySkill;
        public static HeroRelicSkill Find(int skillId)
        {
            if (bySkill == null)
            {
                var data = Resources.Load<TextAsset>("BattleArena/HeroRelicSkills");
                bySkill = JsonUtility.FromJson<Data>(data.text).skills.ToDictionary(row => row.id);
            }
            return bySkill.TryGetValue(skillId, out var row) ? row : null;
        }
    }
}
