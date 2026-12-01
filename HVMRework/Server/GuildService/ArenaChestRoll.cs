using System.Security.Cryptography;
using System.Text.Json;
using System.Text.Json.Serialization;

namespace BattleArena.Guilds;

public partial class ArenaStore
{
    private sealed record LootBand([property:JsonPropertyName("level_from")] int From, int[] Slots);
    private sealed record FixedLoot(int Type, int Amount, [property:JsonPropertyName("level_from")] int From,
        [property:JsonPropertyName("level_to")] int To);
    private sealed record LootDefinition(int Id, LootBand[] Levels, FixedLoot[] Rewards);
    private sealed record Drop([property:JsonPropertyName("drop_type")] int Type, int Quality, int Probe, int Count);
    private sealed record DropSlot(int Id, string? Action, [property:JsonPropertyName("min_variants")] int Min,
        [property:JsonPropertyName("max_variants")] int Max, [property:JsonPropertyName("level_count")] int[] Counts,
        Drop[] Drop);
    private sealed record LootSource(LootDefinition[] Types, DropSlot[] Slots);
    private sealed record PrizeItem(int Id, int Category, int Quality);
    private sealed record PrizeItems(PrizeItem[] Items);
    private sealed record PrizeHero(int SoulStoneId, int ClassType, int Status, bool NoDrop, long UnlockedAt, long LockDropTo);
    private sealed record PrizeHeroes(PrizeHero[] Heroes);
    private sealed record LootCatalog(Dictionary<int,LootDefinition> Types, Dictionary<int,DropSlot> Slots,
        PrizeItem[] Items, PrizeHero[] Heroes);
    private static readonly Lazy<LootCatalog> LeagueLoot = new(() =>
    {
        T Read<T>(string name) where T : class => JsonSerializer.Deserialize<T>(
            File.ReadAllBytes(Path.Combine(AppContext.BaseDirectory, name)), new JsonSerializerOptions(JsonSerializerDefaults.Web))
            ?? throw new InvalidDataException(name);
        var data = Read<LootSource>("ArenaChestLoot.json");
        return new LootCatalog(data.Types.ToDictionary(t => t.Id), data.Slots.ToDictionary(s => s.Id),
            Read<PrizeItems>("ItemsCatalog.json").Items, Read<PrizeHeroes>("HeroCollection.json").Heroes);
    });

    private static int[] ChestItemPool(Drop drop, long when)
    {
        var catalog = LeagueLoot.Value;
        if (drop.Type == 9) return [drop.Quality];
        if (drop.Type is 4 or 24)
            return catalog.Heroes.Where(h => (drop.Type == 24 ? h.ClassType == 2 : h.ClassType is 0 or 1)
                && h.Status == 0 && !h.NoDrop && h.UnlockedAt <= when && h.LockDropTo <= when).Select(h => h.SoulStoneId).ToArray();
        int category = drop.Type switch { 3 => 7, 7 => 2, 8 => 8, 50 => 15, _ => throw new InvalidDataException("Unknown arena item drop.") };
        return catalog.Items.Where(i => i.Category == category && i.Quality == drop.Quality).Select(i => i.Id).ToArray();
    }

    private static Drop WeightedDrop(Drop[] rows)
    {
        int roll = RandomNumberGenerator.GetInt32(rows.Sum(r => r.Probe));
        foreach (var row in rows)
        {
            if (roll < row.Probe) return row;
            roll -= row.Probe;
        }
        throw new InvalidDataException("Invalid drop weights.");
    }

    private static ChestReward[] RollChestRewards(LeagueChest chest)
    {
        var catalog = LeagueLoot.Value;
        int loot = ChestRules.Value.Types.Single(t => t.Id == chest.TypeId).Loot;
        var definition = catalog.Types[loot];
        var totals = new Dictionary<(int Type,int Item),int>();
        void Add(int type, int item, int amount) => totals[(type,item)] = checked(totals.GetValueOrDefault((type,item)) + amount);
        foreach (var r in definition.Rewards.Where(r => chest.Level >= r.From && (r.To == 0 || chest.Level <= r.To))) Add(r.Type, 0, r.Amount);
        var band = definition.Levels.Where(b => b.From <= chest.Level).MaxBy(b => b.From)!;
        foreach (int slotId in band.Slots)
        {
            var slot = catalog.Slots[slotId];
            // These slots are activated by independent seasonal events.
            if (!string.IsNullOrEmpty(slot.Action)) continue;
            int copies = slot.Counts[Math.Min(chest.Level, slot.Counts.Length) - 1];
            int variants = RandomNumberGenerator.GetInt32(slot.Min, slot.Max + 1);
            var drawn = new HashSet<int>();
            for (int i = 0; i < variants; i++)
            {
                var drop = WeightedDrop(slot.Drop);
                int quantity = copies * drop.Count;
                if (drop.Type == 16 || quantity == 0) continue;
                if (drop.Type == 12) { Add(10, 0, quantity); continue; }
                var pool = ChestItemPool(drop, chest.AwardedAtUnixSeconds);
                if (pool.Length == 0) throw new InvalidDataException($"Empty prize pool for {slot.Id}/{drop.Type}/{drop.Quality}.");
                var fresh = pool.Where(id => !drawn.Contains(id)).ToArray();
                var options = fresh.Length > 0 ? fresh : pool;
                int item = options[RandomNumberGenerator.GetInt32(options.Length)];
                drawn.Add(item);
                Add(1, item, quantity);
            }
        }
        return totals.Select(p => new ChestReward(p.Key.Type, p.Key.Item, p.Value)).ToArray();
    }
}
