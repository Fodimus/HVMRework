namespace BattleArena.Ports
{
    // The player's balances as the interface shows them. The profile stays the source of truth: the session
    // publishes its balances after every change, and screens read them from the wallet.
    public interface IWallet
    {
        long Balance(string currency);
        void Publish(string currency, long amount);
    }

    public static class Currencies
    {
        public const string Gold = "gold", Gems = "gems", Energy = "energy";
        public static readonly string[] All = { Gold, Gems, Energy };
    }
}
