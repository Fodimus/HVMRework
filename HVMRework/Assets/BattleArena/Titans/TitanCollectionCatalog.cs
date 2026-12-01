using System;
using System.Linq;
using BattleArena.Combat;
using UnityEngine;

namespace BattleArena.Titans
{
    public sealed class TitanEntry
    {
        public readonly FighterDefinition Fighter;
        public readonly string Name, Element;
        public int Id => Fighter.UnitId;
        internal TitanEntry(FighterDefinition fighter, string name)
        {
            Fighter=fighter;
            Name=name;
            Element=fighter.UnitFields.Text("element[1]");
        }
    }

    public sealed class TitanCollectionCatalog
    {
        public const int OpenLevel=40;
        public static readonly string[] Elements={"time","void","destiny","shadow","sun"};
        [Serializable] sealed class Names { public NameRow[] Rows=Array.Empty<NameRow>(); }
        [Serializable] sealed class NameRow { public int Id=0; public string Name=""; }
        public readonly TitanEntry[] All;
        public readonly FighterCatalog Fighters;

        public TitanCollectionCatalog(FighterCatalog fighters)
        {
            Fighters=fighters;
            var file=Resources.Load<TextAsset>("BattleArena/TitanNames");
            if (!file) throw new InvalidOperationException("Не найдены имена титанов.");
            var names=JsonUtility.FromJson<Names>(file.text).Rows.ToDictionary(x=>x.Id,x=>x.Name);
            All=fighters.Fighters.Where(f=>f.UnitType==5).OrderBy(f=>f.UnitId)
                .Select(f=>new TitanEntry(f,names[f.UnitId])).ToArray();
        }

        public static string ElementName(string key) => key switch
        {
            "time"=>"Время", "void"=>"Пустота", "destiny"=>"Судьба", "shadow"=>"Тень", "sun"=>"Солнце", _=>"Все"
        };
        public TitanEntry[] Filter(string key) => string.IsNullOrEmpty(key) ? All : All.Where(x=>x.Element==key).ToArray();
    }
}
