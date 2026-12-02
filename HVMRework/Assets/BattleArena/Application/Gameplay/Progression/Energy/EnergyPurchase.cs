using System;
namespace BattleArena.Progression
{
    internal sealed class EnergyPurchaseComponent
    {

        readonly PlayerJourney core;
        internal EnergyPurchaseComponent(PlayerJourney core) => this.core = core;
    }

    internal sealed class EnergyPurchase
    {

        readonly CampaignProgress core;
        internal EnergyPurchase(CampaignProgress core) => this.core = core;
        public EnergyPurchaseQuote GetEnergyPurchase()
        {
            core.Profile = core.store.Load();
            core.RefreshEnergy();
            return EnergyOffer(core.Profile, core.UnixNow);
        }

        internal EnergyPurchaseQuote EnergyOffer(PlayerJourney p, long now)
        {
            if (!core.campaign.TryGetTeamLevel(p.teamLevel, out var team))
                throw new InvalidOperationException("Не удалось определить запас энергии для этого уровня команды.");
            long day = now / 86400;
            var offer = new EnergyPurchaseQuote
            {
                UtcDay = day, Energy = p.energy, MaximumEnergy = team.MaxEnergy, Gems = p.gems,
                Purchased = p.lastEnergyPurchaseUtcDay >= day ? EnergyPurchaseQuote.DailyLimit : 0,
                NextEnergyAt = p.energy < team.MaxEnergy ? p.energyUpdatedAt + CampaignProgress.EnergyInterval : 0
            };
            if (offer.NextEnergyAt > 0)
                offer.FullEnergyAt = offer.NextEnergyAt + (team.MaxEnergy - (long)p.energy - 1) * CampaignProgress.EnergyInterval;
            if (CampaignProgress.Pending(p)) offer.Unavailable = "Сначала завершите бой.";
            else if (offer.Purchased >= EnergyPurchaseQuote.DailyLimit) offer.Unavailable = "Покупка на сегодня использована.";
            else if (p.gems < EnergyPurchaseQuote.PriceInGems) offer.Unavailable = "Недостаточно кристаллов.";
            else if (p.energy > int.MaxValue - EnergyPurchaseQuote.Amount) offer.Unavailable = "Достигнут предел запаса энергии.";
            return offer;
        }

        public bool PurchaseEnergy(long expectedUtcDay)
        {
            bool purchased = false;
            core.Profile = core.store.Change(p =>
            {
                long now = core.UnixNow;
                if (now / 86400 != expectedUtcDay)
                    throw new InvalidOperationException("Начались новые сутки. Проверьте предложение ещё раз.");
                if (p.lastEnergyPurchaseUtcDay == expectedUtcDay) return;
                core.Regenerate(p);
                var quote = EnergyOffer(p, now);
                if (!quote.CanBuy) throw new InvalidOperationException(quote.Unavailable);
                p.energy = checked(p.energy + EnergyPurchaseQuote.Amount);
                p.gems -= EnergyPurchaseQuote.PriceInGems;
                p.IntroQuestProgressComponent.RecordIntroSpend(22,EnergyPurchaseQuote.PriceInGems);
                p.lastEnergyPurchaseUtcDay = expectedUtcDay;
                if (p.energy >= quote.MaximumEnergy) p.energyUpdatedAt = now;
                purchased = true;
            });
            return purchased;
        }
    }
}
