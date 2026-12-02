using System;
using BattleArena.Collection;
namespace BattleArena.Progression
{
    internal sealed class HeroRecruitment
    {

        readonly CampaignProgress core;
        internal HeroRecruitment(CampaignProgress core) => this.core = core;
        public static bool TryGetHeroPurchase(PlayerJourney player, int unitId, out HeroCollectionQuote price)
        {
            var rules = HeroCollectionRules.Load();
            var hero = player.Hero(unitId);
            if (hero != null) return rules.TryGetEvolution(unitId, hero.stars, out price);
            return rules.TryGetSummon(unitId,out price);
        }

        public void PurchaseHero(int unitId, int expectedStars)
        {
            var rules = HeroCollectionRules.Load();
            core.Profile = core.store.Change(player =>
            {
                if (CampaignProgress.Pending(player))
                    throw new InvalidOperationException("Завершите текущий бой.");
                var hero = player.Hero(unitId);
                if ((hero?.stars ?? 0) != expectedStars || !rules.TryGetHero(unitId, out var entry))
                    throw new InvalidOperationException("Состояние героя изменилось. Откройте карточку ещё раз.");
                if (!TryGetHeroPurchase(player,unitId,out var price)) throw new InvalidOperationException("Улучшение недоступно.");
                if (player.coins < price.GoldRequired || !player.TrySpendItem(price.SoulStoneId, price.StonesRequired))
                    throw new InvalidOperationException("Недостаточно камней героя или золота.");
                player.coins -= price.GoldRequired;
                player.IntroQuestProgressComponent.RecordIntroSpend(14,price.GoldRequired);
                if (hero == null)
                    player.heroes.Add(new HeroProgress { unitId=unitId, level=entry.InitialLevel, rank=entry.InitialRank, stars=price.TargetStars });
                else hero.stars = price.TargetStars;
            });
        }
    }
}
