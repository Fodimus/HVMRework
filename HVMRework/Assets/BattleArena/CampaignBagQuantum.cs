using System;
using BattleArena.Items;
using BattleArena.Progression;

namespace BattleArena
{
    internal sealed class CampaignBagQuantum
    {

        readonly CampaignScene core;
        internal CampaignBagQuantum(CampaignScene core) => this.core = core;
        internal void ShowQuantumHeroes(int sourceId)
        {
            if (core.CampaignBag.selectedBagItem != sourceId || (core.current != CampaignScreen.Bag && core.current != CampaignScreen.QuantumExchange)) return;
            var recipients = core.progress.QuantumExchange.GetQuantumRecipients(sourceId);
            var profile = core.progress.Profile;
            long stock = profile.GetItemCount(sourceId);
            long revision = profile.quantumExchangeRevision;
            if (stock == 0 || !ItemCatalog.Load().TryGetItem(sourceId, out var source))
            {
                core.CampaignBag.ShowBag(sourceId);
                return;
            }
            core.current = CampaignScreen.QuantumHeroes;
            core.view.BagQuantumView.ShowQuantumHeroes(recipients, core.HeroCards.Portrait, selected =>
            {
                if (core.current != CampaignScreen.QuantumHeroes || !ItemCatalog.Load().TryGetItem(selected.Hero.SoulStoneId, out var product)) return;
                core.current = CampaignScreen.QuantumExchange;
                core.view.BagQuantumView.ShowQuantumExchange(source, product, selected, stock, core.HeroCards.ItemIcon, quantity =>
                {
                    if (core.current != CampaignScreen.QuantumExchange) return false;
                    try
                    {
                        core.progress.QuantumExchange.ExchangeQuantum(sourceId, selected.Hero.UnitId, quantity, stock, revision);
                        core.CampaignAudio.audioPlayer.Interface("purchase_item");
                        core.CampaignBag.ShowBag(core.progress.Profile.GetItemCount(sourceId) > 0 ? sourceId : product.Id,
                            $"Получено ×{quantity}. {product.Name}");
                        return true;
                    }
                    catch (InvalidOperationException error) { core.CampaignBag.ShowBag(sourceId, error.Message); }
                    catch (OverflowException) { core.CampaignBag.ShowBag(sourceId, "Переполнен запас квантов."); }
                    return false;
                });
            });
        }
    }
}
