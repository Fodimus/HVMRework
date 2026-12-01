using System.Security.Cryptography;
using System.Text.Json;

namespace BattleArena.Guilds;

public sealed class HydraStore
{
    const int MaxTickets = 10, MinHeroes = 1, MaxHeroes = 5, Seconds = 90;
    const long EventSeconds = 48 * 60 * 60;
    static readonly int[] ChestStages = [1, 3, 6];
    sealed record Roster(string GuestId, int TeamLevel, ArenaHero[] Heroes);
    sealed record Run(string RequestId, HydraAttempt Attempt);
    sealed record Member(string Id, string Name, Roster? Roster, string[] OpenedArenaChests, Run[] Runs, HydraPrize? Prize);
    sealed record GuildEvent(string Id, string GuildId, long Start, long End, Member[] Members, string[] PreexistingChests,
        string? RoundId = null, string? GuildName = null, int BadgeBackground = 17, int BadgeEmblem = 1,
        string? LeaderId = null);
    sealed record Database(int Version, Roster[] Rosters, GuildEvent[] Events);
    sealed record BossLevel(int Level, int Health);
    sealed record BossCatalog(int UnitId, int RequiredTeamLevel, BossLevel[] Levels);

    readonly object gate = new();
    readonly string path;
    readonly GuildStore guilds;
    readonly ArenaStore arena;
    readonly Func<long> now;
    readonly BossCatalog boss;
    readonly HashSet<int> playable;
    readonly int totalHealth;
    Database db;

    public HydraStore(string path, GuildStore guilds, ArenaStore arena, Func<long> utcNow)
    {
        this.path = path;
        this.guilds = guilds;
        this.arena = arena;
        now = utcNow;
        boss = JsonSerializer.Deserialize<BossCatalog>(File.ReadAllBytes(Path.Combine(AppContext.BaseDirectory, "GuildBoss.json")))
            ?? throw new InvalidDataException("Missing guild boss catalog.");
        totalHealth = boss.Levels.Sum(l => l.Health);
        using var heroes = JsonDocument.Parse(File.ReadAllBytes(Path.Combine(AppContext.BaseDirectory, "HeroCollection.json")));
        playable = heroes.RootElement.GetProperty("Heroes").EnumerateArray().Select(h => h.GetProperty("UnitId").GetInt32()).ToHashSet();
        db = File.Exists(path) ? JsonSerializer.Deserialize<Database>(File.ReadAllBytes(path))
            ?? throw new InvalidDataException("Empty Hydra database.") : new Database(1, [], []);
        if (db.Version != 1 || db.Rosters == null || db.Events == null) throw new InvalidDataException("Unsupported Hydra database.");
    }

    T WithGuild<T>(string guest, Func<GuildDetail, long, T> action) =>
        guilds.WithGuild(guest, guild => { lock (gate) return action(guild, now()); });

    public HydraState State(string guest, string? eventId) => WithGuild(guest, (guild, time) =>
        View(guild, guest, eventId == null ? Latest(guild.Id) : Find(guild.Id, eventId), time));

    public HydraState Publish(string guest, HydraRosterInput input) => WithGuild(guest, (guild, time) =>
    {
        if (input.TeamLevel is < 1 or > 351 || input.Heroes == null || input.Heroes.Length < 1 ||
            input.Heroes.Length > playable.Count || input.Heroes.Any(h => h == null || !playable.Contains(h.UnitId) ||
            (h.Level > input.TeamLevel && !(input.TeamLevel == 1 && h.Level == 2 && h.UnitId is 1 or 2 or 45))) ||
            input.Heroes.Select(h => h.UnitId).Distinct().Count() != input.Heroes.Length)
            throw Invalid("roster_invalid", "Проверьте уровень команды и состав коллекции героев.");
        var roster = new Roster(guest, input.TeamLevel, input.Heroes.Select(ArenaStore.ValidateHero).ToArray());
        if (!PetBondCatalog.ValidRoster(roster.Heroes, input.TeamLevel))
            throw Invalid("bond_invalid", "Проверьте уровень питомцев и их назначение в коллекции.");
        var current = Latest(guild.Id);
        var member = current?.Members.FirstOrDefault(m => m.Id == guest);
        bool capture = current != null && time < current.End && member != null && member.Roster == null &&
            input.TeamLevel >= boss.RequiredTeamLevel;
        var prior = Published(guest);
        if (!capture && prior?.TeamLevel == roster.TeamLevel && ArenaStore.SameHeroes(prior.Heroes, roster.Heroes))
            return View(guild, guest, current, time);
        var next = db with { Rosters = [.. db.Rosters.Where(r => r.GuestId != guest), roster] };
        if (capture)
        {
            current = WithMember(current!, member! with { Roster = roster });
            next = WithEvent(next, current);
        }
        Commit(next);
        return View(guild, guest, current, time);
    });

    public HydraState Start(string guest, string? previousId) => WithGuild(guest, (guild, time) =>
    {
        if (guest != guild.LeaderId) throw Conflict("leader_required", "Начать событие может глава гильдии.");
        var latest = Latest(guild.Id);
        if (string.IsNullOrEmpty(previousId)) previousId = null;
        if (previousId != null) _ = Find(guild.Id, previousId);
        if (latest != null && (time < latest.End || latest.Id != previousId)) return View(guild, guest, latest, time);
        if (OpenRound(time) != null) return View(guild, guest, latest, time);
        var roster = Published(guest);
        if (roster == null || roster.TeamLevel < boss.RequiredTeamLevel) throw LevelRequired();
        string roundId = Guid.NewGuid().ToString("N");
        var before = arena.ChestMatchesAt(time);
        var enrolled = guilds.EventParticipants().Select(team =>
        {
            var members = team.Members.Select(m =>
            {
                var captured = Published(m.Id);
                return new Member(m.Id, m.DisplayName, captured?.TeamLevel >= boss.RequiredTeamLevel ? captured : null, [], [], null);
            }).ToArray();
            return new GuildEvent(Guid.NewGuid().ToString("N"), team.Id, time, checked(time + EventSeconds),
                members, before, roundId, team.Name, team.BadgeBackground, team.BadgeEmblem, team.LeaderId);
        }).ToArray();
        Commit(db with { Events = [.. db.Events, .. enrolled] });
        return View(guild, guest, enrolled.Single(ev => ev.GuildId == guild.Id), time);
    });

    public HydraState OpenArenaChest(string guest, HydraArenaChestInput input) => WithGuild(guest, (guild, time) =>
    {
        var e = Find(guild.Id, input.EventId);
        var m = Participant(e, guest);
        if (m.OpenedArenaChests.Contains(input.MatchId)) return View(guild, guest, e, time);
        CheckOpen(e, m, time);
        if (Tickets(m) >= MaxTickets) throw Conflict("tickets_full", "Запас атак заполнен.");
        if (!AvailableChests(e, m).Contains(input.MatchId)) throw Invalid("chest_unearned", "Сундук за этот бой Арены недоступен.");
        return Save(guild, guest, e, m with { OpenedArenaChests = [.. m.OpenedArenaChests, input.MatchId] }, time);
    });

    public HydraState Begin(string guest, HydraBeginInput input) => WithGuild(guest, (guild, time) =>
    {
        var e = Find(guild.Id, input.EventId);
        var m = Participant(e, guest);
        if (!Guid.TryParse(input.RequestId, out var key) || key == Guid.Empty || input.HeroIds == null)
            throw Invalid("attempt_invalid", "Не удалось определить попытку или выбранный отряд.");
        string requestId = key.ToString("N");
        var replay = m.Runs.FirstOrDefault(r => r.RequestId == requestId);
        if (replay != null)
        {
            if (!replay.Attempt.HeroIds.SequenceEqual(input.HeroIds)) throw Conflict("attempt_changed", "Отряд этой попытки уже зафиксирован.");
            return View(guild, guest, e, time, replay.Attempt.Status == "finished" ? replay.Attempt : null);
        }
        CheckOpen(e, m, time);
        if (m.Runs.Any(r => r.Attempt.Status == "active")) throw Conflict("attempt_active", "Продолжите начатый бой.");
        if (Tickets(m) < 1) throw Conflict("no_attacks", "Откройте сундук Арены, чтобы получить атаку.");
        if (input.HeroIds.Length is < MinHeroes or > MaxHeroes || input.HeroIds.Distinct().Count() != input.HeroIds.Length)
            throw Invalid("team_invalid", "Выберите от одного до пяти разных героев.");
        var used = Used(m);
        if (input.HeroIds.Any(used.Contains)) throw Conflict("hero_used", "Этот герой уже участвовал в атаке.");
        var owned = m.Roster!.Heroes.ToDictionary(h => h.UnitId);
        if (input.HeroIds.Any(id => !owned.ContainsKey(id))) throw Invalid("hero_not_owned", "Этого героя нет в зарегистрированном составе.");
        var squad = input.HeroIds.Select(id => owned[id]).ToArray();
        // Every level starts at its published HP and credits at most that HP. The local service trusts
        // the client's damage within that physical limit; an authoritative simulation is not performed here.
        var attempt = new HydraAttempt(Guid.NewGuid().ToString("N"), e.Id, "active", input.HeroIds, squad, boss.UnitId, 1,
            RandomNumberGenerator.GetInt32(1, int.MaxValue), Seconds, totalHealth, 0, boss.Levels[0].Health, 0, 1);
        return Save(guild, guest, e, m with { Runs = [.. m.Runs, new Run(requestId, attempt)] }, time);
    });

    public HydraState Finish(string guest, HydraFinishInput input) => WithGuild(guest, (guild, time) =>
    {
        var e = Find(guild.Id, input.EventId);
        var m = Participant(e, guest);
        var run = m.Runs.FirstOrDefault(r => r.Attempt.Id == input.AttemptId)
            ?? throw new GuildError(404, "attempt_not_found", "Ваша попытка не найдена.");
        var a = run.Attempt;
        if (a.Status == "finished")
        {
            if (a.CreditedDamage != input.Damage) throw Conflict("result_changed", "Итог попытки уже зафиксирован.");
            return View(guild, guest, e, time, a);
        }
        CheckOpen(e, m, time);
        if (input.Damage < 0 || input.Damage > a.DamageCap) throw Invalid("damage_invalid", "Урон превышает предел зарегистрированного отряда.");
        int souls = 0, remaining = input.Damage;
        foreach (var level in boss.Levels)
        {
            if (remaining < level.Health) break;
            remaining -= level.Health;
            souls++;
        }
        var completed = a with { Status = "finished", CreditedDamage = input.Damage, Souls = souls,
            ReachedLevel = Math.Min(boss.Levels.Length, 1 + souls) };
        return Save(guild, guest, e, m with { Runs = m.Runs.Select(r => r == run ? r with { Attempt = completed } : r).ToArray() }, time);
    });

    public HydraState Claim(string guest, string eventId) => WithGuild(guest, (guild, time) =>
    {
        var e = Find(guild.Id, eventId);
        var m = Participant(e, guest);
        if (m.Prize != null) return View(guild, guest, e, time);
        int level = ChestLevel(Souls(e));
        if (time < e.End || level == 0 || m.Roster == null) throw Conflict("prize_locked", "Сундук события ещё недоступен.");
        var prize = new HydraPrize(e.Id, level, 0, time);
        return Save(guild, guest, e, m with { Prize = prize }, time);
    });

    HydraState View(GuildDetail guild, string guest, GuildEvent? e, long time, HydraAttempt? lastOverride = null)
    {
        var member = e?.Members.FirstOrDefault(m => m.Id == guest);
        var roster = e == null ? Published(guest) : member?.Roster;
        bool closed = e != null && time >= e.End;
        var members = e?.Members.Select(m => new HydraMember(m.Id, m.Name, m.Runs.Sum(r => (long)r.Attempt.CreditedDamage),
            m.Runs.Length, m.Runs.Sum(r => r.Attempt.Souls), m.Roster?.TeamLevel ?? 0, m.Id == guest,
            e.LeaderId == null ? null : e.LeaderId == m.Id ? "leader" : "member")).ToArray() ?? [];
        int souls = members.Sum(m => m.Souls), chest = ChestLevel(souls);
        var prizes = db.Events.SelectMany(ev => ev.Members).Where(m => m.Id == guest && m.Prize != null).Select(m => m.Prize!).ToArray();
        var unclaimed = db.Events.Where(ev => ev.GuildId == guild.Id && time >= ev.End &&
            ev.Members.Any(m => m.Id == guest && m.Roster != null && m.Prize == null) && ChestLevel(Souls(ev)) > 0).Select(ev => ev.Id).ToArray();
        var open = OpenRound(time);
        return new HydraState(e?.Id, guild.Id, e == null ? "idle" : closed ? "finished" : "active", boss.UnitId, 1,
            boss.RequiredTeamLevel, MaxTickets, member == null ? 0 : Tickets(member), MinHeroes, MaxHeroes, Seconds,
            boss.Levels[0].Health, boss.Levels[0].Health, members.Sum(m => m.Damage), e?.End ?? 0,
            member == null ? [] : Used(member).ToArray(), roster?.Heroes.Select(h => h.UnitId).ToArray() ?? [],
            closed ? null : member?.Runs.LastOrDefault(r => r.Attempt.Status == "active")?.Attempt,
            lastOverride ?? member?.Runs.LastOrDefault(r => r.Attempt.Status == "finished")?.Attempt, members,
            guest == guild.LeaderId, e != null && member != null && roster != null,
            closed && chest > 0 && member is { Roster: not null, Prize: null }, member?.Prize != null,
            souls, chest, member?.Prize?.Coins ?? 0, !closed && e != null && member?.Roster != null ? AvailableChests(e, member) : [],
            unclaimed, prizes, roster?.Heroes ?? [], Rankings(e ?? open, guild), open?.End ?? 0, time, ChestStages);
    }

    GuildEvent? OpenRound(long time) => db.Events.LastOrDefault(ev => ev.Start <= time && time < ev.End);

    HydraStanding[] Rankings(GuildEvent? selected, GuildDetail viewer)
    {
        if (selected == null) return [];
        // Pre-round databases stored a private event under its own ID. Its archive stays independent.
        string round = selected.RoundId ?? selected.Id;
        var scores = db.Events.Where(ev => (ev.RoundId ?? ev.Id) == round)
            .Select(ev => new HydraStanding(0, ev.GuildId, ev.GuildName ??
                (ev.GuildId == viewer.Id ? viewer.Name : "Гильдия"), Souls(ev), ev.BadgeBackground, ev.BadgeEmblem))
            .OrderByDescending(row => row.Souls).ThenBy(row => row.GuildName, StringComparer.Ordinal)
            .ThenBy(row => row.GuildId, StringComparer.Ordinal).ToArray();
        int place = 1;
        for (int i = 0; i < scores.Length; i++)
        {
            if (i > 0 && scores[i].Souls != scores[i-1].Souls) place = i + 1;
            scores[i] = scores[i] with { Place = place };
        }
        return scores;
    }

    string[] AvailableChests(GuildEvent e, Member m)
    {
        var redeemed = db.Events.SelectMany(ev => ev.Members).Where(p => p.Id == m.Id)
            .SelectMany(p => p.OpenedArenaChests).ToHashSet();
        return arena.ChestMatches(m.Id, e.Start, e.End).Where(id => !redeemed.Contains(id) && !e.PreexistingChests.Contains(id)).ToArray();
    }
    static int Tickets(Member m) => m.OpenedArenaChests.Length - m.Runs.Length;
    static HashSet<int> Used(Member m) => m.Runs.SelectMany(r => r.Attempt.HeroIds).ToHashSet();
    static int Souls(GuildEvent e) => e.Members.Sum(m => m.Runs.Sum(r => r.Attempt.Souls));
    static int ChestLevel(int souls) => ChestStages.Count(target => souls >= target);
    static GuildError Invalid(string code, string message) => new(400, code, message);
    static GuildError Conflict(string code, string message) => new(409, code, message);
    GuildError LevelRequired() => Conflict("team_level", $"Для атаки требуется {boss.RequiredTeamLevel} уровень команды.");
    void CheckOpen(GuildEvent e, Member m, long time)
    {
        if (time < e.Start || time >= e.End) throw Conflict("event_closed", "Событие Гидры закончилось.");
        if (m.Roster == null) throw LevelRequired();
    }
    Roster? Published(string guest) => db.Rosters.FirstOrDefault(r => r.GuestId == guest);
    GuildEvent? Latest(string guild) => db.Events.LastOrDefault(e => e.GuildId == guild);
    GuildEvent Find(string guild, string? id) => db.Events.FirstOrDefault(e => e.GuildId == guild && e.Id == id)
        ?? throw new GuildError(404, "event_not_found", "Событие вашей гильдии не найдено.");
    static Member Participant(GuildEvent e, string guest) => e.Members.FirstOrDefault(m => m.Id == guest)
        ?? throw Conflict("not_enrolled", "Требуется состоять в гильдии на момент начала события.");
    static GuildEvent WithMember(GuildEvent e, Member updated) =>
        e with { Members = e.Members.Select(m => m.Id == updated.Id ? updated : m).ToArray() };
    static Database WithEvent(Database next, GuildEvent updated) =>
        next with { Events = next.Events.Select(ev => ev.Id == updated.Id ? updated : ev).ToArray() };
    HydraState Save(GuildDetail guild, string guest, GuildEvent e, Member updated, long time)
    {
        var changed = WithMember(e, updated);
        Commit(WithEvent(db, changed));
        return View(guild, guest, changed, time);
    }
    void Commit(Database next)
    {
        string tmp = path + ".tmp";
        using (var stream = new FileStream(tmp, FileMode.Create, FileAccess.Write, FileShare.None))
        {
            JsonSerializer.Serialize(stream, next);
            stream.Flush(true);
        }
        File.Move(tmp, path, true);
        db = next;
    }
}
