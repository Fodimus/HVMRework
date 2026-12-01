using System.Text.Json;

namespace BattleArena.Guilds;

public partial class ArenaStore
{
    private sealed record League(int Id, string Name, int Enter, int Leave, int Coins, int TeamExp, int PaidWins, int OpeningCoins);
    private sealed record RatingTable(int MaxRating, int Add, int Sub, int MaxRatingDifference, League[] Leagues);
    private static readonly Lazy<RatingTable> RatingRules = new(() =>
    {
        var table = JsonSerializer.Deserialize<RatingTable>(File.ReadAllBytes(Path.Combine(AppContext.BaseDirectory, "ArenaLeagues.json")),
            new JsonSerializerOptions(JsonSerializerDefaults.Web)) ?? throw new InvalidDataException("Empty arena rating table.");
        if (table.Leagues.Length != 17 || table.Leagues.Where((l, i) => l.Id != i).Any() ||
            table.Add < 1 || table.Sub >= 0 || table.MaxRatingDifference < 1) throw new InvalidDataException("Invalid arena rating table.");
        return table;
    });

    private ArenaReceipt OpenFirstLeague(string guest) => new("league-1/" + guest, guest, null,
        0, 0, 0, 1, 0, 0, RatingRules.Value.Leagues[1].OpeningCoins, 0, utcNow());

    private IEnumerable<ArenaReceipt> MatchReceipts() => state.Matches.Where(m => m.Receipts != null).SelectMany(m => m.Receipts!);

    public Dictionary<string,(int Fame,int TeamLevel)> GuildStandings()
    {
        lock (gate)
        {
            var values = state.Entries.ToDictionary(e => e.Player.GuestId, e => (Fame: 0, TeamLevel: e.TeamLevel));
            foreach (var defense in state.PortDefenses ?? [])
            {
                var value = values.GetValueOrDefault(defense.Player.GuestId);
                values[defense.Player.GuestId] = (value.Fame, Math.Max(value.TeamLevel, defense.TeamLevel));
            }
            foreach (var receipt in MatchReceipts())
                values[receipt.GuestId] = (receipt.RatingAfter, values.GetValueOrDefault(receipt.GuestId).TeamLevel);
            return values;
        }
    }

    public ArenaHistory History(string guest)
    {
        lock (gate)
        {
            var journal = MatchReceipts().ToLookup(r => r.GuestId);
            var participants = state.Entries.Where(e => e.Opening != null).Select(e =>
            {
                var id = e.Player.GuestId;
                var last = journal[id].LastOrDefault() ?? e.Opening!;
                return (Id: id, Name: e.Player.DisplayName, last.RatingAfter, last.LeagueAfter);
            }).OrderByDescending(e => e.RatingAfter).ThenBy(e => e.Id, StringComparer.Ordinal);
            ArenaStanding? self = null;
            var leaders = new List<ArenaStanding>(10);
            int place = 0;
            foreach (var e in participants)
            {
                place++;
                if (place > 10 && e.Id != guest) continue;
                var row = new ArenaStanding(place, e.Name, e.RatingAfter, e.LeagueAfter, RatingRules.Value.Leagues[e.LeagueAfter].Name);
                if (e.Id == guest) self = row;
                if (place <= 10) leaders.Add(row);
            }
            var opening = FindEntry(guest)?.Opening;
            var leagues = RatingRules.Value.Leagues;
            int league = self?.League ?? 0;
            long day = utcNow() / 86400;
            int paid = journal[guest].Count(r => r.PaidWinNumber > 0 && r.IssuedAtUnixSeconds / 86400 == day);
            int next = league > 0 && league + 1 < leagues.Length ? leagues[league + 1].Enter : 0;
            return new ArenaHistory(opening == null ? [] : [opening, .. journal[guest]], self, leaders.ToArray(),
                paid, leagues[league].PaidWins, next);
        }
    }

    private ArenaReceipt[] SettleRanked(Match match)
    {
        var book = MatchReceipts().ToLookup(r => r.GuestId);
        var prior = match.Players.Select(p => book[p.GuestId].LastOrDefault() ?? FindEntry(p.GuestId)!.Opening!).ToArray();
        var rules = RatingRules.Value;
        // Port rule: evenly rated squads exchange half the maximum stake. An upset pays more.
        int stake = 0;
        if (match.WinnerSeat >= 0 && match.Reason == "consensus")
        {
            int difference = prior[1 - match.WinnerSeat].RatingAfter - prior[match.WinnerSeat].RatingAfter;
            int maximum = -rules.Sub;
            if (Math.Abs(difference) <= rules.MaxRatingDifference)
                stake = Math.Clamp(maximum / 2 + difference * maximum / (2 * rules.MaxRatingDifference), rules.Add, maximum);
        }
        var receipts = new ArenaReceipt[2];
        for (int seat = 0; seat < 2; seat++)
        {
            var prev = prior[seat];
            string id = prev.GuestId;
            bool won = seat == match.WinnerSeat && match.Reason == "consensus";
            int rating = Math.Clamp(prev.RatingAfter + (won ? stake : -stake), 0, rules.MaxRating);
            int league = prev.LeagueAfter;
            while (league + 1 < rules.Leagues.Length && rating >= rules.Leagues[league + 1].Enter) league++;
            while (league > 1 && rating < rules.Leagues[league].Leave) league--;
            int best = book[id].Select(r => r.LeagueAfter).DefaultIfEmpty(1).Max();
            int bonus = rules.Leagues.Where(l => l.Id > best && l.Id <= league).Sum(l => l.OpeningCoins);
            var reward = rules.Leagues[prev.LeagueAfter];
            int paidWins = book[id].Count(r => r.PaidWinNumber > 0 && r.IssuedAtUnixSeconds / 86400 == match.FinishedAtUnixSeconds / 86400);
            bool paid = won && paidWins < reward.PaidWins;
            receipts[seat] = new ArenaReceipt("match/" + match.Id + "/" + id, id, match.Id,
                prev.RatingAfter, rating, prev.LeagueAfter, league, paid ? reward.Coins : 0, paid ? reward.TeamExp : 0,
                bonus, paid ? paidWins + 1 : 0, match.FinishedAtUnixSeconds);
        }
        return receipts;
    }
}
