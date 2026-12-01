using System.Security.Claims;

namespace BattleArena.Guilds;

public sealed record PortPublish(ArenaSquad Squad, int TeamLevel, int Power);
public sealed record PortClone(string SourceGuestId,string SourceDisplayName,int HpMod,int PdMod);
public sealed record PortDefense(ArenaPlayer Player,int TeamLevel,int Power,PortClone? CloneSource=null);
public sealed record PortSector(int Sector,PortDefense Defender);
public sealed record PortRun(string GuestId,int Flight,int Seed,int Offset,int Power,int[] Cleared,PortSector[] Sectors,int ChestLevel=0);
public sealed record PortReceipt(string Id,int Flight,int Sector,bool Victory,int Experience,int Gold,string ChestType,
    int ChestLevel=0,string FinalChestType="",int Stars=0);
public sealed record PortTicket(string Id,string GuestId,int Flight,int Sector,int Seed,PortDefense Attacker,
    PortDefense Defender,PortReceipt? Receipt);
public sealed record PortOrder(int Tick,int Unit);
public sealed record PortReport(bool Victory,PortOrder[]? Moves=null);
public sealed record PortRequest(string Id);
public sealed record PortSectorView(string Status,PortDefense? Defender,int MinimumPower,int MaximumPower);
public sealed record PortStatus(PortRun? Run,PortTicket? Pending,PortReceipt[] Receipts);

public static class SpaceportApi
{
    public static void MapSpaceport(this RouteGroupBuilder api)
    {
        var port=api.MapGroup("/spaceport");
        static string Guest(ClaimsPrincipal p)=>p.FindFirstValue(ClaimTypes.NameIdentifier)!;
        port.MapPut("/defense",(PortPublish input,ClaimsPrincipal user,GuildStore users,ArenaStore store)=>
            store.PublishPortDefense(users.Profile(Guest(user)),input));
        port.MapGet("",(ClaimsPrincipal user,ArenaStore store)=>store.PortState(Guest(user)));
        port.MapPost("/flights/{flight:int}",(int flight,ClaimsPrincipal user,ArenaStore store)=>store.StartPort(Guest(user),flight));
        port.MapPost("/sectors/{sector:int}/opponent",(int sector,ClaimsPrincipal user,ArenaStore store)=>store.PortOpponent(Guest(user),sector));
        port.MapPost("/sectors/{sector:int}/attempts",(int sector,PortRequest request,ClaimsPrincipal user,ArenaStore store)=>
            store.BeginPort(Guest(user),sector,request.Id));
        port.MapPut("/attempts/{id}/result",(string id,PortReport input,ClaimsPrincipal user,ArenaStore store)=>
            store.EndPort(Guest(user),id,input.Victory,input.Moves??[]));
    }
}
