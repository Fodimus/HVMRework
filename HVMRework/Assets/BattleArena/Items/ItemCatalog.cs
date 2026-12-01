using System;
using System.Collections.Generic;
using UnityEngine;

namespace BattleArena.Items
{
    [Serializable]
    public struct ItemStat
    {
        public string Key;
        public float BaseValue, EnhancementGrowth;
        public float AtEnchantment(int stars) => stars>0 ? BaseValue+stars*EnhancementGrowth : BaseValue;
    }

    [Serializable]
    public sealed class ItemDefinition
    {
        public int Id, RequiredHeroLevel, MinimumRank, Quality, Category, SellPrice;
        public string Name, Icon, Description, QuantumTag;
        public ItemStat[] Stats;
        public bool IsUniversalQuantum => (Category == 11 || Category == 23) && !string.IsNullOrEmpty(QuantumTag);
        public bool CanOfferBagSale => Category is not (4 or 11 or 14 or 23);

        public float GetStat(string nativeKey, int enhancementLevel = 0)
        {
            if (Stats == null)
                return 0;
            foreach (var stat in Stats)
                if (stat.Key == nativeKey)
                    return stat.AtEnchantment(enhancementLevel);
            return 0;
        }
    }

    [Serializable]
    public sealed class ItemEquipmentRank
    {
        public int Rank, RequiredHeroLevel;
        public int[] ItemIds;
    }

    public sealed class ItemCatalog
    {
        [Serializable]
        private sealed class HeroEquipment
        {
            public int UnitId;
            public ItemEquipmentRank[] Ranks;
        }

        [Serializable]
        private sealed class Content
        {
            public ItemDefinition[] Items;
            public HeroEquipment[] Heroes;
        }

        private static ItemCatalog instance;
        private readonly Dictionary<int, ItemDefinition> items = new Dictionary<int, ItemDefinition>();
        private readonly Dictionary<int, ItemEquipmentRank[]> equipment = new Dictionary<int, ItemEquipmentRank[]>();

        private ItemCatalog(Content content)
        {
            foreach (var item in content.Items)
                items.Add(item.Id, item);
            foreach (var hero in content.Heroes)
                equipment.Add(hero.UnitId, hero.Ranks);
        }

        public static ItemCatalog Load()
        {
            if (instance != null)
                return instance;
            var text = Resources.Load<TextAsset>("BattleArena/ItemsCatalog");
            if (text == null)
                throw new InvalidOperationException("Missing BattleArena/ItemsCatalog resource.");
            instance = new ItemCatalog(JsonUtility.FromJson<Content>(text.text));
            return instance;
        }

        public bool TryGetItem(int itemId, out ItemDefinition item) => items.TryGetValue(itemId, out item);

        public bool TryGetEquipment(int unitId, int rank, out ItemEquipmentRank result)
        {
            result = null;
            if (!equipment.TryGetValue(unitId, out var ranks) || rank < 1 || rank > ranks.Length)
                return false;
            result = ranks[rank - 1];
            return true;
        }

        // Duplicate requirements are possible. Callers equipping several copies should inspect ItemIds slot by slot.
        public bool TryGetEquipmentSlot(int unitId, int rank, int itemId, out int zeroBasedSlot)
        {
            zeroBasedSlot = -1;
            if (itemId <= 0 || !TryGetEquipment(unitId, rank, out var definition))
                return false;
            zeroBasedSlot = Array.IndexOf(definition.ItemIds, itemId);
            return zeroBasedSlot >= 0;
        }
    }
}
