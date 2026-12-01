using System;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;

namespace BattleArena.Quests
{
    [Serializable]
    public sealed class DailyQuestAward
    {
        public int LevelFrom, LevelTo, Gold, TeamExperience;
        public string Text => $"{Gold:N0} золота · {TeamExperience} опыта команды";
    }

    [Serializable]
    public sealed class DailyQuestDefinition
    {
        public int Id, Target, IslandId, GuardianId, DaysMask, MinimumTeamLevel;
        public bool ShowLocked, ChestPoint;
        public DailyQuestAward[] Awards;
        public string Title, Description, Unlock;
        public bool IsActive(long day) => GuardianId != 0 ? (DaysMask & (1 << Portals.IslandRules.Weekday(day))) != 0 :
            IslandId==0 || Portals.IslandRules.Get(IslandId).island.IsActive(day);
        public bool Available(int teamLevel) => teamLevel >= MinimumTeamLevel && (string.IsNullOrEmpty(Unlock) || Unlock == "chests" ||
            Unlock == "pvp" && teamLevel >= Arena.Training.ArenaTrainingCatalog.Load().RequiredTeamLevel ||
            Unlock == "island_items" && Portals.TimePortalCatalog.Load().IsUnlocked(teamLevel) ||
            Unlock == "enhance" && teamLevel >= 21 ||
            Unlock == "island_resources" && teamLevel >= Trials.TrialPortalCatalog.Load().RequiredTeamLevel ||
            Unlock == "island_guardian" && teamLevel >= Guardians.GuardianIslandCatalog.Load().RequiredTeamLevel);
        public DailyQuestAward AwardAt(int teamLevel) => Awards.First(r => teamLevel >= r.LevelFrom &&
            (r.LevelTo == 0 || teamLevel <= r.LevelTo));
    }

    public static class DailyQuestCatalog
    {
        public const int CampaignWins = 10;
        public const int ArenaBattles = 11;
        public const int SkillPurchases = 13;
        public const int EnchantEquipment = 15, WorkshopChests = 17, ArenaChests = 18, HardWins = 21, ExpertWins = 22;
        public const int DungeonBattles = 35;
        [Serializable] private sealed class Content { public DailyQuestDefinition[] Quests; }
        static DailyQuestDefinition[] entries;

        public static IReadOnlyList<DailyQuestDefinition> All
        {
            get
            {
                if (entries != null) return entries;
                var resource = Resources.Load<TextAsset>("BattleArena/DailyQuests");
                if (resource == null) throw new InvalidOperationException("Отсутствует каталог ежедневных заданий.");
                entries = JsonUtility.FromJson<Content>(resource.text).Quests;
                return entries;
            }
        }

        public static DailyQuestDefinition Get(int id) => All.FirstOrDefault(q => q.Id == id)
            ?? throw new ArgumentOutOfRangeException(nameof(id), "Неизвестное ежедневное задание.");
    }
}
