using BattleArena.Online;

namespace BattleArena.Guilds;

public record GuildAdmissionDecision(bool Accept);

public sealed partial class GuildStore
{
    private static void ValidateAppearanceAndAdmission(GuildInput input)
    {
        if(input.BadgeBackground is <0 or >37 || input.BadgeEmblem is <0 or >36 || input.BadgeBackground+input.BadgeEmblem==0)
            throw new GuildError(400,"invalid_badge","Неизвестный герб.");
        if(!GuildEntryRules.Regions.Contains(input.Region) || input.EntryType is <0 or >2 ||
           input.MinFame is <0 or >GuildEntryRules.MaxMinFame || input.MinFame%100!=0)
            throw new GuildError(400,"invalid_admission","Проверьте условия вступления.");
    }

    public GuildDetail EditGuild(string commander,string id,GuildInput input)
    {
        var description=TextField(input.Description,0,150,"Описание");
        ValidateAppearanceAndAdmission(input);
        lock (gate)
        {
            var guild=Find(id);
            if(guild.Members[0]!=commander)
                throw new GuildError(403,"commander_required","Изменять альянс может его глава.");
            if(guild.Name!=input.Name)
                throw new GuildError(400,"rename_unavailable","Изменение названия пока недоступно.");
            var updated=guild with {Description=description,BadgeBackground=input.BadgeBackground,BadgeEmblem=input.BadgeEmblem,
                Region=input.Region,EntryType=input.EntryType,MinFame=input.MinFame};
            Replace(updated);
            return View(updated,commander);
        }
    }

    private static bool Applied(Guild guild,string? guest) =>
        guild.Applications?.Any(a => a.ApplicantId == guest) == true;

    private static GuildView Summary(Guild guild,string? guest) =>
        new(guild.Id,guild.Name,guild.Description,guild.Members[0],guild.Members.Length,guild.BadgeBackground,
            guild.BadgeEmblem,guild.Region,guild.EntryType,guild.MinFame,Applied(guild,guest));

    private static Guild RemoveApplicant(Guild guild,string id) => Applied(guild,id)
        ? guild with { Applications=guild.Applications!.Where(a => a.ApplicantId != id).ToArray() } : guild;

    private void CheckAdmission(Guild guild,string guest)
    {
        if (guild.Members.Length >= GuildEntryRules.Capacity)
            throw new GuildError(409,"guild_full","В альянсе нет свободных мест.");
        if (guild.MinFame > 0 && standings().GetValueOrDefault(guest).Fame < guild.MinFame)
            throw new GuildError(409,"guild_rating","Недостаточный рейтинг Арены для вступления.");
    }

    private GuildDetail Apply(Guild guild,string guest)
    {
        if (!Applied(guild,guest))
        {
            var name=state.Guests.First(g => g.Id==guest).DisplayName;
            var entry=new GuildChatEntry(Guid.NewGuid().ToString("N"),guest,name,"Хочет вступить в альянс",now(),guest);
            guild=guild with { Applications=[..guild.Applications ?? [],entry] };
            Replace(guild);
        }
        return View(guild,guest);
    }

    private GuildDetail Admit(Guild guild,string guest)
    {
        var joined=RemoveApplicant(guild,guest) with { Members=[..guild.Members,guest] };
        var updated=state.Guilds.Select(other => other.Id==guild.Id ? joined : RemoveApplicant(other,guest)).ToArray();
        Commit(state with { Guilds=updated });
        return View(joined,guest);
    }

    public GuildDetail ReviewApplication(string commander,string guildId,string requestId,GuildAdmissionDecision decision)
    {
        lock (gate)
        {
            var guild=Find(guildId);
            if (guild.Members[0]!=commander)
                throw new GuildError(403,"commander_required","Заявки обрабатывает глава альянса.");
            var entry=guild.Applications?.FirstOrDefault(a => a.Id==requestId);
            if (entry?.ApplicantId is not string guest) return View(guild);
            if (decision.Accept)
            {
                CheckAdmission(guild,guest);
                if (Membership(guest)==null) return Admit(guild,guest);
            }
            guild=RemoveApplicant(guild,guest);
            Replace(guild);
            return View(guild,commander);
        }
    }
}
