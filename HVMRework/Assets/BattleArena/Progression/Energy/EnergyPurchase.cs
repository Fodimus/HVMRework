using System;

namespace BattleArena.Progression
{
    public sealed partial class PlayerJourney
    {
        public long lastEnergyPurchaseUtcDay;
    }

    public sealed class EnergyPurchaseQuote
    {
        public const int Amount = 120;
        public const int PriceInGems = 60;
        public const int DailyLimit = 1;
        public long UtcDay, Gems, NextEnergyAt, FullEnergyAt;
        public int Energy, MaximumEnergy, Purchased;
        public string Unavailable;
        public bool CanBuy => Unavailable == null;
    }

    public sealed partial class CampaignProgress
    {
        public EnergyPurchaseQuote GetEnergyPurchase()
        {
            Profile = store.Load();
            RefreshEnergy();
            return EnergyOffer(Profile, DateTimeOffset.UtcNow.ToUnixTimeSeconds());
        }

        EnergyPurchaseQuote EnergyOffer(PlayerJourney p, long now)
        {
            if (!campaign.TryGetTeamLevel(p.teamLevel, out var team))
                throw new InvalidOperationException("Не удалось определить запас энергии для этого уровня команды.");
            long day = now / 86400;
            var offer = new EnergyPurchaseQuote
            {
                UtcDay = day, Energy = p.energy, MaximumEnergy = team.MaxEnergy, Gems = p.gems,
                Purchased = p.lastEnergyPurchaseUtcDay >= day ? EnergyPurchaseQuote.DailyLimit : 0,
                NextEnergyAt = p.energy < team.MaxEnergy ? p.energyUpdatedAt + EnergyInterval : 0
            };
            if (offer.NextEnergyAt > 0)
                offer.FullEnergyAt = offer.NextEnergyAt + (team.MaxEnergy - (long)p.energy - 1) * EnergyInterval;
            if (Pending(p)) offer.Unavailable = "Сначала завершите бой.";
            else if (offer.Purchased >= EnergyPurchaseQuote.DailyLimit) offer.Unavailable = "Покупка на сегодня использована.";
            else if (p.gems < EnergyPurchaseQuote.PriceInGems) offer.Unavailable = "Недостаточно кристаллов.";
            else if (p.energy > int.MaxValue - EnergyPurchaseQuote.Amount) offer.Unavailable = "Достигнут предел запаса энергии.";
            return offer;
        }

        public bool PurchaseEnergy(long expectedUtcDay)
        {
            bool purchased = false;
            Profile = store.Change(p =>
            {
                long now = DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                if (now / 86400 != expectedUtcDay)
                    throw new InvalidOperationException("Начались новые сутки. Проверьте предложение ещё раз.");
                if (p.lastEnergyPurchaseUtcDay == expectedUtcDay) return;
                Regenerate(p);
                var quote = EnergyOffer(p, now);
                if (!quote.CanBuy) throw new InvalidOperationException(quote.Unavailable);
                p.energy = checked(p.energy + EnergyPurchaseQuote.Amount);
                p.gems -= EnergyPurchaseQuote.PriceInGems;
                p.RecordIntroSpend(22,EnergyPurchaseQuote.PriceInGems);
                p.lastEnergyPurchaseUtcDay = expectedUtcDay;
                if (p.energy >= quote.MaximumEnergy) p.energyUpdatedAt = now;
                purchased = true;
            });
            return purchased;
        }
    }
}
