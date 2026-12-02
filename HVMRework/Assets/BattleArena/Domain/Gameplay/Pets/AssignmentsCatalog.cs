using System;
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
}
