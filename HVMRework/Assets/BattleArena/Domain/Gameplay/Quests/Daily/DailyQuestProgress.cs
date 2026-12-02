using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Quests;
namespace BattleArena.Progression
{
    [Serializable]
    public sealed class DailyClaimLevel
    {
        public int questId, teamLevel;
    }

    [Serializable]
    public sealed class DailyQuestLedger
    {
        public long utcDay;
        public int campaignWins, skillPurchases, arenaBattles, dungeonBattles;
        public int hardWins, expertWins, openedArenaChests, openedWorkshopChests, enchantedEquipment;
        public List<int> claimed = new List<int>();
        public List<string> arenaMatches;
        public List<int> completedTrials;
        public List<DailyClaimLevel> claimLevels;

        public int Progress(int id) => id switch
        {
            DailyQuestCatalog.CampaignWins => campaignWins,
            DailyQuestCatalog.DungeonBattles => dungeonBattles,
            DailyQuestCatalog.SkillPurchases => skillPurchases,
            DailyQuestCatalog.ArenaBattles => arenaBattles,
            DailyQuestCatalog.ArenaChests => openedArenaChests,
            DailyQuestCatalog.HardWins => hardWins,
            DailyQuestCatalog.ExpertWins => expertWins,
            DailyQuestCatalog.EnchantEquipment => enchantedEquipment,
            DailyQuestCatalog.WorkshopChests => openedWorkshopChests,
            _ => completedTrials?.Contains(id) == true ? 1 : 0
        };
    }
}
