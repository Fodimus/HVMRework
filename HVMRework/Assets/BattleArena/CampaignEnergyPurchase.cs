using System;
using BattleArena.Progression;

namespace BattleArena
{
    internal sealed class CampaignEnergyPurchase
    {

        readonly CampaignGame core;
        internal CampaignEnergyPurchase(CampaignGame core) => this.core = core;
        internal EnergyPurchaseQuote displayedEnergyOffer;
        internal long displayedEnergySecond = -1;

        internal void ShowEnergyPurchase(string notice)
        {
            displayedEnergyOffer = core.progress.EnergyPurchase.GetEnergyPurchase();
            core.current = CampaignGameScreen.EnergyPurchase;
            core.view.EnergyPurchaseView.ShowEnergyPurchase(core.ProfileText(), displayedEnergyOffer, notice);
            displayedEnergySecond = -1;
            UpdateEnergyPurchaseClock();
        }

        internal void BuyCampaignEnergy()
        {
            if (core.current != CampaignGameScreen.EnergyPurchase || displayedEnergyOffer == null) return;
            try
            {
                bool granted = core.progress.EnergyPurchase.PurchaseEnergy(displayedEnergyOffer.UtcDay);
                ShowEnergyPurchase(granted ? $"Получено {EnergyPurchaseQuote.Amount} энергии" : "Энергия уже получена.");
            }
            catch (InvalidOperationException e) { ShowEnergyPurchase(e.Message); }
        }

        internal void UpdateEnergyPurchaseClock()
        {
            if (core.current != CampaignGameScreen.EnergyPurchase || displayedEnergyOffer == null) return;
            long now = core.progress.UnixNow;
            if (now == displayedEnergySecond) return;
            displayedEnergySecond = now;
            if (now / 86400 != displayedEnergyOffer.UtcDay || (displayedEnergyOffer.NextEnergyAt > 0 && now >= displayedEnergyOffer.NextEnergyAt))
            {
                ShowEnergyPurchase("");
                return;
            }
            core.view.EnergyPurchaseView.UpdateEnergyClock(displayedEnergyOffer, now);
        }
    }
}
