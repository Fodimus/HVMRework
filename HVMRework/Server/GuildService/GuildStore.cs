using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using Microsoft.AspNetCore.WebUtilities;
using BattleArena.Online;

namespace BattleArena.Guilds;

public record GuestInput(string? DisplayName);
public record GuildInput(string? Name, string? Description, int BadgeBackground=17, int BadgeEmblem=1,
    string Region="any", int EntryType=0, int MinFame=0);
public record ProfileView(string Id, string DisplayName, string? GuildId,int Fame=0,
    [property: System.Text.Json.Serialization.JsonIgnore(Condition=System.Text.Json.Serialization.JsonIgnoreCondition.WhenWritingNull)] string? GuildName=null);
public record GuestRegistration(string Token, ProfileView Profile);
public record GuildView(string Id, string Name, string Description, string LeaderId, int MemberCount,
    int BadgeBackground=17, int BadgeEmblem=1, string Region="any", int EntryType=0, int MinFame=0, bool Applied=false);
public record MemberView(string Id, string DisplayName, bool IsLeader, int Fame=0, int TeamLevel=0);
public record GuildDetail(string Id, string Name, string Description, string LeaderId, int MemberCount, MemberView[] Members,
    int BadgeBackground=17, int BadgeEmblem=1, string Region="any", int EntryType=0, int MinFame=0, bool Applied=false);
public record ApiError(string Code, string Message);
public sealed class GuildError(int status, string code, string message) : Exception(message)
{
    public int Status { get; } = status;
    public string Code { get; } = code;
}

public sealed partial class GuildStore : IDisposable
{
    private sealed record Guest(string Id, string DisplayName, string TokenHash, int DungeonFloor = 0, int DungeonTeamLevel = 0);
    private sealed record Guild(string Id, string Name, string Description, string[] Members,
        GuildChatEntry[]? Chat = null, int BadgeBackground=17, int BadgeEmblem=1,
        string Region="any", int EntryType=0, int MinFame=0, GuildChatEntry[]? Applications=null);
    private sealed record Database(int Version, Guest[] Guests, Guild[] Guilds, RecruitmentReceipt[]? Recruitment = null,
        MercenaryPosting[]? Mercenaries = null, CampaignHireRecord[]? CampaignHires = null);

    private readonly string path;
    private readonly FileStream lease;
    private readonly object gate = new();
    private Database state;

    private readonly Func<long> now;
    readonly Func<Dictionary<string,(int Fame,int TeamLevel)>> standings;
    public GuildStore(string fileName, Func<long>? clock = null, CampaignHireTariff? tariff = null,
        Func<Dictionary<string,(int Fame,int TeamLevel)>>? standings = null)
    {
        now = clock ?? (() => DateTimeOffset.UtcNow.ToUnixTimeSeconds());
        this.standings = standings ?? (() => new());
        hireTariff = (tariff ?? new CampaignHireTariff()).Checked();
        path = Path.GetFullPath(fileName);
        Directory.CreateDirectory(Path.GetDirectoryName(path)!);
        // A second process cannot open the same snapshot for writing on another port.
        lease = new FileStream(path + ".lock", FileMode.OpenOrCreate, FileAccess.ReadWrite, FileShare.None);
        try
        {
            state = File.Exists(path)
                ? JsonSerializer.Deserialize<Database>(File.ReadAllBytes(path)) ?? throw new InvalidDataException("Empty guild database.")
                : new Database(1, [], []);
            if (state.Version != 1 || state.Guests == null || state.Guilds == null)
                throw new InvalidDataException("Unsupported guild database.");
        }
        catch { lease.Dispose(); throw; }
    }

    public GuestRegistration Register(GuestInput input)
    {
        string name = TextField(input.DisplayName, 1, 32, "Имя гостя");
        string token = WebEncoders.Base64UrlEncode(RandomNumberGenerator.GetBytes(32));
        var guest = new Guest(Guid.NewGuid().ToString("N"), name, Digest(token));
        lock (gate)
        {
            Commit(state with { Guests = [.. state.Guests, guest] });
            return new GuestRegistration(token, new ProfileView(guest.Id, name, null));
        }
    }

    public string? ResolveToken(string token)
    {
        if (token.Length != 43) return null;
        string hash = Digest(token);
        lock (gate) return state.Guests.FirstOrDefault(g => g.TokenHash == hash)?.Id;
    }

    public ProfileView Profile(string id)
    {
        lock (gate)
        {
            var user = state.Guests.First(g => g.Id == id);
            var membership=Membership(id);
            return new ProfileView(id,user.DisplayName,membership?.Id,standings().GetValueOrDefault(id).Fame,membership?.Name);
        }
    }

    public GuildView[] Search(string? query,string? viewer=null)
    {
        string q = TextField(query, 0, 48, "Поисковый запрос");
        lock (gate)
        {
            return state.Guilds.Where(g => g.Name.Contains(q, StringComparison.OrdinalIgnoreCase))
                .OrderBy(g => g.Name, StringComparer.OrdinalIgnoreCase).ThenBy(g => g.Id, StringComparer.Ordinal)
                .Select(g => Summary(g,viewer)).ToArray();
        }
    }

    public GuildDetail Details(string id,string? viewer=null)
    {
        lock (gate) return View(Find(id),viewer);
    }

    internal GuildDetail[] EventParticipants()
    {
        lock (gate) return state.Guilds.Select(g => View(g)).ToArray();
    }

    internal T WithGuild<T>(string guest, Func<GuildDetail, T> action)
    {
        lock (gate)
        {
            var guild = Membership(guest) ?? throw new GuildError(409, "guild_required", "Сначала вступите в гильдию.");
            return action(View(guild));
        }
    }

    public GuildDetail Create(string guestId, GuildInput input)
    {
        string name = TextField(input.Name, 1, 48, "Название гильдии");
        string description = TextField(input.Description, 0, 240, "Описание");
        ValidateAppearanceAndAdmission(input);
        lock (gate)
        {
            var current = Membership(guestId);
            if (current != null)
            {
                if (current.Members[0] == guestId && current.Name == name && current.Description == description &&
                    current.BadgeBackground==input.BadgeBackground && current.BadgeEmblem==input.BadgeEmblem &&
                    current.Region==input.Region && current.EntryType==input.EntryType && current.MinFame==input.MinFame)
                    return View(current);
                throw AlreadyJoined();
            }
            if (state.Guilds.Any(g => string.Equals(g.Name, name, StringComparison.OrdinalIgnoreCase)))
                throw new GuildError(409, "name_taken", "Гильдия с таким названием уже существует.");
            var guild = new Guild(Guid.NewGuid().ToString("N"), name, description, [guestId],
                BadgeBackground:input.BadgeBackground,BadgeEmblem:input.BadgeEmblem,Region:input.Region,EntryType:input.EntryType,MinFame:input.MinFame);
            Commit(state with { Guilds = [.. state.Guilds.Select(g => RemoveApplicant(g,guestId)), guild] });
            return View(guild);
        }
    }

    public GuildDetail Join(string guestId, string guildId)
    {
        lock (gate)
        {
            var guild = Find(guildId);
            var current = Membership(guestId);
            if (current?.Id == guildId) return View(guild);
            if (current != null) throw AlreadyJoined();
            CheckAdmission(guild,guestId);
            if (guild.EntryType==GuildEntryRules.Closed)
                throw new GuildError(409,"guild_closed","Альянс закрыт для вступления.");
            if (guild.EntryType==GuildEntryRules.ByRequest) return Apply(guild,guestId);
            return Admit(guild,guestId);
        }
    }

    public ProfileView Leave(string guestId, string guildId)
    {
        lock (gate)
        {
            var guild = Membership(guestId);
            if (guild == null) return Profile(guestId);
            if (guild.Id != guildId) throw new GuildError(409, "different_guild", "Вы состоите в другой гильдии.");
            var guilds=guild.Members.Length==1 ? state.Guilds.Where(g=>g.Id!=guildId).ToArray()
                : state.Guilds.Select(g=>g.Id==guildId ? guild with { Members=guild.Members.Where(id=>id!=guestId).ToArray() } : g).ToArray();
            long closedAt=now();
            Commit(state with { Guilds=guilds, Mercenaries=state.Mercenaries?.Select(p=>
                p.GuildId==guildId && p.OwnerId==guestId && p.EndedAt==null ? ClosePosting(p,closedAt) : p).ToArray() });
            return Profile(guestId);
        }
    }

    private static GuildError AlreadyJoined() => new(409, "already_joined", "Сначала выйдите из текущей гильдии.");
    private Guild? Membership(string guestId) => state.Guilds.FirstOrDefault(g => g.Members.Contains(guestId));
    private Guild Find(string id) => state.Guilds.FirstOrDefault(g => g.Id == id)
        ?? throw new GuildError(404, "guild_not_found", "Гильдия не найдена.");

    private GuildDetail View(Guild guild,string? viewer=null)
    {
        var scores=standings();
        var members = guild.Members.Select((id, index) =>
        {
            var guest=state.Guests.First(g => g.Id==id);
            var score=scores.GetValueOrDefault(id);
            return new MemberView(id,guest.DisplayName,index==0,score.Fame,Math.Max(score.TeamLevel,guest.DungeonTeamLevel));
        }).ToArray();
        return new GuildDetail(guild.Id,guild.Name,guild.Description,guild.Members[0],members.Length,members,
            guild.BadgeBackground,guild.BadgeEmblem,guild.Region,guild.EntryType,guild.MinFame,Applied(guild,viewer));
    }

    private void Replace(Guild guild) =>
        Commit(state with { Guilds = state.Guilds.Select(g => g.Id == guild.Id ? guild : g).ToArray() });

    private void Commit(Database next)
    {
        AtomicJsonSnapshot.Write(path, next);
        state = next;
    }

    private static string Digest(string token) => Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(token)));

    private static string TextField(string? raw, int min, int max, string label)
    {
        string value = (raw ?? "").Trim().Normalize(NormalizationForm.FormC);
        if (value.Length < min || value.Length > max || value.Any(char.IsControl))
            throw new GuildError(400, "invalid_input", $"{label}: допустимая длина от {min} до {max} символов в одну строку.");
        return value;
    }

    public void Dispose() => lease.Dispose();
}
