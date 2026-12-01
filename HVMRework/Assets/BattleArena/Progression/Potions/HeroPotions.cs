using System;
using System.Collections.Generic;
using BattleArena.Items;

namespace BattleArena.Progression
{
    public sealed class HeroPotionOption
    {
        public int ItemId { get; }
        public int Experience { get; }
        public long Owned { get; }
        public string Name { get; }
        public string UnavailableReason { get; }
        public bool CanUse => UnavailableReason.Length == 0;

        internal HeroPotionOption(int itemId, int experience, long owned, string name, string reason)
        {
            ItemId = itemId;
            Experience = experience;
            Owned = owned;
            Name = name;
            UnavailableReason = reason;
        }
    }

    public sealed partial class CampaignProgress
    {
        // items.category = 7 and items.exp in the published item table. Titan potions have category 17.
        private static readonly (int ItemId, int Experience)[] HeroPotionValues =
        {
            (169, 24), (218, 120), (290, 600), (440, 3000)
        };

        public static int PotionExperience(int itemId) => Array.Find(HeroPotionValues,row=>row.ItemId==itemId).Experience;

        public string HeroPotionUnavailable(int heroId,int itemId) =>
            PreviewPotion(Profile,Profile.Hero(heroId),Profile.GetItemCount(itemId),PotionExperience(itemId),out _);

        public IReadOnlyList<HeroPotionOption> GetHeroPotions(int heroId)
        {
            var options = new List<HeroPotionOption>(HeroPotionValues.Length);
            var items = ItemCatalog.Load();
            var hero = Profile.Hero(heroId);
            foreach (var potion in HeroPotionValues)
            {
                long owned = Profile.GetItemCount(potion.ItemId);
                string reason = PreviewPotion(Profile, hero, owned, potion.Experience, out _);
                if (!items.TryGetItem(potion.ItemId, out var item))
                    throw new InvalidOperationException("В каталоге нет зелья №" + potion.ItemId);
                options.Add(new HeroPotionOption(potion.ItemId, potion.Experience, owned, item.Name, reason));
            }
            return options;
        }

        public void UseHeroPotion(int heroId, int itemId, long? expectedStock=null)
        {
            var potion = Array.Find(HeroPotionValues, row => row.ItemId == itemId);
            if (potion.Experience == 0)
                throw new InvalidOperationException("Этот предмет нельзя использовать как зелье опыта героя.");

            Profile = store.Change(player =>
            {
                var hero = player.Hero(heroId);
                if (expectedStock.HasValue && player.GetItemCount(itemId)!=expectedStock.Value)
                    throw new InvalidOperationException("Количество зелий изменилось. Выберите получателя ещё раз.");
                string reason = PreviewPotion(player, hero, player.GetItemCount(itemId), potion.Experience, out var result);
                if (reason.Length != 0) throw new InvalidOperationException(reason);
                if (!player.TrySpendItem(itemId, 1)) throw new InvalidOperationException("В рюкзаке нет этого зелья.");
                hero.level = result.level;
                hero.experience = result.experience;
            });
        }

        private string PreviewPotion(PlayerJourney player, HeroProgress hero, long owned, int experience, out HeroProgress result)
        {
            result = null;
            if (experience<=0) return "Этот предмет нельзя использовать как зелье опыта.";
            if (hero == null) return "Сначала откройте героя.";
            if (Pending(player)) return "Завершите текущий бой.";
            if (owned < 1) return "В рюкзаке нет этого зелья.";
            if (!campaign.TryGetTeamLevel(player.teamLevel, out var team))
                return "Для этого уровня команды отсутствует предел уровня героя.";
            int currentThreshold = HeroExperienceRequired(hero.level);
            if (currentThreshold <= 0 || hero.level > team.MaxHeroLevel ||
                (hero.level == team.MaxHeroLevel && hero.experience >= currentThreshold))
                return "Герой достиг предела уровня для своей команды.";
            result = new HeroProgress { level = hero.level, experience = hero.experience };
            result.GainExperience(experience, heroThresholds, team.MaxHeroLevel);
            // At the team cap the recipient can fill the current level's bar.
            if (result.level == team.MaxHeroLevel)
                result.experience = Math.Min(result.experience, HeroExperienceRequired(result.level));
            return string.Empty;
        }
    }
}
