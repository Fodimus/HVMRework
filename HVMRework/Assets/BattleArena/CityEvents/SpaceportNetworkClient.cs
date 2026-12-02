using System;
using System.Net.Http;
using System.Threading.Tasks;
namespace BattleArena.Online
{

    internal sealed class SpaceportNetworkClient
    {

        readonly LocalGuildClient core;
        internal SpaceportNetworkClient(LocalGuildClient core) => this.core = core;
        public Task<NetworkPortDefense> PublishPortDefense(NetworkPortPublish party)=>
            core.Send<NetworkPortDefense>(HttpMethod.Put,"spaceport/defense",party);
        public Task<NetworkPortStatus> PortState()=>core.Send<NetworkPortStatus>(HttpMethod.Get,"spaceport");
        public Task<NetworkPortRun> StartPort(int flight)=>core.Send<NetworkPortRun>(HttpMethod.Post,"spaceport/flights/"+flight);
        public Task<NetworkPortCandidate> FindPortDefense(int sector)=>core.Send<NetworkPortCandidate>(HttpMethod.Post,"spaceport/sectors/"+sector+"/opponent");
        public Task<NetworkPortTicket> BeginPort(int sector,string request)=>core.Send<NetworkPortTicket>(HttpMethod.Post,
            "spaceport/sectors/"+sector+"/attempts",new PortRequest{id=request});
        public Task<NetworkPortReceipt> FinishPort(string id,bool won,NetworkPortOrder[] moves)=>core.Send<NetworkPortReceipt>(HttpMethod.Put,
            "spaceport/attempts/"+Uri.EscapeDataString(id)+"/result",new PortResult{victory=won,moves=moves});
    }

    [Serializable] internal sealed class PortRequest {public string id;}

    [Serializable] internal sealed class PortResult {public bool victory;public NetworkPortOrder[] moves;}
}
