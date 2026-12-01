using System.Security.Claims;

namespace BattleArena.Guilds;

public record TournamentSquad(int TeamLevel, ArenaHero[] Heroes, int RulesVersion = 0,
    [property: System.Text.Json.Serialization.JsonIgnore(Condition = System.Text.Json.Serialization.JsonIgnoreCondition.WhenWritingNull)] ArenaCompanion? Companion = null);
public record TournamentStanding(string GuestId, string DisplayName, int Points, int Place, int Coins);
public record TournamentRound(int Phase, string MatchId, string? StateHash);
public record TournamentView(string Status, string? CupId, int Phase, string? MatchId, bool Ready,
    TournamentStanding[] Standings, TournamentRound[] Rounds, int TicketCost = BattleArena.Tournaments.LocalCupRules.EntryTickets);

public sealed class TournamentStore(string path) : ArenaStore(path, "tournament");

public static class TournamentApi
{
    public static void MapTournament(this RouteGroupBuilder api)
    {
        var tournament = api.MapGroup("/tournament");
        tournament.MapPut("/squad", (TournamentSquad squad, ClaimsPrincipal guest, GuildStore guests, TournamentStore store) =>
            store.PublishTournament(guests.Profile(Id(guest)), squad));
        tournament.MapGet("/squad", (ClaimsPrincipal guest, TournamentStore store) => store.TournamentSquadFor(Id(guest)));
        tournament.MapGet("/queue", (ClaimsPrincipal guest, TournamentStore store) => store.TournamentQueue(Id(guest)));
        tournament.MapPost("/queue", (string? afterMatchId, string? afterCupId, ClaimsPrincipal guest, TournamentStore store) =>
            store.JoinTournament(Id(guest), afterMatchId, afterCupId));
        tournament.MapDelete("/queue", (string? afterMatchId, ClaimsPrincipal guest, TournamentStore store) =>
            store.CancelTournament(Id(guest), afterMatchId));
        tournament.MapGet("/cups/{id}", (string id, ClaimsPrincipal guest, TournamentStore store) =>
            store.TournamentCup(Id(guest), id));
        var matches = tournament.MapGroup("/matches/{id}");
        matches.MapGet("", (string id, int? after, ClaimsPrincipal guest, TournamentStore store) =>
            store.View(Id(guest), id, after ?? 0));
        matches.MapPost("/commands", (string id, ArenaCommand command, ClaimsPrincipal guest, TournamentStore store) =>
            store.Command(Id(guest), id, command));
        matches.MapPost("/result", (string id, ArenaResult report, ClaimsPrincipal guest, TournamentStore store) =>
            store.Report(Id(guest), id, report));
        matches.MapPost("/forfeit", (string id, ClaimsPrincipal guest, TournamentStore store) =>
            store.Forfeit(Id(guest), id));
    }

    private static string Id(ClaimsPrincipal guest) => guest.FindFirstValue(ClaimTypes.NameIdentifier)!;
}
