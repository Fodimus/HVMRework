using System;
using BattleArena.Items;
using BattleArena.Progression;

namespace BattleArena
{
    internal sealed class CampaignBagQuantum
    {

        readonly CampaignGame core;
        internal CampaignBagQuantum(CampaignGame core) => this.core = core;
        internal void ShowQuantumHeroes(int sourceId)
        {
            if (core.CampaignBag.selectedBagItem != sourceId || (core.current != CampaignGameScreen.Bag && core.current != CampaignGameScreen.QuantumExchange)) return;
            var recipients = core.progress.QuantumExchange.GetQuantumRecipients(sourceId);
            var profile = core.progress.Profile;
            long stock = profile.GetItemCount(sourceId);
            long revision = profile.quantumExchangeRevision;
            if (stock == 0 || !ItemCatalog.Load().TryGetItem(sourceId, out var source))
            {
                core.CampaignBag.ShowBag(sourceId);
                return;
            }
            core.current = CampaignGameScreen.QuantumHeroes;
            core.view.BagQuantumView.ShowQuantumHeroes(recipients, core.Portrait, selected =>
            {
                if (core.current != CampaignGameScreen.QuantumHeroes || !ItemCatalog.Load().TryGetItem(selected.Hero.SoulStoneId, out var product)) return;
                core.current = CampaignGameScreen.QuantumExchange;
                core.view.BagQuantumView.ShowQuantumExchange(source, product, selected, stock, core.ItemIcon, quantity =>
                {
                    if (core.current != CampaignGameScreen.QuantumExchange) return false;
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
