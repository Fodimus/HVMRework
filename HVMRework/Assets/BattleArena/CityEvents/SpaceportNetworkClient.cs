using System;
using System.Net.Http;
using System.Threading.Tasks;
namespace BattleArena.Online
{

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
