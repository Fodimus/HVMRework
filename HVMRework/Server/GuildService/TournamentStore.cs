using BattleArena.Tournaments;
using System.Text.Json;

namespace BattleArena.Guilds;

public partial class ArenaStore
{
    private const int TournamentPhases = LocalCupRules.Rounds;
    private const int TournamentSeconds = LocalCupRules.BattleSeconds; // One paired turn advances one second.
    private sealed record Cup(string Id, ArenaPlayer[] Players, string[] MatchIds, bool[] Ready);
    private static readonly Lazy<int> TournamentTeamLevel = new(() =>
    {
        using var data = JsonDocument.Parse(File.ReadAllBytes(Path.Combine(AppContext.BaseDirectory, "TournamentCatalog.json")));
        return data.RootElement.GetProperty("RequiredTeamLevel").GetInt32();
    });

    internal TournamentSquad PublishTournament(ProfileView profile, TournamentSquad input)
    {
        if (input.TeamLevel < TournamentTeamLevel.Value || input.TeamLevel > 351)
            throw Invalid("team_level", $"Турнир доступен с {TournamentTeamLevel.Value} уровня команды.");
        var player = ValidatePlayer(profile, new ArenaSquad(input.Heroes, input.RulesVersion, input.Companion));
        if (!PetBondCatalog.ValidRoster(player.Heroes, input.TeamLevel) || player.Companion?.Level > PetBondCatalog.MaxLevel(input.TeamLevel))
            throw Invalid("bond_invalid", "Уровень питомца ограничен уровнем команды.");
        if (player.Heroes.Any(h => h.Level < LocalCupRules.MinimumHeroLevel))
            throw Invalid("hero_level", $"В турнире могут участвовать герои от {LocalCupRules.MinimumHeroLevel} уровня.");
        lock (gate)
        {
            var existing = FindEntry(profile.Id);
            var cup = FindCup(existing?.CupId);
            if (existing != null && existing.TeamLevel == input.TeamLevel && existing.Player.RulesVersion == player.RulesVersion &&
                existing.Player.Companion == player.Companion && SameHeroes(existing.Player.Heroes, player.Heroes))
                return new TournamentSquad(existing.TeamLevel, existing.Player.Heroes, player.RulesVersion, player.Companion);
            if (state.Queue.Contains(profile.Id) || (cup != null && !CupClosed(cup)))
                throw Conflict("squad_locked", "Отряд зарегистрирован в очереди или уже участвует в кубке.");
            var entry = new Entry(player, null, input.TeamLevel, existing?.CupId);
            Commit(state with { Entries = EntriesWithPlayer(entry) });
            return new TournamentSquad(entry.TeamLevel, player.Heroes, player.RulesVersion, player.Companion);
        }
    }

    internal static bool SameHeroes(ArenaHero[] a, ArenaHero[] b) => a.Length == b.Length &&
        a.Zip(b).All(pair => pair.First.UnitId == pair.Second.UnitId && pair.First.Level == pair.Second.Level &&
            pair.First.Stars == pair.Second.Stars && pair.First.Rank == pair.Second.Rank &&
            pair.First.BondPetId == pair.Second.BondPetId && pair.First.BondPetLevel == pair.Second.BondPetLevel &&
            pair.First.BondPetRank == pair.Second.BondPetRank && pair.First.BondLevel == pair.Second.BondLevel &&
            pair.First.Equipment!.SequenceEqual(pair.Second.Equipment!) &&
            pair.First.Skills!.OrderBy(s => s.SkillId).SequenceEqual(pair.Second.Skills!.OrderBy(s => s.SkillId)));

    internal TournamentSquad TournamentSquadFor(string guest)
    {
        lock (gate)
        {
            var entry = FindEntry(guest);
            return new TournamentSquad(entry?.TeamLevel ?? 0, entry?.Player.Heroes ?? [], entry?.Player.RulesVersion ?? 0, entry?.Player.Companion);
        }
    }

    internal TournamentView TournamentQueue(string guest)
    {
        lock (gate) return TournamentQueueCore(guest);
    }

    internal TournamentView TournamentCup(string guest, string id)
    {
        lock (gate) return CupView(ParticipantCup(guest, id), guest);
    }

    internal TournamentView JoinTournament(string guest, string? afterMatchId, string? afterCupId)
    {
        lock (gate)
        {
            if (afterMatchId != null && afterCupId != null)
                throw Invalid("transition_invalid", "Укажите предыдущий бой или завершённый кубок.");
            var entry = FindEntry(guest) ?? throw Conflict("squad_required", "Сначала выберите турнирный отряд.");
            var cup = FindCup(entry.CupId);
            if (afterMatchId != null)
            {
                if (cup == null || !cup.MatchIds.Contains(afterMatchId))
                    throw Conflict("phase_mismatch", "Этот бой не принадлежит текущему кубку.");
                if (afterMatchId != cup.MatchIds[^1] || CupClosed(cup))
                    return TournamentQueueCore(guest);
                if (!LastMatch(cup).Terminal) throw Conflict("phase_open", "Сначала завершите текущий бой.");
                int seat = Seat(cup, guest);
                if (!cup.Ready[seat])
                {
                    var ready = (bool[])cup.Ready.Clone();
                    ready[seat] = true;
                    if (!ready[1 - seat]) Commit(state with { Cups = CupsWith(cup with { Ready = ready }) });
                    else
                    {
                        var match = NewMatch(cup.Players);
                        var next = cup with { MatchIds = [.. cup.MatchIds, match.Id], Ready = new bool[2] };
                        Commit(state with { Matches = [.. state.Matches, match], Cups = CupsWith(next) });
                    }
                }
                return TournamentQueueCore(guest);
            }
            if (afterCupId != null)
            {
                var previous = ParticipantCup(guest, afterCupId);
                if (previous.Id != cup?.Id) return TournamentQueueCore(guest);
                if (!CupClosed(previous)) throw Conflict("cup_open", "Текущий кубок ещё не завершён.");
            }
            else if (cup != null) return TournamentQueueCore(guest);

            if (state.Queue.Contains(guest)) return TournamentQueueCore(guest);
            if (state.Queue.Length == 0)
                Commit(state with { Queue = [guest] });
            else
            {
                var waiting = FindEntry(state.Queue[0])!;
                var match = NewMatch([waiting.Player, entry.Player]);
                var started = new Cup(Guid.NewGuid().ToString("N"), match.Players, [match.Id], new bool[2]);
                var entries = state.Entries.Select(e => e.Player.GuestId == guest || e.Player.GuestId == waiting.Player.GuestId
                    ? e with { CupId = started.Id } : e).ToArray();
                Commit(state with { Queue = state.Queue[1..], Matches = [.. state.Matches, match],
                    Cups = [.. state.Cups ?? [], started], Entries = entries });
            }
            return TournamentQueueCore(guest);
        }
    }

    internal TournamentView CancelTournament(string guest, string? afterMatchId)
    {
        lock (gate)
        {
            var cup = FindCup(FindEntry(guest)?.CupId);
            if (afterMatchId != null && (cup == null || !cup.MatchIds.Contains(afterMatchId)))
                throw Conflict("phase_mismatch", "Этот бой не принадлежит текущему кубку.");
            if (state.Queue.Contains(guest) && afterMatchId == null)
                Commit(state with { Queue = state.Queue.Where(id => id != guest).ToArray() });
            else if (cup != null && afterMatchId == cup.MatchIds[^1] && cup.Ready[Seat(cup, guest)])
            {
                var ready = (bool[])cup.Ready.Clone();
                ready[Seat(cup, guest)] = false;
                Commit(state with { Cups = CupsWith(cup with { Ready = ready }) });
            }
            return TournamentQueueCore(guest);
        }
    }

    private Cup? FindCup(string? id) => id == null ? null : state.Cups?.FirstOrDefault(c => c.Id == id);
    private static int Seat(Cup cup, string guest) => Array.FindIndex(cup.Players, p => p.GuestId == guest);
    private Cup ParticipantCup(string guest, string id)
    {
        var cup = FindCup(id);
        return cup != null && Seat(cup, guest) >= 0 ? cup : throw new GuildError(404, "cup_not_found", "Кубок не найден.");
    }
    private Cup[] CupsWith(Cup updated) => state.Cups!.Select(c => c.Id == updated.Id ? updated : c).ToArray();
    private Match LastMatch(Cup cup) => state.Matches.First(m => m.Id == cup.MatchIds[^1]);
    private bool CupClosed(Cup cup) => LastMatch(cup) is { Status: "disputed" } ||
        (cup.MatchIds.Length == TournamentPhases && LastMatch(cup).Terminal);

    private TournamentView TournamentQueueCore(string guest)
    {
        if (state.Queue.Contains(guest)) return new("queued", null, 0, null, true, [], []);
        var cup = FindCup(FindEntry(guest)?.CupId);
        return cup == null ? new("idle", null, 0, null, false, [], []) : CupView(cup, guest);
    }

    private TournamentView CupView(Cup cup, string guest)
    {
        var last = LastMatch(cup);
        string status = last.Status == "disputed" ? "disputed" : !last.Terminal ? "matched" :
            cup.MatchIds.Length == TournamentPhases ? "finished" : "between";
        var points = new int[2];
        var completed = new List<TournamentRound>(TournamentPhases);
        for (int i = 0; i < cup.MatchIds.Length; i++)
        {
            var match = state.Matches.First(m => m.Id == cup.MatchIds[i]);
            if (match.Status != "finished") continue;
            completed.Add(new TournamentRound(i + 1, match.Id,
                match.Reason == "consensus" ? match.Reports[0]?.StateHash : null));
            if (match.WinnerSeat < 0) { points[0] += LocalCupRules.DrawPoints; points[1] += LocalCupRules.DrawPoints; }
            else points[match.WinnerSeat] += LocalCupRules.WinPoints;
        }
        var standings = cup.Players.Select((p, i) =>
        {
            int place = points[i] < points[1 - i] ? 2 : 1;
            int coins = status == "finished" ? (place == 1 ? LocalCupRules.FirstPlaceCoins : LocalCupRules.SecondPlaceCoins) : 0;
            return new TournamentStanding(p.GuestId, p.DisplayName, points[i], place, coins);
        }).OrderBy(p => p.Place).ToArray();
        return new TournamentView(status, cup.Id, cup.MatchIds.Length, last.Id, cup.Ready[Seat(cup, guest)],
            standings, completed.ToArray());
    }
}
