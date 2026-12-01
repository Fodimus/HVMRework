using System.Security.Cryptography;
using System.Text.Json;
using BattleArena.CityEvents;

namespace BattleArena.Guilds;

public partial class ArenaStore
{
    private sealed record PortBand(int opponent_id,int opponent_team_power_from,int opponent_team_power_to,bool is_clon,
        string chest_type_name,int hp_mod,int pd_mod);
    private sealed record PortFlight(int id,int spaceport_complexity,int map_size,int bonus_gold,string final_chest_type_name,PortBand[] opponents);
    private sealed record PortRow(int[] row);
    private sealed record PortRules(int spaceportLevel,int[] spaceportPracticeXp,PortFlight[] flights,PortRow[] hexRows);
    private static readonly Lazy<PortRules> PortCatalog=new(()=>JsonSerializer.Deserialize<PortRules>(
        File.ReadAllBytes(Path.Combine(AppContext.BaseDirectory,"CityEvents.json")))??throw new InvalidDataException("Нет таблиц космопорта."));
    private sealed record CombatRules(int TimeoutSeconds,float LeagueHpMultiplier);
    private static readonly Lazy<CombatRules> PortCombat=new(()=>JsonSerializer.Deserialize<CombatRules>(
        File.ReadAllBytes(Path.Combine(AppContext.BaseDirectory,"ArenaTraining.json")))??throw new InvalidDataException("Нет параметров боя."));

    public PortDefense PublishPortDefense(ProfileView profile,PortPublish input)
    {
        if(input.Squad==null)
            throw Invalid("port_roster","Некорректные параметры защиты космопорта.");
        var player=ValidatePlayer(profile,input.Squad);
        if(!SpaceportReplay.HasFighters(player))throw Invalid("port_roster","В составе есть неизвестный герой.");
        var defender=new PortDefense(player,input.TeamLevel,SpaceportReplay.Power(player));
        lock(gate)
        {
            var defenses=WithPortDefense(defender);
            Commit(state with {PortDefenses=defenses});
            return defender;
        }
    }
    PortDefense[] WithPortDefense(PortDefense defender)
    {
        if(defender.TeamLevel is <1 or >200 || defender.Power is <1 or >100000000)
            throw Invalid("port_roster","Некорректная мощность или уровень защиты.");
        return (state.PortDefenses??[]).Where(d=>d.Player.GuestId!=defender.Player.GuestId).Append(defender).ToArray();
    }

    PortDefense PortTeam(string guest) => (state.PortDefenses??[]).FirstOrDefault(d=>d.Player.GuestId==guest)
        ?? throw Conflict("port_defense_required","Опубликуйте состав защитников.");
    IEnumerable<PortDefense> PortOpponents(string guest)
    {
        var published=state.PortDefenses??[];
        var known=published.Select(d=>d.Player.GuestId).Append(guest).ToHashSet(StringComparer.Ordinal);
        foreach(var defense in published)
            if(defense.Player.GuestId!=guest) yield return defense;
        foreach(var entry in state.Entries)
        {
            if(known.Contains(entry.Player.GuestId) || !SpaceportReplay.HasFighters(entry.Player))continue;
            yield return new PortDefense(entry.Player,entry.TeamLevel,SpaceportReplay.Power(entry.Player));
        }
    }
    PortRun PortFlightFor(string guest) => (state.PortRuns??[]).FirstOrDefault(r=>r.GuestId==guest)
        ?? throw Conflict("port_not_launched","Выберите экспедицию.");
    static PortFlight Flight(int id) => PortCatalog.Value.flights.FirstOrDefault(f=>f.id==id)
        ?? throw Invalid("port_flight_unknown","Неизвестная экспедиция.");
    PortRun[] PortRunsWith(PortRun run) => (state.PortRuns??[]).Where(r=>r.GuestId!=run.GuestId).Append(run).ToArray();
    PortTicket? PendingPort(string guest)=>(state.PortTickets??[]).FirstOrDefault(t=>t.GuestId==guest && t.Receipt==null);
    public PortStatus PortState(string guest)
    {
        lock(gate) return new((state.PortRuns??[]).FirstOrDefault(r=>r.GuestId==guest),PendingPort(guest),
            (state.PortTickets??[]).Where(t=>t.GuestId==guest && t.Receipt!=null).Select(t=>t.Receipt!).ToArray());
    }
    public PortRun StartPort(string guest,int flight)
    {
        lock(gate)
        {
            var cfg=Flight(flight);
            var team=PortTeam(guest);
            if(team.TeamLevel<PortCatalog.Value.spaceportLevel) throw Conflict("port_locked","Космопорт ещё закрыт.");
            var active=(state.PortRuns??[]).FirstOrDefault(r=>r.GuestId==guest);
            if(active?.Flight==flight) return active;
            if(active==null?flight!=1:flight!=active.Flight+1 || active.Cleared.Length!=Flight(active.Flight).opponents.Length)
                throw Conflict("port_order","Завершите предыдущую экспедицию.");
            int league=MatchReceipts().LastOrDefault(r=>r.GuestId==guest)?.LeagueAfter??FindEntry(guest)?.Opening?.LeagueAfter??0;
            var run=new PortRun(guest,flight,RandomNumberGenerator.GetInt32(int.MaxValue),
                RandomNumberGenerator.GetInt32(PortCatalog.Value.hexRows[0].row.Length-cfg.map_size+1),team.Power,[],[],Math.Max(1,league));
            Commit(state with {PortRuns=PortRunsWith(run)});
            return run;
        }
    }
    static PortBand Accessible(PortRun run,int sector)
    {
        var f=Flight(run.Flight);
        if(sector<1 || sector>f.opponents.Length || run.Cleared.Contains(sector)) throw Conflict("port_sector","Сектор недоступен.");
        var cells=new SpaceportTerritories(f.map_size,f.opponents.Length,run.Seed,run.Cleared);
        if(!cells.Reachable[sector]) throw Conflict("port_unexplored","Сектор ещё не исследован.");
        return f.opponents.Single(s=>s.opponent_id==sector);
    }
    public PortSectorView PortOpponent(string guest,int sector)
    {
        lock(gate)
        {
            var run=PortFlightFor(guest);
            var band=Accessible(run,sector);
            long low=(long)run.Power*band.opponent_team_power_from, high=(long)run.Power*band.opponent_team_power_to;
            int minimum=checked((int)((low+99)/100)),maximum=checked((int)(high/100));
            // Clone bands with one percentage still need one integral squad rating.
            if(band.is_clon && low==high && minimum>maximum) minimum=maximum;
            PortSectorView Response(string status,PortDefense? defender=null)=>new(status,defender,minimum,maximum);
            var fixedSector=run.Sectors.FirstOrDefault(s=>s.Sector==sector);
            if(fixedSector!=null) return Response("found",fixedSector.Defender);
            var chosen=PortOpponents(guest).Where(d=>d.Power>=minimum && d.Power<=maximum)
                .OrderBy(d=>Math.Abs((long)d.Power*200-low-high)).ThenBy(d=>d.Player.GuestId,StringComparer.Ordinal).FirstOrDefault();
            if(chosen==null) return Response(band.is_clon?"clone_source_unavailable":"unavailable");
            if(band.is_clon)
            {
                var source=chosen.Player;
                var identity=$"port-clone/{guest}/{run.Flight}/{sector}/{run.Seed}";
                var clone=new PortClone(source.GuestId,source.DisplayName,band.hp_mod,band.pd_mod);
                chosen=chosen with {CloneSource=clone,Player=source with {GuestId=identity,DisplayName=$"Клон отряда «{source.DisplayName}»"}};
            }
            var next=run with {Sectors=[..run.Sectors,new PortSector(sector,chosen)]};
            Commit(state with {PortRuns=PortRunsWith(next)});
            return Response("found",chosen);
        }
    }
    public PortTicket BeginPort(string guest,int sector,string id)
    {
        if(!Guid.TryParseExact(id,"N",out var key) || key==Guid.Empty) throw Invalid("port_request","Неизвестный номер попытки.");
        lock(gate)
        {
            var run=PortFlightFor(guest);
            var prior=(state.PortTickets??[]).FirstOrDefault(t=>t.GuestId==guest && t.Id==id);
            if(prior!=null)
            {
                if(prior.Flight!=run.Flight || prior.Sector!=sector) throw Conflict("port_request_reused","Номер занят другой попыткой.");
                return prior;
            }
            if(PendingPort(guest)!=null) throw Conflict("port_busy","Сначала завершите начатый бой.");
            Accessible(run,sector);
            var enemy=run.Sectors.FirstOrDefault(s=>s.Sector==sector)?.Defender ??
                throw Conflict("port_no_opponent","Для сектора ещё не подобрана защита.");
            var ticket=new PortTicket(id,guest,run.Flight,sector,RandomNumberGenerator.GetInt32(int.MaxValue),PortTeam(guest),enemy,null);
            Commit(state with {PortTickets=[..state.PortTickets??[],ticket]});
            return ticket;
        }
    }
    public PortReceipt EndPort(string guest,string id,bool won,PortOrder[] moves)
    {
        lock(gate)
        {
            var saved=state.PortTickets??[];
            var ticket=saved.FirstOrDefault(t=>t.GuestId==guest && t.Id==id)??throw Conflict("port_attempt","Бой не найден.");
            if(ticket.Receipt!=null)
            {
                if(ticket.Receipt.Victory!=won) throw Conflict("port_result_conflict","Результат уже сохранён.");
                return ticket.Receipt;
            }
            var run=PortFlightFor(guest);
            var band=Accessible(run,ticket.Sector);
            int stars=0;
            if(won && !SpaceportReplay.Won(ticket,moves,PortCombat.Value.TimeoutSeconds,PortCombat.Value.LeagueHpMultiplier,out stars))
                throw Conflict("port_replay_mismatch","Серверный повтор не подтвердил победу. Призы не начислены.");
            var f=Flight(run.Flight);
            int[] cleared=won?[..run.Cleared,ticket.Sector]:run.Cleared;
            bool complete=won && cleared.Length==f.opponents.Length;
            var receipt=new PortReceipt(id,run.Flight,ticket.Sector,won,won?PortCatalog.Value.spaceportPracticeXp[f.spaceport_complexity-1]:0,
                complete?f.bonus_gold:0,won?band.chest_type_name:"",Math.Max(1,run.ChestLevel),complete?f.final_chest_type_name:"",stars);
            Commit(state with {PortRuns=PortRunsWith(run with {Cleared=cleared}),
                PortTickets=saved.Select(t=>t==ticket?t with {Receipt=receipt}:t).ToArray()});
            return receipt;
        }
    }
}
