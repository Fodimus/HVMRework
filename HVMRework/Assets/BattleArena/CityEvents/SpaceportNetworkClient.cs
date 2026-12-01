using System;
using System.Net.Http;
using System.Threading.Tasks;

namespace BattleArena.Online
{
    [Serializable] public sealed class NetworkPortPublish {public NetworkArenaSquad squad;public int teamLevel,power;}
    [Serializable] public sealed class NetworkPortClone {public string sourceGuestId,sourceDisplayName;public int hpMod,pdMod;}
    [Serializable] public sealed class NetworkPortDefense {public NetworkArenaPlayer player;public int teamLevel,power;public NetworkPortClone cloneSource;}
    [Serializable] public sealed class NetworkPortSector {public int sector;public NetworkPortDefense defender;}
    [Serializable] public sealed class NetworkPortRun {public string guestId;public int flight,seed,offset,power;public int[] cleared;public NetworkPortSector[] sectors;}
    [Serializable] public sealed class NetworkPortReceipt {public string id,chestType,finalChestType;public int flight,sector,experience,gold,chestLevel,stars;public bool victory;}
    [Serializable] public sealed class NetworkPortTicket {public string id,guestId;public int flight,sector,seed;public NetworkPortDefense attacker,defender;public NetworkPortReceipt receipt;}
    [Serializable] public sealed class NetworkPortStatus {public NetworkPortRun run;public NetworkPortTicket pending;public NetworkPortReceipt[] receipts;}
    [Serializable] public sealed class NetworkPortCandidate {public string status;public NetworkPortDefense defender;public int minimumPower,maximumPower;}
    [Serializable] public sealed class NetworkPortOrder {public int tick,unit;}

    public sealed partial class LocalGuildClient
    {
        [Serializable] sealed class PortRequest {public string id;}
        [Serializable] sealed class PortResult {public bool victory;public NetworkPortOrder[] moves;}
        public Task<NetworkPortDefense> PublishPortDefense(NetworkPortPublish party)=>
            Send<NetworkPortDefense>(HttpMethod.Put,"spaceport/defense",party);
        public Task<NetworkPortStatus> PortState()=>Send<NetworkPortStatus>(HttpMethod.Get,"spaceport");
        public Task<NetworkPortRun> StartPort(int flight)=>Send<NetworkPortRun>(HttpMethod.Post,"spaceport/flights/"+flight);
        public Task<NetworkPortCandidate> FindPortDefense(int sector)=>Send<NetworkPortCandidate>(HttpMethod.Post,"spaceport/sectors/"+sector+"/opponent");
        public Task<NetworkPortTicket> BeginPort(int sector,string request)=>Send<NetworkPortTicket>(HttpMethod.Post,
            "spaceport/sectors/"+sector+"/attempts",new PortRequest{id=request});
        public Task<NetworkPortReceipt> FinishPort(string id,bool won,NetworkPortOrder[] moves)=>Send<NetworkPortReceipt>(HttpMethod.Put,
            "spaceport/attempts/"+Uri.EscapeDataString(id)+"/result",new PortResult{victory=won,moves=moves});
    }
}
