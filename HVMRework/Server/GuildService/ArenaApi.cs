using System.Security.Claims;
using System.Text.Json.Serialization;

namespace BattleArena.Guilds;

public record ArenaSkill(int SkillId, int Level);
public record ArenaHero(int UnitId, int Level, int Stars, int Rank, int[]? Equipment, ArenaSkill[]? Skills,
    [property: JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault)] int BondPetId = 0,
    [property: JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault)] int BondPetLevel = 0,
    [property: JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault)] int BondPetRank = 0,
    [property: JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault)] int BondLevel = 0,
    [property: JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)] int[]? Enchantments = null);
public record ArenaCompanion(
    [property: JsonRequired] int UnitId,
    [property: JsonRequired] int Level,
    [property: JsonRequired] int Rank,
    [property: JsonRequired] int Stars,
    [property: JsonRequired] int EquippedMask,
    [property: JsonRequired] int PrimaryLevel,
    [property: JsonRequired] int SupportLevel,
    [property: JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault)] int ThirdLevel = 0,
    [property: JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault)] int AuraLevel = 0);
public record ArenaSquad(ArenaHero[] Heroes, int RulesVersion = 0,
    [property: JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)] ArenaCompanion? Companion = null,
    [property: JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault)] int PortPower = 0,
    [property: JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingDefault)] int TeamLevel = 0);
public record ArenaCommand(int Turn, string Action, int UnitId);
public record ArenaResult(int Turn, int WinnerSeat, string StateHash);
public record ArenaPlayerBadge(int TeamLevel, int Rating,
    [property: JsonIgnore(Condition=JsonIgnoreCondition.WhenWritingNull)] string? GuildName=null);
public record ArenaPlayer(string GuestId, string DisplayName, ArenaHero[] Heroes, int RulesVersion = 0,
    [property: JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)] ArenaCompanion? Companion = null,
    [property: JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)] ArenaPlayerBadge? Badge = null);
public record ArenaEvent(int Seq, int Turn, int Seat, string Action, int UnitId);
public record QueueView(string Status, string? MatchId,
    [property: JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)] string? Mode = null);
public record MatchView(string Id, string Mode, string Status, int Seed, ArenaPlayer[] Players, int CompletedTurn,
    ArenaEvent[] Events, bool[] Submitted, bool[] Reported, int WinnerSeat, string? Reason, long FinishedAtUnixSeconds = 0,
    ArenaReceipt[]? Receipts = null, bool PrizeChestAwarded = false);

public record ArenaReceipt(string Id, string GuestId, string? MatchId, int RatingBefore, int RatingAfter,
    int LeagueBefore, int LeagueAfter, int ArenaCoins, int TeamExp, int OpeningCoins, int PaidWinNumber, long IssuedAtUnixSeconds);
public record ArenaStanding(int Place, string DisplayName, int Rating, int League, string LeagueName);
public record ArenaHistory(ArenaReceipt[] Receipts, ArenaStanding? Self, ArenaStanding[] Leaders,
    int PaidWinsToday, int PaidWinLimit, int NextLeagueRating);

public static class ArenaApi
{
    public static void MapArena(this RouteGroupBuilder api)
    {
        api.MapSpaceport();
        var arena = api.MapGroup("/arena");
        arena.MapPut("/squad", (ArenaSquad squad, ClaimsPrincipal guest, GuildStore guests, ArenaStore store) =>
            store.Publish(guests.Profile(Id(guest)), squad));
        arena.MapGet("/squad", (ClaimsPrincipal guest, ArenaStore store) => store.Squad(Id(guest)));
        arena.MapGet("/queue", (ClaimsPrincipal guest, ArenaStore store) => store.QueueStatus(Id(guest)));
        arena.MapPost("/queue", (ClaimsPrincipal guest, ArenaStore store) => store.JoinQueue(Id(guest)));
        arena.MapPost("/unrated-queue", (ClaimsPrincipal guest, ArenaStore store) => store.JoinQueue(Id(guest), unratedOnly: true));
        arena.MapPost("/ranked-queue", (ClaimsPrincipal guest, ArenaStore store) => store.JoinQueue(Id(guest), true));
        arena.MapPost("/chest-queue", (ClaimsPrincipal guest, ArenaStore store) => store.JoinQueue(Id(guest), true, true));
        arena.MapGet("/chests", (ClaimsPrincipal guest, ArenaStore store) => store.Chests(Id(guest)));
        arena.MapPost("/soul-chests/{sequence:int}/reserve", (int sequence, SoulReservationRequest request,
            ClaimsPrincipal guest, ArenaStore store) => store.ReserveArenaSoulChest(Id(guest),sequence,request.UtcOffsetMinutes));
        arena.MapPost("/chests/{id}/start", (string id, ClaimsPrincipal guest, ArenaStore store) => store.ChangeChest(Id(guest), id, false));
        arena.MapPost("/chests/{id}/claim", (string id, ClaimsPrincipal guest, ArenaStore store) => store.ChangeChest(Id(guest), id, true));
        arena.MapPost("/chests/{id}/rush", (string id, RushChestRequest request, ClaimsPrincipal guest, ArenaStore store) =>
            store.RushChest(Id(guest), id, request));
        arena.MapPut("/chests/auto", (ChestAuto setting, ClaimsPrincipal guest, ArenaStore store) => store.SetChestAuto(Id(guest), setting.Enabled));
        arena.MapGet("/history", (ClaimsPrincipal guest, ArenaStore store) => store.History(Id(guest)));
        arena.MapDelete("/queue", (ClaimsPrincipal guest, ArenaStore store) => store.CancelQueue(Id(guest)));
        var matches = arena.MapGroup("/matches/{id}");
        matches.MapGet("", (string id, int? after, ClaimsPrincipal guest, ArenaStore store) =>
            store.View(Id(guest), id, after ?? 0));
        matches.MapPost("/commands", (string id, ArenaCommand command, ClaimsPrincipal guest, ArenaStore store) =>
            store.Command(Id(guest), id, command));
        matches.MapPost("/result", (string id, ArenaResult report, ClaimsPrincipal guest, ArenaStore store) =>
            store.Report(Id(guest), id, report));
        matches.MapPost("/forfeit", (string id, ClaimsPrincipal guest, ArenaStore store) =>
            store.Forfeit(Id(guest), id));
    }

    private static string Id(ClaimsPrincipal guest) => guest.FindFirstValue(ClaimTypes.NameIdentifier)!;
}
