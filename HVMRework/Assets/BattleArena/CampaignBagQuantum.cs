using System;
using BattleArena.Items;
using BattleArena.Progression;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        void ShowQuantumHeroes(int sourceId)
        {
            if (selectedBagItem != sourceId || (current != Screen.Bag && current != Screen.QuantumExchange)) return;
            var recipients = progress.GetQuantumRecipients(sourceId);
            var profile = progress.Profile;
            long stock = profile.GetItemCount(sourceId);
            long revision = profile.quantumExchangeRevision;
            if (stock == 0 || !ItemCatalog.Load().TryGetItem(sourceId, out var source))
            {
                ShowBag(sourceId);
                return;
            }
            current = Screen.QuantumHeroes;
            view.BagQuantumView.ShowQuantumHeroes(recipients, Portrait, selected =>
            {
                if (current != Screen.QuantumHeroes || !ItemCatalog.Load().TryGetItem(selected.Hero.SoulStoneId, out var product)) return;
                current = Screen.QuantumExchange;
                view.BagQuantumView.ShowQuantumExchange(source, product, selected, stock, ItemIcon, quantity =>
                {
                    if (current != Screen.QuantumExchange) return false;
                    try
                    {
                        progress.ExchangeQuantum(sourceId, selected.Hero.UnitId, quantity, stock, revision);
                        audioPlayer.Interface("purchase_item");
                        ShowBag(progress.Profile.GetItemCount(sourceId) > 0 ? sourceId : product.Id,
                            $"Получено ×{quantity}. {product.Name}");
                        return true;
                    }
                    catch (InvalidOperationException error) { ShowBag(sourceId, error.Message); }
                    catch (OverflowException) { ShowBag(sourceId, "Переполнен запас квантов."); }
                    return false;
                });
            });
        }
    }
}
