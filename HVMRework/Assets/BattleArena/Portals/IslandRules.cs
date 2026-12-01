using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Items;
using UnityEngine;

namespace BattleArena.Portals
{
    [Serializable] public sealed class IslandDrop
    {
        public int ItemId, Min, Max;
        public string Display => (ItemCatalog.Load().TryGetItem(ItemId,out var item) ? item.Name : $"№{ItemId}")+
            (Min==Max ? $" ×{Min}" : $" ×{Min}–{Max}");
    }

    [Serializable] public sealed class IslandStageRule
    {
        public int Id, Tier, RequiredLevel, TeamXp, HeroXp;
        public IslandDrop[] Rewards;
    }

    [Serializable] public sealed class IslandRule
    {
        public int Id, QuestId, Limit;
        public string Name;
        public bool[] Days;
        public IslandStageRule[] Stages;
        public bool IsActive(long day) => Days[IslandRules.Weekday(day)];
        public string Schedule => string.Join(", ",IslandRules.DayNames.Where((name,i)=>Days[i]));
    }

    public static class IslandRules
    {
        internal static int Weekday(long day) => (int)((day+3)%7+7)%7;
        internal static readonly string[] DayNames={"пн","вт","ср","чт","пт","сб","вс"};
        [Serializable] sealed class Data { public IslandRule[] Islands; }
        static Dictionary<int,(IslandRule island,IslandStageRule stage)> byStage;
        public static (IslandRule island,IslandStageRule stage) Get(int id)
        {
            if (byStage==null)
            {
                var text=Resources.Load<TextAsset>("BattleArena/IslandRules");
                if (!text) throw new InvalidOperationException("Нет правил порталов.");
                byStage=JsonUtility.FromJson<Data>(text.text).Islands.SelectMany(i=>i.Stages.Select(s=>(island:i,stage:s)))
                    .ToDictionary(r=>r.stage.Id);
            }
            return byStage.TryGetValue(id,out var result) ? result : throw new ArgumentOutOfRangeException(nameof(id));
        }
        public static long Today
        {
            get
            {
#if UNITY_EDITOR || DEVELOPMENT_BUILD
                if (verificationDay.HasValue) return verificationDay.Value;
#endif
                return DateTimeOffset.UtcNow.ToUnixTimeSeconds()/86400;
            }
        }
#if UNITY_EDITOR || DEVELOPMENT_BUILD
        static long? verificationDay;
        public static IDisposable UseVerificationDay(long day)
        {
            var scope=new DayScope{previous=verificationDay};
            verificationDay=day;
            return scope;
        }
        sealed class DayScope : IDisposable
        {
            public long? previous;
            public void Dispose()=>verificationDay=previous;
        }
#endif
    }
}
