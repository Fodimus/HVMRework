using System;
using BattleArena.Progression;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        EnergyPurchaseQuote displayedEnergyOffer;
        long displayedEnergySecond = -1;

        void ShowEnergyPurchase(string notice)
        {
            displayedEnergyOffer = progress.GetEnergyPurchase();
            current = Screen.EnergyPurchase;
            view.EnergyPurchaseView.ShowEnergyPurchase(ProfileText(), displayedEnergyOffer, notice);
            displayedEnergySecond = -1;
            UpdateEnergyPurchaseClock();
        }

        void BuyCampaignEnergy()
        {
            if (current != Screen.EnergyPurchase || displayedEnergyOffer == null) return;
            try
            {
                bool granted = progress.PurchaseEnergy(displayedEnergyOffer.UtcDay);
                ShowEnergyPurchase(granted ? $"Получено {EnergyPurchaseQuote.Amount} энергии" : "Энергия уже получена.");
            }
            catch (InvalidOperationException e) { ShowEnergyPurchase(e.Message); }
        }

        void UpdateEnergyPurchaseClock()
        {
            if (current != Screen.EnergyPurchase || displayedEnergyOffer == null) return;
            long now = DateTimeOffset.UtcNow.ToUnixTimeSeconds();
            if (now == displayedEnergySecond) return;
            displayedEnergySecond = now;
            if (now / 86400 != displayedEnergyOffer.UtcDay || (displayedEnergyOffer.NextEnergyAt > 0 && now >= displayedEnergyOffer.NextEnergyAt))
            {
                ShowEnergyPurchase("");
                return;
            }
            view.EnergyPurchaseView.UpdateEnergyClock(displayedEnergyOffer, now);
        }
    }
}
