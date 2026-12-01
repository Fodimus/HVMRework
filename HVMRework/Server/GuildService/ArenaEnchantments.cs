using System.Text.Json;

namespace BattleArena.Guilds;

internal static class ArenaEnchantments
{
    private sealed record Item(int Id, int Quality, int RequiredHeroLevel, int MinimumRank);
    private sealed record EquipmentRank(int Rank, int[] ItemIds);
    private sealed record Hero(int UnitId, EquipmentRank[] Ranks);
    private sealed record Source(Item[] Items, Hero[] Heroes);
    private sealed record Grade(int Quality, int[] Points);
    private sealed record Enchanting(Grade[] Grades);
    private sealed record Catalog(Dictionary<int,Item> Items, Dictionary<(int Hero,int Rank),int[]> Slots,
        Dictionary<int,int> Limits);
    private static readonly Lazy<Catalog> Rules = new(() =>
    {
        T Read<T>(string name) where T:class => JsonSerializer.Deserialize<T>(
            File.ReadAllBytes(Path.Combine(AppContext.BaseDirectory,name))) ?? throw new InvalidDataException(name);
        var source=Read<Source>("ItemsCatalog.json");
        var slots=source.Heroes.SelectMany(h=>h.Ranks.Select(r=>(h.UnitId,r.Rank,r.ItemIds)));
        return new Catalog(source.Items.ToDictionary(i=>i.Id),slots.ToDictionary(r=>(r.UnitId,r.Rank),r=>r.ItemIds),
            Read<Enchanting>("EquipmentEnchanting.json").Grades.ToDictionary(g=>g.Quality,g=>g.Points.Length));
    });

    internal static bool Valid(ArenaHero hero,int[] equipped,int[] levels)
    {
        var data=Rules.Value;
        if (!data.Slots.TryGetValue((hero.UnitId,hero.Rank),out var allowed)) return false;
        for (int slot=0;slot<levels.Length;slot++)
        {
            if (levels[slot]==0) continue;
            if (slot>=equipped.Length || slot>=allowed.Length || equipped[slot]!=allowed[slot] ||
                !data.Items.TryGetValue(equipped[slot],out var item) || item.RequiredHeroLevel>hero.Level ||
                item.MinimumRank>hero.Rank || !data.Limits.TryGetValue(item.Quality,out int max) || levels[slot]>max)
                return false;
        }
        return true;
    }
}
