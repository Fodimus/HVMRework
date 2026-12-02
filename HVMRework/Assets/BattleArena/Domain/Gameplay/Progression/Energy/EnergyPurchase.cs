using System;
namespace BattleArena.Progression
{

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
}
