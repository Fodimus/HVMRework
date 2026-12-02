using System;
using BattleArena.Items;
namespace BattleArena.Progression
{

    internal sealed class HeroRankPromotionComponent
    {

        readonly CampaignProgress core;
        internal HeroRankPromotionComponent(CampaignProgress core) => this.core = core;
        public HeroRankPromotion GetRankPromotion(int heroId) => RankPromotion(core.Profile, heroId);

        internal static HeroRankPromotion RankPromotion(PlayerJourney profile, int heroId)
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
            else if (CampaignProgress.Pending(profile)) status = HeroRankStatus.InBattle;
            else if (hero.level < row.RequiredHeroLevel) status = HeroRankStatus.LevelRequired;
            else if (filled < row.ItemIds.Length) status = HeroRankStatus.EquipmentRequired;
            else status = HeroRankStatus.Ready;
            return new HeroRankPromotion(status, hero.rank, next, filled, row.ItemIds.Length, row.RequiredHeroLevel);
        }

        public void Promote(int heroId, int expectedRank)
        {
            core.Profile = core.store.Change(profile =>
            {
                var quote = RankPromotion(profile, heroId);
                if (quote.CurrentRank != expectedRank) throw new InvalidOperationException("Ранг героя уже изменился.");
                if (!quote.CanPromote) throw new InvalidOperationException(quote.Reason);
                var hero = profile.Hero(heroId);
                int dust=hero.EquipmentEnchantingComponent.PromotionDustPoints();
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
