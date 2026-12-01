using System.Security.Claims;
using System.Text.Json;

namespace BattleArena.Guilds;

public record MercenaryInput(string RequestId, int Slot, ArenaHero Hero);
public record MercenaryPosting(string Id, string GuildId, string OwnerId, string OwnerName, int Slot,
    ArenaHero Hero, long SentAt, long? EndedAt = null, int EarnedHours = 0);
public record MercenaryCamp(long ServerTime, int Positions, int RecallAfter, int ServicePeriod,
    MercenaryPosting[] Posts, MercenaryPosting[] OwnHistory, CampaignHireOffer[] Offers);

internal static class GuildMercenaryApi
{
    internal static void MapGuildMercenaries(this RouteGroupBuilder api)
    {
        api.MapCampaignMercenaries();
        api.MapGet("/guilds/{id}/mercenaries",(string id,int? teamLevel,ClaimsPrincipal guest,GuildStore store)=>
            store.Camp(guest.FindFirstValue(ClaimTypes.NameIdentifier)!,id,teamLevel));
        api.MapPost("/guilds/{id}/mercenaries",(string id,MercenaryInput input,ClaimsPrincipal guest,GuildStore store)=>
            store.SendMercenary(guest.FindFirstValue(ClaimTypes.NameIdentifier)!,id,input));
        api.MapPost("/guilds/{id}/mercenaries/{post}/recall",(string id,string post,ClaimsPrincipal guest,GuildStore store)=>
            store.RecallMercenary(guest.FindFirstValue(ClaimTypes.NameIdentifier)!,id,post));
    }
}

public sealed partial class GuildStore
{
    const int CampPositions=2, RecallDelay=30*60, CampPeriod=24*60*60;
    static readonly Lazy<HashSet<int>> CampHeroes=new(()=>
    {
        using var file=File.OpenRead(Path.Combine(AppContext.BaseDirectory,"HeroCollection.json"));
        using var catalog=JsonDocument.Parse(file);
        return catalog.RootElement.GetProperty("Heroes").EnumerateArray()
            .Select(h=>h.GetProperty("UnitId").GetInt32()).ToHashSet();
    });

    void RequireCampMember(string guest,string guild)
    {
        if(Membership(guest)?.Id!=guild)
            throw new GuildError(403,"camp_members_only","Лагерь доступен участникам этого альянса.");
    }

    public MercenaryCamp Camp(string guest,string guild,int? teamLevel=null)
    {
        lock(gate)
        {
            RequireCampMember(guest,guild);
            long timestamp=now();
            var all=state.Mercenaries??[];
            var posts=all.Where(p=>p.GuildId==guild && p.EndedAt==null &&
                (p.OwnerId==guest || timestamp<p.SentAt+CampPeriod)).OrderBy(p=>p.OwnerName).ThenBy(p=>p.Slot).ToArray();
            var history=all.Where(p=>p.OwnerId==guest && p.EndedAt!=null && p.EarnedHours>0).Reverse().ToArray();
            if(teamLevel.HasValue) ValidateHireLevel(teamLevel.Value);
            CampaignHireOffer[] offers=teamLevel.HasValue ? posts.Where(p=>timestamp<p.SentAt+CampPeriod)
                .Select(p=>MakeCampaignOffer(guest,p,teamLevel.Value,timestamp,out _))
                .OrderByDescending(o=>o.Hero.Level).ThenByDescending(o=>o.Power).ToArray() : [];
            return new(timestamp,CampPositions,RecallDelay,CampPeriod,posts,history,offers);
        }
    }

    public MercenaryPosting SendMercenary(string guest,string guild,MercenaryInput input)
    {
        if(!Guid.TryParse(input.RequestId,out var key) || input.Slot<1 || input.Slot>CampPositions || input.Hero==null)
            throw new GuildError(400,"camp_bad_post","Проверьте героя и место в лагере.");
        var hero=ArenaStore.ValidateHero(input.Hero);
        if(!CampHeroes.Value.Contains(hero.UnitId)) throw new GuildError(400,"camp_unknown_hero","Герой отсутствует в коллекции.");
        lock(gate)
        {
            RequireCampMember(guest,guild);
            var all=state.Mercenaries??[];
            string id=key.ToString("N");
            var old=all.FirstOrDefault(p=>p.Id==id);
            if(old!=null)
            {
                if(old.GuildId!=guild || old.OwnerId!=guest || old.Slot!=input.Slot ||
                    JsonSerializer.Serialize(old.Hero)!=JsonSerializer.Serialize(hero))
                    throw new GuildError(409,"camp_conflict","Номер отправки уже использован.");
                return old;
            }
            if(all.Any(p=>p.OwnerId==guest && p.EndedAt==null && (p.Slot==input.Slot || p.Hero.UnitId==hero.UnitId)))
                throw new GuildError(409,"camp_occupied","Герой уже отправлен или место занято.");
            var post=new MercenaryPosting(id,guild,guest,state.Guests.First(g=>g.Id==guest).DisplayName,input.Slot,hero,now());
            Commit(state with { Mercenaries=[..all,post] });
            return post;
        }
    }

    static MercenaryPosting ClosePosting(MercenaryPosting p,long timestamp) => p with { EndedAt=timestamp,
        EarnedHours=(int)Math.Clamp(timestamp-p.SentAt,0,CampPeriod)/3600 };

    public MercenaryPosting RecallMercenary(string guest,string guild,string id)
    {
        lock(gate)
        {
            RequireCampMember(guest,guild);
            var all=state.Mercenaries??[];
            var post=all.FirstOrDefault(p=>p.Id==id && p.GuildId==guild && p.OwnerId==guest)
                ?? throw new GuildError(404,"camp_post_missing","Ваше назначение не найдено.");
            if(post.EndedAt!=null) return post;
            long timestamp=now();
            if(timestamp<post.SentAt+RecallDelay) throw new GuildError(409,"camp_protected","Отзыв доступен через 30 минут после отправки.");
            var done=ClosePosting(post,timestamp);
            Commit(state with { Mercenaries=all.Select(p=>p.Id==id?done:p).ToArray() });
            return done;
        }
    }
}
