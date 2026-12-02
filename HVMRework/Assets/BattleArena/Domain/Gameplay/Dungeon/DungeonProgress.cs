using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Dungeon;
namespace BattleArena.Progression
{
    [Serializable]
    public sealed class DungeonBattleResult
    {
        public int floor, coins, teamExperience, returnedEnergy;
        public string token;
        public bool victory;
        public float damage, progress;
    }

    [Serializable]
    public sealed class DungeonHeroVitals
    {
        public int id;
        public float healthFraction, energy;
    }

    [Serializable]
    public sealed class DungeonLedger
    {
        public int floor, floorCoinsEarned, openedChests, revision;
        public long lastResetDay;
        public bool floorCleared, hasTeam;
        public int[] team;
        public List<DungeonHeroVitals> heroes;
        public float[] enemyHealth, enemyMaxHealth;
        public DungeonReward[] chestRewards;
        public List<int> claimedMilestones;
        public DungeonBattleResult lastBattle;
        public int OpenedChestCount => (openedChests & 1) + ((openedChests >> 1) & 1) + ((openedChests >> 2) & 1);
    }
}
