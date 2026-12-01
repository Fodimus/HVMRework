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

    public sealed partial class CampaignProgress
    {
        public HeroRankPromotion GetRankPromotion(int heroId) => RankPromotion(Profile, heroId);

        private static HeroRankPromotion RankPromotion(PlayerJourney profile, int heroId)
        {
            var hero = profile.Hero(heroId);
            var catalog = ItemCatalog.Load();
            if (hero == null || !catalog.TryGetEquipment(heroId, hero.rank, out var row))
                return new HeroRankPromotion(HeroRankStatus.UnknownHero);

            int filled = 0;
            for (int i = 0; i < row.ItemIds.Length; i++)
                if (hero.equipment != null && i < hero.equipment.Length && hero.equipment[i] == row.ItemIds[i])
                    filled++;
            int next = catalog.TryGetEquipment(heroId, hero.rank + 1, out _) ? hero.rank + 1 : 0;
            HeroRankStatus status;
            if (next == 0) status = HeroRankStatus.MaximumRank;
            else if (Pending(profile)) status = HeroRankStatus.InBattle;
            else if (hero.level < row.RequiredHeroLevel) status = HeroRankStatus.LevelRequired;
            else if (filled < row.ItemIds.Length) status = HeroRankStatus.EquipmentRequired;
            else status = HeroRankStatus.Ready;
            return new HeroRankPromotion(status, hero.rank, next, filled, row.ItemIds.Length, row.RequiredHeroLevel);
        }

        public void Promote(int heroId, int expectedRank)
        {
            Profile = store.Change(profile =>
            {
                var quote = RankPromotion(profile, heroId);
                if (quote.CurrentRank != expectedRank) throw new InvalidOperationException("Ранг героя уже изменился.");
                if (!quote.CanPromote) throw new InvalidOperationException(quote.Reason);
                var hero = profile.Hero(heroId);
                int dust=hero.PromotionDustPoints();
                foreach(var denomination in new[]{(id:370,value:80),(id:369,value:24),(id:368,value:4)})
                {
                    int quantity=dust/denomination.value;
                    if(quantity>0) profile.AddItem(denomination.id,quantity);
                    dust%=denomination.value;
                }
                hero.wornEnchantments=null;
                hero.rank = quote.NextRank;
                hero.equipment = Array.Empty<int>();
            });
        }
    }
}
