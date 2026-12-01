using System.Security.Claims;
using BattleArena.Online;

namespace BattleArena.Guilds;

public record RecruitmentInput(string RequestId, string[] Tags);
public record RecruitmentReceipt(string RequestId, string PublisherId, string GuildId, string[] Tags, long SentAt);
public record RecruitmentEntry(GuildView Guild, string[] Tags, long SentAt);
public record RecruitmentFeed(long ServerTime, long AvailableAt, RecruitmentEntry[] Entries);

internal static class GuildRecruitmentApi
{
    internal static void MapGuildRecruitment(this RouteGroupBuilder api)
    {
        api.MapGet("/recruitment", (ClaimsPrincipal guest, GuildStore store) =>
            store.Recruitment(guest.FindFirstValue(ClaimTypes.NameIdentifier)!));
        api.MapPost("/guilds/{id}/recruitment", (string id, RecruitmentInput input, ClaimsPrincipal guest, GuildStore store) =>
            store.Publish(guest.FindFirstValue(ClaimTypes.NameIdentifier)!, id, input));
    }
}

public sealed partial class GuildStore
{
    public RecruitmentFeed Recruitment(string guest)
    {
        lock (gate)
        {
            var publications = state.Recruitment ?? [];
            var entries = from receipt in publications.Reverse()
                          join guild in state.Guilds on receipt.GuildId equals guild.Id
                          select new RecruitmentEntry(Summary(guild,guest),
                              receipt.Tags, receipt.SentAt);
            return new RecruitmentFeed(now(), NextPublication(publications, guest), entries.ToArray());
        }
    }

    static long NextPublication(RecruitmentReceipt[] publications, string guest) =>
        publications.LastOrDefault(r => r.PublisherId == guest) is { } prior ? prior.SentAt + GuildRecruitmentRules.Period : 0;

    public RecruitmentReceipt Publish(string guest, string guildId, RecruitmentInput input)
    {
        if (!Guid.TryParse(input.RequestId, out var request))
            throw new GuildError(400, "recruitment_invalid_id", "Неверный номер объявления.");
        string key = request.ToString("N");
        var tags = GuildRecruitmentRules.Normalize(input.Tags);
        if (tags == null) throw new GuildError(400, "recruitment_invalid_tags", "Выберите три разных активности.");
        lock (gate)
        {
            var publications = state.Recruitment ?? [];
            var prior = publications.FirstOrDefault(r => r.RequestId == key && r.PublisherId == guest);
            if (prior != null)
            {
                if (prior.GuildId != guildId || !prior.Tags.ToHashSet(StringComparer.Ordinal).SetEquals(tags))
                    throw new GuildError(409, "recruitment_conflict", "Номер уже принадлежит другому объявлению.");
                return prior;
            }
            var guild = Find(guildId);
            if (guild.Members[0] != guest)
                throw new GuildError(403, "recruitment_leader_required", "Объявление может отправить только глава альянса.");
            long timestamp = now();
            if (timestamp < NextPublication(publications, guest))
                throw new GuildError(409, "recruitment_cooldown", "Интервал между объявлениями ещё не истёк.");
            var receipt = new RecruitmentReceipt(key, guest, guildId, tags, timestamp);
            Commit(state with { Recruitment = [.. publications, receipt] });
            return receipt;
        }
    }
}
