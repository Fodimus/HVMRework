using System;
using BattleArena.Items;
namespace BattleArena.Progression
{
    public enum HeroRankStatus
    {
        UnknownHero, Ready, InBattle, MaximumRank, LevelRequired, EquipmentRequired
    }

    public readonly struct HeroRankPromotion
    {
        public int CurrentRank { get; }
        public int NextRank { get; }
        public int FilledSlots { get; }
        public int RequiredSlots { get; }
        public int RequiredHeroLevel { get; }
        public HeroRankStatus Status { get; }
        public bool CanPromote => Status == HeroRankStatus.Ready;

        public string Reason
        {
            get
            {
                switch (Status)
                {
                    case HeroRankStatus.Ready: return string.Empty;
                    case HeroRankStatus.InBattle: return "Сначала завершите бой.";
                    case HeroRankStatus.MaximumRank: return "Достигнут максимальный ранг.";
                    case HeroRankStatus.LevelRequired: return $"Для слияния требуется уровень героя {RequiredHeroLevel}.";
                    case HeroRankStatus.EquipmentRequired: return $"Наденьте снаряжение для слияния ({FilledSlots}/{RequiredSlots}).";
                    default: return "Данные ранга героя недоступны.";
                }
            }
        }

        internal HeroRankPromotion(HeroRankStatus status, int currentRank = 0, int nextRank = 0,
            int filledSlots = 0, int requiredSlots = 0, int requiredHeroLevel = 0)
        {
            Status = status;
            CurrentRank = currentRank;
            NextRank = nextRank;
            FilledSlots = filledSlots;
            RequiredSlots = requiredSlots;
            RequiredHeroLevel = requiredHeroLevel;
        }
    }
}
