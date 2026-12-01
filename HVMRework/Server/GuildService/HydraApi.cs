using System.Security.Claims;

namespace BattleArena.Guilds;

public record HydraRosterInput(int TeamLevel, ArenaHero[] Heroes);
public record HydraStanding(int Place, string GuildId, string GuildName, int Souls, int BadgeBackground, int BadgeEmblem);
public record HydraStartInput(string? PreviousEventId);
public record HydraArenaChestInput(string EventId, string MatchId);
public record HydraBeginInput(string EventId, string RequestId, int[] HeroIds);
public record HydraFinishInput(string EventId, string AttemptId, int Damage);
public record HydraClaimInput(string EventId);
public record HydraAttempt(string Id, string EventId, string Status, int[] HeroIds, ArenaHero[] Heroes,
    int BossId, int BossLevel, int Seed, int BattleSeconds, int DamageCap, int CreditedDamage,
    long StartingHealth, int Souls, int ReachedLevel);
public record HydraMember(string GuestId, string DisplayName, long Damage, int Attempts, int Souls,
    int TeamLevel, bool IsSelf, string? Role);
public record HydraPrize(string EventId, int ChestLevel, int Coins, long ClaimedAtUnixSeconds);
public record HydraState(string? EventId, string GuildId, string Status, int BossId, int BossLevel,
    int RequiredTeamLevel, int MaxAttempts, int AttemptsLeft, int MinHeroes, int MaxHeroes, int BattleSeconds,
    long MaxHealth, long Health, long TotalDamage, long ClosesAtUnixSeconds, int[] UsedHeroIds, int[] RosterHeroIds,
    HydraAttempt? Active, HydraAttempt? Last, HydraMember[] Members, bool Leader, bool Eligible,
    bool CanClaim, bool ChestClaimed, int Souls, int ChestLevel, int PrizeCoins,
    string[] ArenaChestMatchIds, string[] UnclaimedEventIds, HydraPrize[] Prizes, ArenaHero[] Roster,
    HydraStanding[] Rankings, long NextRoundAtUnixSeconds, long ServerTime, int[] ChestStages);

public static class HydraApi
{
    public static void MapHydra(this RouteGroupBuilder api)
    {
        var group = api.MapGroup("/hydra");
        group.MapGet("", (string? eventId, ClaimsPrincipal user, HydraStore store) => store.State(Id(user), eventId));
        group.MapPut("/roster", (HydraRosterInput input, ClaimsPrincipal user, HydraStore store) => store.Publish(Id(user), input));
        group.MapPost("/start", (HydraStartInput input, ClaimsPrincipal user, HydraStore store) => store.Start(Id(user), input.PreviousEventId));
        group.MapPost("/arena-chests/open", (HydraArenaChestInput input, ClaimsPrincipal user, HydraStore store) => store.OpenArenaChest(Id(user), input));
        group.MapPost("/attempts", (HydraBeginInput input, ClaimsPrincipal user, HydraStore store) => store.Begin(Id(user), input));
        group.MapPost("/attempts/result", (HydraFinishInput input, ClaimsPrincipal user, HydraStore store) => store.Finish(Id(user), input));
        group.MapPost("/claim", (HydraClaimInput input, ClaimsPrincipal user, HydraStore store) => store.Claim(Id(user), input.EventId));
    }

    static string Id(ClaimsPrincipal user) => user.FindFirstValue(ClaimTypes.NameIdentifier)!;
}
