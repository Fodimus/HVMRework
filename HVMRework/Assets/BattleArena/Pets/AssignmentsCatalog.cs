using System;
using UnityEngine;
using BattleArena.Tables;

namespace BattleArena.Pets
{
    [Serializable]
    public sealed class AssignmentDifficulty
    {
        public int Id, Count, Duration, Lifetime, PowerPercent, Scrolls, StoneChance;
        public string Name;
    }

    [Serializable]
    public sealed class AssignmentsCatalog
    {
        public int RequiredLevel, FirstPlace, Limit, Heroes, Cost, MaxKeys, Regeneration, ResetSeconds, PowerVariation;
        public int[] Places;
        public AssignmentDifficulty[] Difficulties;
        static AssignmentsCatalog loaded;
        public static AssignmentsCatalog Load()
        {
            if (loaded != null) return loaded;
            loaded = GameData.Read<AssignmentsCatalog>("BattleArena/PetAssignments");
            return loaded;
        }
    }

    public static class PetAssignmentClock
    {
        public static long Now
        {
            get
            {
#if UNITY_EDITOR || DEVELOPMENT_BUILD
                if (overrideUtc.HasValue) return overrideUtc.Value;
#endif
                return DateTimeOffset.UtcNow.ToUnixTimeSeconds();
            }
        }
#if UNITY_EDITOR || DEVELOPMENT_BUILD
        static long? overrideUtc;
        sealed class Scope : IDisposable
        {
            internal long? Previous;
            public void Dispose() => overrideUtc = Previous;
        }
        public static IDisposable UseVerificationTime(long unixSeconds)
        {
            if (unixSeconds<0) throw new ArgumentOutOfRangeException(nameof(unixSeconds));
            var scope=new Scope { Previous=overrideUtc };
            overrideUtc=unixSeconds;
            return scope;
        }
#endif
    }
}
