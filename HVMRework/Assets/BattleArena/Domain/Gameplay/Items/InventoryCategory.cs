namespace BattleArena.Items
{
    public enum InventoryCategory { Equipment, Scrolls, Quanta, Items, Fragments, Runes, Relics }

    public static class InventoryCategories
    {
        public static int SortGroup(ItemDefinition item)
        {
            int category = item?.Category ?? 0;
            if (category == 4)
            {
                int tier = QuantumArtRules.OwnerClass(item);
                if (tier == 3) return 4;
                if (tier == 2) return 5;
            }
            return category switch
            {
                2 => 0, 1 or 6 => 1, 3 => 2, 23 => 3, 11 => 6, 4 => 7,
                7 => 8, 9 => 9, 8 => 10, _ => 11 + category
            };
        }

        public static InventoryCategory Of(ItemDefinition item) => item?.Category switch
        {
            1 or 6 or 19 => InventoryCategory.Equipment,
            3 => InventoryCategory.Scrolls,
            4 or 11 or 14 or 16 or 23 => InventoryCategory.Quanta,
            2 or 20 => InventoryCategory.Fragments,
            _ => InventoryCategory.Items
        };
    }
}
