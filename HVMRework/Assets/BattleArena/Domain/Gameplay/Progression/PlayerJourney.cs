using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using BattleArena.Campaign;
namespace BattleArena.Progression
{

    [Serializable]
    public sealed class LearnedSkill
    {
        public int skillId, level;
    }

    [Serializable]
    public sealed class ItemQuantity
    {
        public int id;
        public long count;
    }

    public enum StageAttemptKind { Campaign, TimePortal, BossRaid, GuardianIsland, TrialPortal, Dungeon, SpaceportPractice, SpaceportNetwork }

    [Serializable]
    public sealed class EquipmentSourceReturn
    {
        public int itemId, heroId, page;
        public int[] recipes;
    }
}
