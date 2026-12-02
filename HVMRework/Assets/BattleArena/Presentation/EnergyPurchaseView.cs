using System;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    internal sealed class EnergyPurchaseView
    {

        readonly CampaignCanvas core;
        internal EnergyPurchaseView(CampaignCanvas core) => this.core = core;
        public  Action EnergyWindowRequested, EnergyPurchaseRequested;
        internal Text energyRecoveryLabel;

        public void ShowEnergyPurchase(string profile, EnergyPurchaseQuote offer, string notice)
        {
            core.HeroDetailsView.HeroBackdrop("EnergyRefill", "Энергия кампании", profile);
            var panel = UiWidgets.Box(core.screen, "EnergyOffer", 324, 126, 790, 605, CampaignCanvas.Navy).rectTransform;
            UiWidgets.Box(panel, "Rule", 0, 0, 790, 5, CampaignCanvas.Brass);
            core.UiWidgets.Label(panel, "Capacity", $"Энергия   {offer.Energy} / {offer.MaximumEnergy}", 34, 30, 722, 70, 38, CampaignCanvas.Paper,
                TextAnchor.MiddleCenter, true);
            energyRecoveryLabel = core.UiWidgets.Label(panel, "Recovery", "", 40, 104, 710, 44, 21, CampaignCanvas.Muted, TextAnchor.MiddleCenter);
            var details = UiWidgets.Box(panel, "PricePanel", 39, 170, 712, 124, CampaignCanvas.PanelLight).rectTransform;
            core.UiWidgets.Label(details, "Wallet", $"Кристаллы   {offer.Gems:N0}", 18, 8, 674, 49, 24, CampaignCanvas.Paper);
            core.UiWidgets.Label(details, "DailyLimit", $"Покупки за сутки · VIP 0     {offer.Purchased} / {EnergyPurchaseQuote.DailyLimit}",
                18, 64, 674, 47, 22, CampaignCanvas.Muted);
            core.UiWidgets.Label(panel, "DayReset", "Лимит обновляется в 00:00 UTC.", 43, 311, 702, 42, 20, CampaignCanvas.Muted, TextAnchor.MiddleCenter);
            string message = string.IsNullOrEmpty(notice) ? offer.Unavailable : notice;
            if (!string.IsNullOrEmpty(message))
                core.UiWidgets.Label(panel, "Receipt", message, 40, 364, 708, 61, 24, CampaignCanvas.Gold, TextAnchor.MiddleCenter, true);
            core.UiWidgets.ActionButton(panel, "ConfirmEnergyPurchase",
                $"{EnergyPurchaseQuote.Amount} энергии за {EnergyPurchaseQuote.PriceInGems} кристаллов",
                105, 458, 580, 75, () => EnergyPurchaseRequested?.Invoke(), offer.CanBuy, true);
        }

        public void UpdateEnergyClock(EnergyPurchaseQuote offer, long now)
        {
            if (!energyRecoveryLabel) return;
            if (offer.NextEnergyAt <= 0) energyRecoveryLabel.text = "Полная энергия";
            else energyRecoveryLabel.text = $"До +1 энергии   {TimeLeft(offer.NextEnergyAt, now)}     ·     До полной энергии   {TimeLeft(offer.FullEnergyAt, now)}";
        }

        internal 
        static string TimeLeft(long deadline, long now)
        {
            long seconds = Math.Max(0, deadline - now);
            return seconds < 3600 ? $"{seconds / 60:00}:{seconds % 60:00}" : $"{seconds / 3600}:{seconds / 60 % 60:00}:{seconds % 60:00}";
        }
    }
}
