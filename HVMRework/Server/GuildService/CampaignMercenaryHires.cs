using System.Security.Claims;

namespace BattleArena.Guilds;

public sealed class CampaignHireTariff
{
    public decimal PriceBase { get; set; } = 100;
    public decimal PriceMultiplier { get; set; } = 0.10m;
    public decimal OwnerShare { get; set; } = .50m;
    public int HireLevelDifference { get; set; } = 5;
    public int DayResetHourUtc { get; set; }
    internal CampaignHireTariff Checked()
    {
        if(PriceBase is <0 or >int.MaxValue || PriceMultiplier is <0 or >1000 || OwnerShare is <0 or >1 ||
            HireLevelDifference is <0 or >351 || DayResetHourUtc is <0 or >23)
            throw new InvalidDataException("Invalid CampaignMercenary tariff.");
        return this;
    }
    internal int Price(int originalPower)
    {
        decimal price=decimal.Floor(PriceBase+PriceMultiplier*originalPower+.5m);
        if(price>int.MaxValue) throw new GuildError(409,"hire_price_range","Стоимость превышает допустимый размер платежа.");
        return (int)price;
    }
    internal long NextReset(long timestamp)
    {
        var utc=DateTimeOffset.FromUnixTimeSeconds(timestamp);
        long reset=new DateTimeOffset(utc.Year,utc.Month,utc.Day,DayResetHourUtc,0,0,TimeSpan.Zero).ToUnixTimeSeconds();
        return timestamp>=reset ? reset+86400 : reset;
    }
}

public record CampaignHireInput(string RequestId,int TeamLevel,int ExpectedPrice);
public record CampaignHireOffer(string GuildId,string PostingId,string OwnerId,string OwnerName,
    int Power,int OriginalPower,int Price,int OwnerGold,bool Available,string UnavailableReason,ArenaHero Hero);
public record CampaignHireOffers(long ServerTime,long NextResetAt,CampaignHireOffer[] Offers);
public record CampaignHireReceipt(string RequestId,string GuildId,string RenterId,string PostingId,string OwnerId,string OwnerName,
    int Price,int OwnerGold,int Power,long HiredAt,ArenaHero Hero);
public record CampaignHireReward(string RequestId,string RenterName,int UnitId,int Gold,long CreatedAt,long ExpiresAt,long ClaimedAt);
public record CampaignHireRecord(CampaignHireReceipt Receipt,CampaignHireReward Reward,long OwnerNextHireAt);

internal static class CampaignMercenaryApi
{
    internal static void MapCampaignMercenaries(this RouteGroupBuilder api)
    {
        api.MapGet("/guilds/{id}/mercenaries/campaign",(string id,int teamLevel,ClaimsPrincipal user,GuildStore store)=>
            store.CampaignOffers(user.FindFirstValue(ClaimTypes.NameIdentifier)!,id,teamLevel));
        api.MapPost("/guilds/{id}/mercenaries/{post}/campaign",(string id,string post,CampaignHireInput input,ClaimsPrincipal user,GuildStore store)=>
            store.HireForCampaign(user.FindFirstValue(ClaimTypes.NameIdentifier)!,id,post,input));
        api.MapGet("/me/mercenary-rewards",(ClaimsPrincipal user,GuildStore store)=>
            new { rewards=store.CampaignHireRewards(user.FindFirstValue(ClaimTypes.NameIdentifier)!) });
        api.MapPost("/me/mercenary-rewards/{requestId}/claim",(string requestId,ClaimsPrincipal user,GuildStore store)=>
            store.ClaimCampaignHireReward(user.FindFirstValue(ClaimTypes.NameIdentifier)!,requestId));
    }
}

public sealed partial class GuildStore
{
    readonly CampaignHireTariff hireTariff;
    const long CampaignMailLifetime=3*86400;
    static void ValidateHireLevel(int level)
    {
        if(level is <1 or >351) throw new GuildError(400,"hire_bad_level","Уровень команды вне допустимого диапазона.");
    }
    void RequireHireMember(string guest,string guild)
    {
        if(Membership(guest)?.Id!=guild)
            throw new GuildError(403,"hire_members_only","Нанимать можно только в своём альянсе.");
    }
    bool ActiveCampaignPost(MercenaryPosting post,string guild,long time) =>
        post.GuildId==guild && post.EndedAt==null && time<post.SentAt+CampPeriod && Membership(post.OwnerId)?.Id==guild;

    GuildError? HireRestriction(string guest,MercenaryPosting post,int teamLevel,int adjustedLevel,long time)
    {
        if(post.OwnerId==guest) return new GuildError(409,"hire_own_posting","Своего героя нанять нельзя.");
        if(teamLevel<10 || adjustedLevel>teamLevel+hireTariff.HireLevelDifference)
            return new GuildError(409,"hire_team_level","Уровень команды недостаточен для найма.");
        if((state.CampaignHires??[]).Any(h=>h.Receipt.RenterId==guest && h.Receipt.OwnerId==post.OwnerId && h.OwnerNextHireAt>time))
            return new GuildError(409,"hire_owner_daily","Сегодня вы уже нанимали героя этого игрока.");
        return null;
    }

    CampaignHireOffer MakeCampaignOffer(string guest,MercenaryPosting post,int teamLevel,long time,out GuildError? reason)
    {
        var hero=CampaignHireFighter.ForTeam(post.Hero,teamLevel);
        int original=CampaignHireFighter.Power(post.Hero);
        int power=ReferenceEquals(hero,post.Hero)?original:CampaignHireFighter.Power(hero);
        int price=hireTariff.Price(original);
        reason=HireRestriction(guest,post,teamLevel,hero.Level,time);
        return new(post.GuildId,post.Id,post.OwnerId,post.OwnerName,power,original,price,(int)decimal.Floor(price*hireTariff.OwnerShare),
            reason==null,reason?.Message??"",hero);
    }
    public CampaignHireOffers CampaignOffers(string guest,string guild,int teamLevel)
    {
        ValidateHireLevel(teamLevel);
        lock(gate)
        {
            RequireHireMember(guest,guild);
            long timestamp=now();
            var offers=(state.Mercenaries??[]).Where(p=>p.OwnerId!=guest && ActiveCampaignPost(p,guild,timestamp))
                .OrderBy(p=>p.OwnerName).ThenBy(p=>p.Slot).Select(p=>MakeCampaignOffer(guest,p,teamLevel,timestamp,out _)).ToArray();
            return new(timestamp,hireTariff.NextReset(timestamp),offers);
        }
    }
    public CampaignHireReceipt HireForCampaign(string guest,string guild,string postId,CampaignHireInput input)
    {
        if(!Guid.TryParse(input.RequestId,out var key) || key==Guid.Empty)
            throw new GuildError(400,"hire_bad_request","Неверный номер найма.");
        string id=key.ToString("N");
        lock(gate)
        {
            var all=state.CampaignHires??[];
            var old=all.FirstOrDefault(h=>h.Receipt.RequestId==id)?.Receipt;
            if(old!=null)
            {
                if(old.RenterId!=guest || old.GuildId!=guild || old.PostingId!=postId || old.Price!=input.ExpectedPrice)
                    throw new GuildError(409,"hire_request_conflict","Номер найма уже использован другим заказом.");
                return old;
            }
            ValidateHireLevel(input.TeamLevel);
            RequireHireMember(guest,guild);
            long timestamp=now();
            var post=(state.Mercenaries??[]).FirstOrDefault(p=>p.Id==postId && ActiveCampaignPost(p,guild,timestamp))
                ?? throw new GuildError(409,"hire_post_unavailable","Герой больше не служит в этом лагере.");
            var offer=MakeCampaignOffer(guest,post,input.TeamLevel,timestamp,out var reason);
            if(reason!=null) throw reason;
            if(input.ExpectedPrice!=offer.Price) throw new GuildError(409,"hire_price_changed","Цена изменилась. Откройте список заново.");
            var receipt=new CampaignHireReceipt(id,guild,guest,post.Id,post.OwnerId,post.OwnerName,offer.Price,offer.OwnerGold,
                offer.Power,timestamp,offer.Hero);
            var renterName=state.Guests.First(g=>g.Id==guest).DisplayName;
            var reward=new CampaignHireReward(id,renterName,offer.Hero.UnitId,offer.OwnerGold,timestamp,timestamp+CampaignMailLifetime,0);
            Commit(state with { CampaignHires=[..all,new CampaignHireRecord(receipt,reward,hireTariff.NextReset(timestamp))] });
            return receipt;
        }
    }

    public CampaignHireReward[] CampaignHireRewards(string owner)
    {
        lock(gate)
        {
            long timestamp=now();
            // Keep collected receipts for a local wallet recovering after a lost HTTP reply.
            return (state.CampaignHires??[]).Where(h=>h.Receipt.OwnerId==owner && (h.Reward.ClaimedAt>0 || h.Reward.ExpiresAt>timestamp))
                .Select(h=>h.Reward).OrderByDescending(r=>r.CreatedAt).ToArray();
        }
    }
    public CampaignHireReward ClaimCampaignHireReward(string owner,string requestId)
    {
        lock(gate)
        {
            string id=Guid.TryParse(requestId,out var key)?key.ToString("N"):"";
            var all=state.CampaignHires??[];
            var row=all.FirstOrDefault(h=>h.Receipt.RequestId==id && h.Receipt.OwnerId==owner)
                ?? throw new GuildError(404,"hire_mail_missing","Письмо не найдено.");
            if(row.Reward.ClaimedAt>0) return row.Reward;
            long timestamp=now();
            if(timestamp>=row.Reward.ExpiresAt) throw new GuildError(410,"hire_mail_expired","Срок хранения письма истёк.");
            var claimed=row.Reward with {ClaimedAt=timestamp};
            Commit(state with { CampaignHires=all.Select(h=>h==row?h with {Reward=claimed}:h).ToArray() });
            return claimed;
        }
    }
}
