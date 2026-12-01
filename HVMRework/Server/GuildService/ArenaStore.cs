using System.Security.Cryptography;
using System.Text.Json;

namespace BattleArena.Guilds;

// The guild store holds the process-wide file lease for this pair of local snapshots.
public partial class ArenaStore
{
    private sealed record Entry(ArenaPlayer Player, string? MatchId, int TeamLevel = 0, string? CupId = null,
        bool RankedQueue = false, ArenaReceipt? Opening = null, bool ChestQueue = false, bool UnratedOnly = false,
        int PublishedTeamLevel = 0,string? PublishedGuildName = null);
    private sealed record Match(string Id, int Seed, ArenaPlayer[] Players, ArenaEvent[] Events,
        ArenaCommand?[] Pending, ArenaResult?[] Reports, string Status = "active", int WinnerSeat = -1,
        string? Reason = null, long FinishedAtUnixSeconds = 0, bool Ranked = false, ArenaReceipt[]? Receipts = null,
        string[]? ChestEntrants = null)
    {
        public int Turn => Events.Length / 2;
        public bool Terminal => Status is "finished" or "disputed";
    }

    private sealed record Database(int Version, Entry[] Entries, string[] Queue, Match[] Matches, Cup[]? Cups = null,
        ChestWallet[]? ChestWallets = null, PortDefense[]? PortDefenses = null, PortRun[]? PortRuns = null,
        PortTicket[]? PortTickets = null, bool SoulHistoryRestored = false);
    private readonly string path;
    private readonly string mode;
    private readonly Func<long> utcNow;
    private readonly object gate = new();
    private Database state;

    public ArenaStore(string fileName, Func<long>? clock = null) : this(fileName, "unrated", clock) { }

    protected ArenaStore(string fileName, string mode, Func<long>? clock = null)
    {
        this.mode = mode;
        utcNow = clock ?? (() => DateTimeOffset.UtcNow.ToUnixTimeSeconds());
        path = Path.GetFullPath(fileName);
        state = File.Exists(path)
            ? JsonSerializer.Deserialize<Database>(File.ReadAllBytes(path)) ?? throw new InvalidDataException("Empty arena database.")
            : new Database(1, [], [], [], SoulHistoryRestored: true);
        if (state.Version != 1 || state.Entries == null || state.Queue == null || state.Matches == null)
            throw new InvalidDataException("Unsupported arena database.");
    }

    public ArenaSquad Publish(ProfileView profile, ArenaSquad squad)
    {
        var player = ValidatePlayer(profile, squad);
        lock (gate)
        {
            var entry = FindEntry(profile.Id);
            var publication=(entry??new Entry(player,null)) with {
                Player=player,PublishedTeamLevel=squad.TeamLevel,PublishedGuildName=profile.GuildName };
            var next=state with { Entries = EntriesWithPlayer(publication) };
            if(squad.PortPower!=0 || squad.TeamLevel!=0)
                next=next with {PortDefenses=WithPortDefense(new PortDefense(player,squad.TeamLevel,SpaceportReplay.Power(player)))};
            Commit(next);
            return new ArenaSquad(player.Heroes, player.RulesVersion, player.Companion);
        }
    }

    private static ArenaPlayer ValidatePlayer(ProfileView profile, ArenaSquad squad)
    {
        const int maxRulesVersion = 27;
        if (squad.RulesVersion is < 0 or > maxRulesVersion)
            throw Invalid("rules_version_invalid", $"Поддерживаются версии правил боя от 0 до {maxRulesVersion}.");
        if (squad.Heroes is not { Length: >= 1 and <= 5 } || squad.Heroes.Any(h => h == null) ||
            squad.Heroes.Select(h => h.UnitId).Distinct().Count() != squad.Heroes.Length)
            throw Invalid("squad_invalid", "В отряде требуется от одного до пяти разных героев.");
        var heroes = squad.Heroes.Select(ValidateHero).ToArray();
        if (squad.RulesVersion < 18 && heroes.Any(h=>h.Enchantments != null))
            throw Invalid("enchantment_invalid", "Для зачарованной экипировки требуется версия 18.");
        var pets = heroes.Where(h => h.BondPetId != 0).Select(h => h.BondPetId).ToArray();
        if (pets.Length > 0 && (squad.RulesVersion < 10 || pets.Distinct().Count() != pets.Length))
            throw Invalid("bond_invalid", "Для связи требуется версия 10 и отдельный питомец у каждого хозяина.");
        var companion = squad.Companion == new ArenaCompanion(0,0,0,0,0,0,0) ? null : squad.Companion;
        if (companion != null && (squad.RulesVersion < 11 || !PetBondCatalog.ValidCompanion(companion,heroes,squad.RulesVersion)))
            throw Invalid("companion_invalid", "Недопустимые параметры выбранного питомца.");
        return new ArenaPlayer(profile.Id, profile.DisplayName, heroes, squad.RulesVersion, companion);
    }

    internal static ArenaHero ValidateHero(ArenaHero hero)
    {
        int[] equipment = hero.Equipment ?? [];
        ArenaSkill[] skills = hero.Skills ?? [];
        if ((hero.BondPetId != 0 || hero.BondPetLevel != 0 || hero.BondPetRank != 0 || hero.BondLevel != 0) &&
            !PetBondCatalog.Valid(hero))
            throw Invalid("bond_invalid", "Проверьте совместимость хозяина, ранг питомца и уровень связи.");
        if (hero.UnitId <= 0 || hero.Level is < 1 or > 351 || hero.Stars is < 1 or > 15 ||
            hero.Rank is < 1 or > 23 || equipment.Length > 6 || equipment.Any(id => id < 0) ||
            skills.Length > 32 || skills.Any(s => s == null || s.SkillId <= 0 || s.Level < 0 || s.Level > hero.Level) ||
            skills.Select(s => s.SkillId).Distinct().Count() != skills.Length)
            throw Invalid("hero_invalid", "Проверьте параметры, экипировку и навыки героя.");
        var enchantments = hero.Enchantments;
        if (enchantments is {Length:>0} && (enchantments.Length != 6 || enchantments.Any(n => n < 0)))
            throw Invalid("enchantment_invalid", "Зачарования должны соответствовать шести слотам.");
        if (enchantments == null || !enchantments.Any(n => n > 0)) enchantments = null;
        else if (!ArenaEnchantments.Valid(hero, equipment, enchantments))
            throw Invalid("enchantment_invalid", "Недопустимое зачарование экипировки героя.");
        return hero with { Equipment = equipment, Skills = skills, Enchantments = enchantments };
    }

    public ArenaSquad Squad(string guest)
    {
        lock (gate)
        {
            var player = FindEntry(guest)?.Player;
            return new ArenaSquad(player?.Heroes ?? [], player?.RulesVersion ?? 0, player?.Companion);
        }
    }

    internal string[] ChestMatches(string guest, long since, long until)
    {
        lock (gate)
            return state.Matches.Where(m => m.Status == "finished" && m.Reason == "consensus" &&
                m.FinishedAtUnixSeconds > 0 && m.FinishedAtUnixSeconds >= since && m.FinishedAtUnixSeconds < until &&
                m.Players.Any(p => p.GuestId == guest)).Select(m => m.Id).ToArray();
    }

    internal string[] ChestMatchesAt(long second)
    {
        lock (gate)
            return state.Matches.Where(m => m.Status == "finished" && m.Reason == "consensus" &&
                m.FinishedAtUnixSeconds == second).Select(m => m.Id).ToArray();
    }

    public QueueView QueueStatus(string guest)
    {
        lock (gate) return QueueStatusCore(guest);
    }

    public QueueView JoinQueue(string guest, bool ranked = false, bool withChests = false, bool unratedOnly = false)
    {
        lock (gate)
        {
            var entry = FindEntry(guest) ?? throw Conflict("squad_required", "Сначала выберите отряд.");
            if (entry.MatchId != null && !state.Matches.First(m => m.Id == entry.MatchId).Terminal ||
                state.Queue.Contains(guest))
                return QueueStatusCore(guest);
            if (withChests && Chests(guest).Chests.Length >= ChestRules.Value.Capacity)
                throw Conflict("chest_slots_full", "Все места заняты. Заберите награду из сундука перед новым боем.");
            entry = entry with { RankedQueue = ranked, ChestQueue = withChests, UnratedOnly = unratedOnly,
                Opening = entry.Opening ?? (ranked ? OpenFirstLeague(guest) : null) };
            var opponent = state.Queue.Select(FindEntry).FirstOrDefault(other => other != null && other.UnratedOnly == unratedOnly);
            if (opponent == null)
            {
                // An optional unrated search can be cancelled before it replaces the previous result.
                var queuedEntry = unratedOnly ? entry : entry with { MatchId = null };
                Commit(state with { Entries = EntriesWithPlayer(queuedEntry), Queue = [.. state.Queue, guest] });
                return QueueStatusCore(guest);
            }
            var ratings=MatchReceipts().ToLookup(r=>r.GuestId);
            ArenaPlayer Participant(Entry seat)
            {
                var last=ratings[seat.Player.GuestId].LastOrDefault()??seat.Opening;
                return seat.Player with {Badge=new ArenaPlayerBadge(seat.PublishedTeamLevel,last?.RatingAfter??0,seat.PublishedGuildName)};
            }
            var match = NewMatch([Participant(opponent), Participant(entry)]) with {
                Ranked = ranked && opponent.RankedQueue,
                ChestEntrants = new[] { opponent, entry }.Where(e => e.ChestQueue).Select(e => e.Player.GuestId).ToArray()
            };
            string matchId = match.Id;
            var entries = state.Entries.Select(e => e.Player.GuestId == guest ? entry with { MatchId = matchId } :
                e.Player.GuestId == opponent.Player.GuestId ? e with { MatchId = matchId } : e).ToArray();
            Commit(state with { Entries = entries, Queue = state.Queue.Where(id => id != opponent.Player.GuestId).ToArray(), Matches = [.. state.Matches, match] });
            return new QueueView("matched", matchId);
        }
    }

    public QueueView CancelQueue(string guest)
    {
        lock (gate)
        {
            if (state.Queue.Contains(guest))
                Commit(state with { Queue = state.Queue.Where(id => id != guest).ToArray() });
            return QueueStatusCore(guest);
        }
    }

    public MatchView View(string guest, string id, int after)
    {
        lock (gate)
        {
            var (m, _) = Participant(guest, id);
            if (after < 0 || after > m.Events.Length) throw Invalid("cursor_invalid", "Курсор выходит за границы журнала.");
            return View(m, after);
        }
    }

    public MatchView Command(string guest, string id, ArenaCommand input)
    {
        lock (gate)
        {
            var (m, seat) = Participant(guest, id);
            if (input.Turn <= 0 ||
                !(input.Action == "advance" && input.UnitId == 0 ||
                  input.Action == "ultimate" && m.Players[seat].Heroes.Any(h => h.UnitId == input.UnitId)))
                throw Invalid("command_invalid", "Проверьте номер хода, действие и героя своего отряда.");
            if (mode == "tournament" && input.Turn > TournamentSeconds)
                throw Conflict("time_limit", "Истекли 180 секунд турнирного боя. Подтвердите результат.");
            if (input.Turn <= m.Turn)
            {
                int offset = (input.Turn - 1) * 2;
                var committed = m.Events[offset + seat];
                if (committed.Action != input.Action || committed.UnitId != input.UnitId) throw DifferentCommand();
                return View(m, offset);
            }
            if (m.Terminal) throw Conflict("match_closed", "Бой завершён.");
            if (input.Turn != m.Turn + 1) throw Conflict("unexpected_turn", "Сначала получите предыдущий ход.");
            if (m.Reports[seat] != null) throw Conflict("already_reported", "Вы уже сообщили исход боя.");
            if (m.Status == "confirming")
                return Replace(m with { Status = "disputed", Reason = "simulation_continues" }, m.Events.Length);
            if (m.Pending[seat] != null)
            {
                if (m.Pending[seat] != input) throw DifferentCommand();
                return View(m, m.Events.Length);
            }
            var pending = (ArenaCommand?[])m.Pending.Clone();
            pending[seat] = input;
            if (pending[1 - seat] == null) return Replace(m with { Pending = pending }, m.Events.Length);

            var events = new List<ArenaEvent>(m.Events);
            for (int side = 0; side < 2; side++)
            {
                var command = pending[side]!;
                events.Add(new ArenaEvent(events.Count + 1, input.Turn, side, command.Action, command.UnitId));
            }
            return Replace(m with { Events = events.ToArray(), Pending = new ArenaCommand?[2] }, m.Events.Length);
        }
    }

    public MatchView Report(string guest, string id, ArenaResult input)
    {
        lock (gate)
        {
            var (m, seat) = Participant(guest, id);
            if (input.StateHash is not { Length: 64 } || !input.StateHash.All(Uri.IsHexDigit) ||
                input.WinnerSeat is < -1 or > 1)
                throw Invalid("result_invalid", "Нужны исход боя и SHA-256 состояния.");
            if (input.Turn < 1 || input.Turn != m.Turn)
                throw Conflict("unexpected_turn", "Результат должен соответствовать последнему завершённому ходу.");
            var report = input with { StateHash = input.StateHash.ToLowerInvariant() };
            if (m.Reports[seat] != null)
            {
                if (m.Reports[seat] != report) throw Conflict("result_changed", "Результат уже зарегистрирован.");
                return View(m, m.Events.Length);
            }
            if (m.Terminal) throw Conflict("match_closed", "Бой завершён.");
            if (m.Pending[seat] != null) throw Conflict("already_submitted", "Вы уже выбрали действие следующего хода.");
            var reports = (ArenaResult?[])m.Reports.Clone();
            reports[seat] = report;
            if (m.Pending[1 - seat] != null)
                return Replace(m with { Reports = reports, Status = "disputed", Reason = "simulation_continues" }, m.Events.Length);
            var other = reports[1 - seat];
            if (other == null) return Replace(m with { Reports = reports, Status = "confirming" }, m.Events.Length);
            if (other != report)
                return Replace(m with { Reports = reports, Status = "disputed", Reason = "result_mismatch" }, m.Events.Length);
            return Replace(m with { Reports = reports, Status = "finished", WinnerSeat = report.WinnerSeat,
                Reason = "consensus", FinishedAtUnixSeconds = utcNow() }, m.Events.Length);
        }
    }

    public MatchView Forfeit(string guest, string id)
    {
        lock (gate)
        {
            var (m, seat) = Participant(guest, id);
            if (m.Terminal) return View(m, m.Events.Length);
            return Replace(m with { Status = "finished", WinnerSeat = 1 - seat, Reason = "forfeit",
                FinishedAtUnixSeconds = utcNow() }, m.Events.Length);
        }
    }

    private (Match, int Seat) Participant(string guest, string id)
    {
        var m = state.Matches.FirstOrDefault(m => m.Id == id);
        int seat = m == null ? -1 : Array.FindIndex(m.Players, p => p.GuestId == guest);
        if (seat < 0) throw new GuildError(404, "match_not_found", "Бой не найден.");
        return (m!, seat);
    }

    private static Match NewMatch(ArenaPlayer[] players) => new(Guid.NewGuid().ToString("N"),
        RandomNumberGenerator.GetInt32(1, int.MaxValue), players, [], new ArenaCommand?[2], new ArenaResult?[2]);

    // Store the original publication. Send both clients only companions understood by their
    // common rules, including when a tournament round is reopened after a service restart.
    private static ArenaPlayer[] MatchPlayers(ArenaPlayer[] players)
    {
        int version = players.Min(p => p.RulesVersion);
        bool RequiresNewerRules(ArenaPlayer player) => player.Companion != null &&
            Combat.TaggedCompanionAuras.MinimumVersion(player.Companion.UnitId) > version;
        if (players.Any(RequiresNewerRules))
            players = players.Select(p => RequiresNewerRules(p) ? p with { Companion = null } : p).ToArray();
        if (version != 11 || players.Max(p => p.RulesVersion) < 12)
            return players;
        return players.Select(p => p.RulesVersion < 12 || p.Companion == null ? p :
            p with { Companion = p.Companion.UnitId == 5110 ? p.Companion with { ThirdLevel = 0, AuraLevel = 0 } : null }).ToArray();
    }

    private MatchView View(Match m, int after) => new(m.Id, m.Ranked ? "ranked" : mode, m.Status, m.Seed, MatchPlayers(m.Players),
        m.Turn, m.Events[after..], m.Pending.Select(c => c != null).ToArray(),
        m.Reports.Select(r => r != null).ToArray(), m.WinnerSeat, m.Reason, m.FinishedAtUnixSeconds, m.Receipts,
        m.Ranked && m.Reason == "consensus" && m.WinnerSeat >= 0 && m.ChestEntrants?.Contains(m.Players[m.WinnerSeat].GuestId) == true);

    private MatchView Replace(Match match, int after)
    {
        var next = state;
        if (match.Ranked && match.Status == "finished" && match.Receipts == null)
        {
            RestoreArenaSoulHistory();
            match = match with { Receipts = SettleRanked(match) };
            next = AwardLeagueChest(match);
            next = CreditArenaSouls(next,match);
        }
        Commit(next with { Matches = next.Matches.Select(m => m.Id == match.Id ? match : m).ToArray() });
        return View(match, after);
    }

    private QueueView QueueStatusCore(string guest)
    {
        if (state.Queue.Contains(guest))
            return new QueueView("queued", null, FindEntry(guest)?.UnratedOnly == true ? "unrated" : null);
        string? id = FindEntry(guest)?.MatchId;
        return new QueueView(id == null ? "idle" : "matched", id);
    }

    private Entry? FindEntry(string id) => state.Entries.FirstOrDefault(e => e.Player.GuestId == id);

    private Entry[] EntriesWithPlayer(Entry entry) =>
        [.. state.Entries.Where(e => e.Player.GuestId != entry.Player.GuestId), entry];

    private static GuildError Invalid(string code, string message) => new(400, code, message);
    private static GuildError Conflict(string code, string message) => new(409, code, message);
    private static GuildError DifferentCommand() => Conflict("command_changed", "Действие этого хода уже принято.");

    private void Commit(Database next)
    {
        AtomicJsonSnapshot.Write(path, next);
        state = next;
    }
}
