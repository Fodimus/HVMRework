using System.Security.Cryptography;
using System.Text.Json;

namespace BattleArena.Guilds;

public record ChestAuto(bool Enabled);
public record ChestReward(int Type, int ItemId, int Amount);
public record ChestClaim(string Id, string GuestId, string ChestId, ChestReward[] Rewards, long ClaimedAtUnixSeconds = 0,
    int GemsSpent = 0, string? RushOrder = null);
public record RushChestRequest(string Order, int MaxGems);
public record LeagueChest(string Id, int Slot, int TypeId, int Level, long AwardedAtUnixSeconds,
    long StartedAtUnixSeconds = 0, long ReadyAtUnixSeconds = 0);
public record ChestState(long ServerNowUnixSeconds, int Capacity, bool AutoAvailable, bool AutoEnabled,
    LeagueChest[] Chests, ChestClaim[] Claims, ArenaSoulState Souls);

public partial class ArenaStore
{
    private sealed record ChestKind(int Id, int Duration, int Weight, int Loot);
    private sealed record ChestTable(int Capacity, int AutoLeague, int[] First, ChestKind[] Types);
    private sealed record SealedChest(LeagueChest Chest, ChestReward[] Contents);
    private sealed record ChestWallet(string GuestId, bool Auto, SealedChest[] Held, ChestClaim[] Claims, SoulAccount? Soul = null);
    private static readonly Lazy<ChestTable> ChestRules = new(() =>
    {
        var rules = JsonSerializer.Deserialize<ChestTable>(File.ReadAllBytes(Path.Combine(AppContext.BaseDirectory, "ArenaChests.json")),
            new JsonSerializerOptions(JsonSerializerDefaults.Web)) ?? throw new InvalidDataException("Empty arena chest table.");
        if (rules.Capacity < 1 || rules.Types.Any(t => t.Duration < 1 || t.Weight < 0) || rules.Types.Sum(t => t.Weight) <= 0 ||
            rules.First.Any(id => !rules.Types.Any(t => t.Id == id))) throw new InvalidDataException("Invalid arena chest table.");
        return rules;
    });

    private static ChestKind NextChest(int count)
    {
        var table = ChestRules.Value;
        if (count < table.First.Length) return table.Types.Single(t => t.Id == table.First[count]);
        int draw = RandomNumberGenerator.GetInt32(table.Types.Sum(t => t.Weight));
        foreach (var kind in table.Types)
        {
            if (draw < kind.Weight) return kind;
            draw -= kind.Weight;
        }
        throw new InvalidDataException("Arena chest weights did not cover roll.");
    }

    private ChestWallet Wallet(string guest) => Wallet(state,guest);
    private static ChestWallet Wallet(Database db,string guest) => db.ChestWallets?.FirstOrDefault(w => w.GuestId == guest) ??
        new ChestWallet(guest, false, [], []);
    private static Database WithWallet(Database db, ChestWallet wallet) => db with
    {
        ChestWallets = [.. (db.ChestWallets ?? []).Where(w => w.GuestId != wallet.GuestId), wallet]
    };
    private int HighestChestLeague(string guest) => MatchReceipts().Where(r => r.GuestId == guest)
        .Select(r => r.LeagueAfter).DefaultIfEmpty(FindEntry(guest)?.Opening?.LeagueAfter ?? 0).Max();

    private Database AwardLeagueChest(Match match)
    {
        if (match.Reason != "consensus" || match.WinnerSeat < 0) return state;
        var receipt = match.Receipts![match.WinnerSeat];
        if (match.ChestEntrants?.Contains(receipt.GuestId) != true) return state;
        long now = match.FinishedAtUnixSeconds;
        var wallet = AdvanceAuto(Wallet(receipt.GuestId), now);
        if (wallet.Held.Length >= ChestRules.Value.Capacity) throw new InvalidDataException("The match started without a free chest slot.");
        int slot = Enumerable.Range(0, ChestRules.Value.Capacity).First(i => wallet.Held.All(c => c.Chest.Slot != i));
        var kind = NextChest(wallet.Claims.Length + wallet.Held.Length);
        // The chest level of each rated league equals its ID in pvp_arena_leagues.
        var chest = new LeagueChest(match.Id, slot, kind.Id, receipt.LeagueBefore, now);
        var sealedChest = new SealedChest(chest, RollChestRewards(chest));
        wallet = wallet with { Held = [.. wallet.Held, sealedChest] };
        return WithWallet(state, AdvanceAuto(wallet, now));
    }

    private static ChestWallet BeginTimer(ChestWallet wallet, SealedChest entry, long start)
    {
        int duration = ChestRules.Value.Types.Single(t => t.Id == entry.Chest.TypeId).Duration;
        var opened = entry with { Chest = entry.Chest with { StartedAtUnixSeconds = start, ReadyAtUnixSeconds = start + duration } };
        return wallet with { Held = wallet.Held.Select(c => c.Chest.Id == entry.Chest.Id ? opened : c).ToArray() };
    }

    private static ChestWallet Deliver(ChestWallet wallet, SealedChest entry, long claimedAt, int gems = 0, string? order = null)
    {
        var claim = new ChestClaim("arena-chest/" + entry.Chest.Id + "/" + wallet.GuestId, wallet.GuestId, entry.Chest.Id, entry.Contents, claimedAt, gems, order);
        return wallet with { Held = wallet.Held.Where(c => c.Chest.Id != entry.Chest.Id).ToArray(), Claims = [.. wallet.Claims, claim] };
    }

    private static ChestWallet AdvanceAuto(ChestWallet wallet, long now)
    {
        if (!wallet.Auto) return wallet;
        long nextStart = now;
        while (wallet.Held.Length > 0)
        {
            var ready = wallet.Held.Where(c => c.Chest.StartedAtUnixSeconds > 0 && c.Chest.ReadyAtUnixSeconds <= now)
                .OrderBy(c => c.Chest.ReadyAtUnixSeconds).FirstOrDefault();
            if (ready != null)
            {
                nextStart = ready.Chest.ReadyAtUnixSeconds;
                wallet = Deliver(wallet, ready, ready.Chest.ReadyAtUnixSeconds);
                continue;
            }
            if (wallet.Held.Any(c => c.Chest.StartedAtUnixSeconds > 0)) break;
            var first = wallet.Held[0];
            wallet = BeginTimer(wallet, first, Math.Max(nextStart, first.Chest.AwardedAtUnixSeconds));
        }
        return wallet;
    }

    private ChestState ChestResponse(ChestWallet wallet, long now) => new(now, ChestRules.Value.Capacity,
        HighestChestLeague(wallet.GuestId) >= ChestRules.Value.AutoLeague, wallet.Auto,
        wallet.Held.Select(c => c.Chest).OrderBy(c => c.Slot).ToArray(), wallet.Claims, SoulState(wallet,now));

    public ChestState Chests(string guest)
    {
        lock (gate)
        {
            RestoreArenaSoulHistory();
            long now = utcNow();
            var old = Wallet(guest);
            var wallet = AdvanceAuto(old, now);
            if (wallet != old) Commit(WithWallet(state, wallet));
            return ChestResponse(wallet, now);
        }
    }

    public ChestState ChangeChest(string guest, string id, bool claim)
    {
        lock (gate)
        {
            long now = utcNow();
            var old = Wallet(guest);
            var wallet = AdvanceAuto(old, now);
            var entry = wallet.Held.FirstOrDefault(c => c.Chest.Id == id);
            if (entry == null && !wallet.Claims.Any(c => c.ChestId == id)) throw new GuildError(404, "chest_missing", "Сундук не найден.");
            if (entry != null && claim)
            {
                if (entry.Chest.StartedAtUnixSeconds == 0 || entry.Chest.ReadyAtUnixSeconds > now)
                    throw Conflict("chest_not_ready", "Сундук ещё закрыт.");
                wallet = Deliver(wallet, entry, now);
            }
            else if (entry != null && entry.Chest.StartedAtUnixSeconds == 0)
            {
                if (wallet.Held.Any(c => c.Chest.ReadyAtUnixSeconds > now)) throw Conflict("chest_opening", "Уже открывается другой сундук.");
                wallet = BeginTimer(wallet, entry, now);
            }
            if (wallet != old) Commit(WithWallet(state, wallet));
            return ChestResponse(wallet, now);
        }
    }

    public ChestState RushChest(string guest, string id, RushChestRequest request)
    {
        if (!Guid.TryParseExact(request.Order, "N", out _) || request.MaxGems <= 0)
            throw new GuildError(400, "chest_quote_invalid", "Некорректное подтверждение открытия сундука.");
        lock (gate)
        {
            long now = utcNow();
            var prior = Wallet(guest);
            var wallet = AdvanceAuto(prior, now);
            if (wallet.Claims.Any(c => c.RushOrder == request.Order && c.ChestId != id))
                throw Conflict("chest_quote_invalid", "Подтверждение относится к другому сундуку.");
            if (!wallet.Claims.Any(c => c.ChestId == id))
            {
                var entry = wallet.Held.FirstOrDefault(c => c.Chest.Id == id)
                    ?? throw new GuildError(404, "chest_missing", "Сундук не найден.");
                bool started = entry.Chest.StartedAtUnixSeconds > 0;
                if (!started && !wallet.Held.Any(c => c.Chest.ReadyAtUnixSeconds > now))
                    throw Conflict("chest_start_available", "Этот сундук теперь можно открыть по таймеру.");
                long seconds = started ? Math.Max(0, entry.Chest.ReadyAtUnixSeconds - now) :
                    ChestRules.Value.Types.Single(k => k.Id == entry.Chest.TypeId).Duration;
                int cost = seconds == 0 ? 0 : Math.Max(1, (int)Math.Ceiling(.07 * Math.Pow(seconds, .73)));
                if (cost > request.MaxGems)
                    throw Conflict("chest_quote_expired", "Цена открытия изменилась.");
                wallet = Deliver(wallet, entry, now, cost, request.Order);
                wallet = AdvanceAuto(wallet, now);
            }
            if (wallet != prior) Commit(WithWallet(state, wallet));
            return ChestResponse(wallet, now);
        }
    }

    public ChestState SetChestAuto(string guest, bool enabled)
    {
        lock (gate)
        {
            if (enabled && HighestChestLeague(guest) < ChestRules.Value.AutoLeague)
                throw Conflict("chest_auto_locked", "Для автооткрытия нужна третья лига.");
            long now = utcNow();
            var old = Wallet(guest);
            var wallet = AdvanceAuto(old, now);
            if (wallet.Auto != enabled)
            {
                if (enabled)
                {
                    foreach (var ready in wallet.Held.Where(c => c.Chest.StartedAtUnixSeconds > 0 && c.Chest.ReadyAtUnixSeconds <= now))
                        wallet = Deliver(wallet, ready, now);
                }
                wallet = AdvanceAuto(wallet with { Auto = enabled }, now);
            }
            if (wallet != old) Commit(WithWallet(state, wallet));
            return ChestResponse(wallet, now);
        }
    }
}
