using System;
using System.Linq;
using BattleArena.Items;
namespace BattleArena.Progression
{
    internal sealed class BagSalesComponent
    {

        readonly PlayerJourney core;
        internal BagSalesComponent(PlayerJourney core) => this.core = core;
    }

    public sealed class BagSaleQuote
    {
        public int ItemId { get; }
        public ItemDefinition Item { get; }
        public long Owned { get; }
        public long Revision { get; }
        public long Maximum { get; }
        public int UnitPrice => Item?.SellPrice ?? 0;
        public string Unavailable { get; }

        internal BagSaleQuote(PlayerJourney profile, int id, long owned)
        {
            ItemId = id;
            ItemCatalog.Load().TryGetItem(id, out var item);
            Item = item;
            Owned = owned;
            Revision = profile.bagSaleRevision;
            if (owned <= 0) Unavailable = "В рюкзаке нет этого предмета.";
            else if (item != null && !item.CanOfferBagSale) Unavailable = "Этот предмет нельзя продать из рюкзака.";
            else if (UnitPrice <= 0) Unavailable = "Для этого предмета нет цены продажи.";
            else if (CampaignProgress.Pending(profile)) Unavailable = "Сначала завершите начатый бой.";
            else
            {
                Maximum = Math.Min(owned, (long.MaxValue - Math.Max(0, profile.coins)) / UnitPrice);
                if (Maximum == 0) Unavailable = "Достигнут предел золота.";
            }
        }
    }

    internal sealed class BagSales
    {

        readonly CampaignProgress core;
        internal BagSales(CampaignProgress core) => this.core = core;
        public BagSaleQuote[] GetBagItems()
        {
            core.Profile = core.store.Load();
            return core.Profile.items.Where(i => i.count > 0 && i.id != CampaignProgress.ForbiddenBookItem).GroupBy(i => i.id)
                .Select(g => new BagSaleQuote(core.Profile, g.Key, g.Sum(i => i.count)))
                .OrderBy(q => InventoryCategories.SortGroup(q.Item))
                .ThenByDescending(q => q.Item?.Category == 4 ? 0 : q.Item?.Quality ?? 0)
                .ThenByDescending(q => q.Owned).ThenBy(q => q.ItemId).ToArray();
        }

        public BagSaleQuote GetBagSale(int itemId)
        {
            core.Profile = core.store.Load();
            return QuoteBagSale(core.Profile, itemId);
        }

        internal 
        static BagSaleQuote QuoteBagSale(PlayerJourney player, int itemId) =>
            new BagSaleQuote(player, itemId, player.GetItemCount(itemId));

        public long SellBagItem(int itemId, long quantity, long expectedOwned, long expectedSaleRevision)
        {
            long gold = 0;
            core.Profile = core.store.Change(player =>
            {
                var quote = QuoteBagSale(player, itemId);
                if (quote.Revision != expectedSaleRevision || quote.Owned != expectedOwned)
                    throw new InvalidOperationException("Рюкзак изменился. Проверьте остаток и подтвердите продажу ещё раз.");
                if (quote.Unavailable != null) throw new InvalidOperationException(quote.Unavailable);
                if (quantity <= 0 || quantity > quote.Maximum)
                    throw new InvalidOperationException("Выберите доступное количество предметов.");
                gold = checked(quantity * quote.UnitPrice);
                long balance = checked(player.coins + gold);
                long revision = checked(player.bagSaleRevision + 1);
                if (!player.TrySpendItem(itemId, quantity))
                    throw new InvalidOperationException("Выберите доступное количество предметов.");
                player.coins = balance;
                player.bagSaleRevision = revision;
            });
            return gold;
        }
    }
}
