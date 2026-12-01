using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Items;

namespace BattleArena.Progression
{
    public sealed class HeroEquipmentBatch
    {
        public int Rank { get; }
        public int[] Slots { get; }
        public int[] ItemIds { get; }
        internal int HeroId { get; }

        internal HeroEquipmentBatch(int heroId, int rank, int[] slots, int[] itemIds)
        {
            HeroId = heroId;
            Rank = rank;
            Slots = slots;
            ItemIds = itemIds;
        }
    }

    public sealed partial class CampaignProgress
    {
        public HeroEquipmentBatch GetAvailableEquipment(int heroId) => AvailableEquipment(Profile, heroId);

        private static HeroEquipmentBatch AvailableEquipment(PlayerJourney profile, int heroId)
        {
            var hero = profile.Hero(heroId);
            var items = ItemCatalog.Load();
            if (Pending(profile) || hero == null || !items.TryGetEquipment(heroId, hero.rank, out var row))
                return new HeroEquipmentBatch(heroId, hero?.rank ?? 0, Array.Empty<int>(), Array.Empty<int>());

            var slots = new List<int>();
            var itemIds = new List<int>();
            var reserved = new Dictionary<int, int>();
            for (int slot = 0; slot < row.ItemIds.Length; slot++)
            {
                int id = row.ItemIds[slot];
                if (!CanWear(hero, slot, id, items)) continue;
                reserved.TryGetValue(id, out int used);
                if (used >= profile.GetItemCount(id)) continue;
                slots.Add(slot);
                itemIds.Add(id);
                reserved[id] = used + 1;
            }
            return new HeroEquipmentBatch(heroId, hero.rank, slots.ToArray(), itemIds.ToArray());
        }

        private static bool CanWear(HeroProgress hero, int slot, int itemId, ItemCatalog items) =>
            (hero.equipment == null || slot >= hero.equipment.Length || hero.equipment[slot] == 0)
            && items.TryGetItem(itemId, out var item) && hero.level >= item.RequiredHeroLevel
            && hero.rank >= item.MinimumRank;

        private static void EquipOne(PlayerJourney profile, int heroId, int slot)
        {
            if (Pending(profile)) throw new InvalidOperationException("Экипировка меняется вне боя.");
            var hero = profile.Hero(heroId);
            var catalog = ItemCatalog.Load();
            if (hero == null || !catalog.TryGetEquipment(heroId, hero.rank, out var row) || slot < 0 || slot >= row.ItemIds.Length)
                throw new InvalidOperationException("Неверная ячейка.");
            int itemId = row.ItemIds[slot];
            if (!CanWear(hero, slot, itemId, catalog)) throw new InvalidOperationException("Предмет сейчас нельзя надеть.");
            if (!profile.TrySpendItem(itemId, 1)) throw new InvalidOperationException("Предмета нет в рюкзаке.");
            Array.Resize(ref hero.equipment, row.ItemIds.Length);
            hero.equipment[slot] = itemId;
        }

        public void EquipAll(int heroId, HeroEquipmentBatch expected)
        {
            Profile = store.Change(profile =>
            {
                var available = AvailableEquipment(profile, heroId);
                if (expected == null || expected.HeroId != heroId || expected.Slots.Length == 0
                    || available.Rank != expected.Rank || !available.Slots.SequenceEqual(expected.Slots)
                    || !available.ItemIds.SequenceEqual(expected.ItemIds))
                    throw new InvalidOperationException("Обновите список доступного снаряжения.");
                foreach (int slot in available.Slots) EquipOne(profile, heroId, slot);
            });
        }
    }
}
