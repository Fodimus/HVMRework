namespace GreenT.Modules.Steam.Monetization
{
    /// <summary>
    /// Выдаёт игровую награду после подтверждения платежа сервером.
    /// Вызывается в SteamMonetizationSystem.OnPaymentConfirmed() до SaveToLocal().
    ///
    /// Реализация предоставляется проектом — маппит data.item_id на конкретную
    /// игровую награду (валюта, скин, DLC и т.д.).
    /// </summary>
    public interface IRewardApplier
    {
        void Apply(SteamPaymentData data);
    }
}
