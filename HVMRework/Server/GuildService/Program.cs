using System.Net;
using System.Security.Claims;
using Microsoft.AspNetCore.Http.Features;
using BattleArena.Guilds;
using Microsoft.AspNetCore.Authentication;

// Combat and the catalogs read their published tables from the files copied next to the service.
BattleArena.Tables.GameData.Source = new BattleArena.Server.FileGameDataSource(AppContext.BaseDirectory);
var builder = WebApplication.CreateBuilder(args);
int port = builder.Configuration.GetValue("GUILD_SERVICE_PORT", 5184);
if (port is < 1 or > 65535) throw new InvalidOperationException("Invalid GUILD_SERVICE_PORT.");
builder.WebHost.ConfigureKestrel(options =>
{
    options.Listen(IPAddress.Loopback, port);
    options.Limits.MaxRequestBodySize = 16 * 1024;
});
string path = builder.Configuration["GUILD_SERVICE_DATA"] ?? Path.Combine(
    Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "HVMRework", "GuildService", "state.json");
builder.Services.AddSingleton(services => new GuildStore(path, ServiceClock(builder.Configuration["GUILD_TEST_CLOCK_FILE"]),
    builder.Configuration.GetSection("CampaignMercenary").Get<CampaignHireTariff>(), services.GetRequiredService<ArenaStore>().GuildStandings));
builder.Services.AddSingleton(_ => new ArenaStore(path + ".arena.json", ServiceClock(builder.Configuration["ARENA_TEST_CLOCK_FILE"])));
builder.Services.AddSingleton(_ => new TournamentStore(path + ".tournament.json"));
builder.Services.AddSingleton(services =>
{
    return new HydraStore(path + ".hydra.json", services.GetRequiredService<GuildStore>(),
        services.GetRequiredService<ArenaStore>(), ServiceClock(builder.Configuration["HYDRA_TEST_CLOCK_FILE"]));
});
builder.Services.AddAuthentication(GuestAuthentication.SchemeName)
    .AddScheme<AuthenticationSchemeOptions, GuestAuthentication>(GuestAuthentication.SchemeName, _ => { });
builder.Services.AddAuthorization();
builder.Services.Configure<RouteHandlerOptions>(options => options.ThrowOnBadRequest = true);

var app = builder.Build();
_ = app.Services.GetRequiredService<GuildStore>();
_ = app.Services.GetRequiredService<ArenaStore>();
_ = app.Services.GetRequiredService<TournamentStore>();
app.Use(async (context, next) =>
{
    // An established collection can contain well over a hundred heroes and their learned skills.
    if (HttpMethods.IsPut(context.Request.Method) && context.Request.Path == "/api/hydra/roster" &&
        context.Features.Get<IHttpMaxRequestBodySizeFeature>() is { IsReadOnly: false } body)
        body.MaxRequestBodySize = 256 * 1024;
    context.Response.Headers.CacheControl = "no-store";
    try { await next(); }
    catch (GuildError error)
    {
        context.Response.StatusCode = error.Status;
        await context.Response.WriteAsJsonAsync(new ApiError(error.Code, error.Message));
    }
    catch (BadHttpRequestException error)
    {
        context.Response.StatusCode = error.StatusCode;
        await context.Response.WriteAsJsonAsync(new ApiError("invalid_request", "Проверьте формат и размер запроса."));
    }
    catch (Exception error) when (error is IOException or UnauthorizedAccessException && !context.Response.HasStarted)
    {
        app.Logger.LogError(error, "Could not access local game state.");
        context.Response.StatusCode = StatusCodes.Status503ServiceUnavailable;
        await context.Response.WriteAsJsonAsync(new ApiError("storage_unavailable", "Не удалось сохранить изменения. Повторите запрос позже."));
    }
});
app.UseStatusCodePages(async state =>
{
    var response = state.HttpContext.Response;
    await response.WriteAsJsonAsync(new ApiError("request_failed", $"Запрос не выполнен (HTTP {response.StatusCode})."));
});
app.UseAuthentication();
app.UseAuthorization();

app.MapPost("/api/guests", (GuestInput input, GuildStore store) =>
    Results.Json(store.Register(input), statusCode: StatusCodes.Status201Created));

var api = app.MapGroup("/api").RequireAuthorization();
api.MapGet("/me", (ClaimsPrincipal guest, GuildStore store) => store.Profile(Id(guest)));
api.MapGet("/guilds", (string? q, ClaimsPrincipal guest, GuildStore store) => new { guilds = store.Search(q,Id(guest)) });
api.MapGet("/guilds/{id}", (string id, ClaimsPrincipal guest, GuildStore store) => store.Details(id,Id(guest)));
api.MapPut("/guilds/{id}", (string id, GuildInput input, ClaimsPrincipal guest, GuildStore store) => store.EditGuild(Id(guest),id,input));
api.MapPost("/guilds/{id}/applications/{requestId}", (string id, string requestId, GuildAdmissionDecision input,
    ClaimsPrincipal guest, GuildStore store) => store.ReviewApplication(Id(guest),id,requestId,input));
api.MapPost("/guilds", (GuildInput input, ClaimsPrincipal guest, GuildStore store) =>
{
    var guild = store.Create(Id(guest), input);
    return TypedResults.Created($"/api/guilds/{guild.Id}", guild);
});
api.MapPost("/guilds/{id}/join", (string id, ClaimsPrincipal guest, GuildStore store) => store.Join(Id(guest), id));
api.MapPost("/guilds/{id}/leave", (string id, ClaimsPrincipal guest, GuildStore store) => store.Leave(Id(guest), id));
api.MapGet("/guilds/{id}/chat", (string id, ClaimsPrincipal guest, GuildStore store) =>
    new { messages=store.ChatHistory(Id(guest),id) });
api.MapPost("/guilds/{id}/chat", (string id, GuildMessageInput input, ClaimsPrincipal guest, GuildStore store) =>
    store.PostMessage(Id(guest),id,input));
api.MapPut("/dungeon/record", (DungeonRecordInput input, ClaimsPrincipal guest, GuildStore store) =>
    store.RecordDungeon(Id(guest), input));
api.MapGet("/dungeon/leaders", (ClaimsPrincipal guest, GuildStore store) => store.DungeonLeaders(Id(guest)));
api.MapArena();
api.MapGuildRecruitment();
api.MapGuildMercenaries();
api.MapTournament();
api.MapHydra();
app.Run();

static string Id(ClaimsPrincipal guest) => guest.FindFirstValue(ClaimTypes.NameIdentifier)!;
static Func<long> ServiceClock(string? testClockFile) => string.IsNullOrEmpty(testClockFile)
    ? () => DateTimeOffset.UtcNow.ToUnixTimeSeconds()
    : () => long.Parse(File.ReadAllText(testClockFile).Trim(), System.Globalization.CultureInfo.InvariantCulture);
