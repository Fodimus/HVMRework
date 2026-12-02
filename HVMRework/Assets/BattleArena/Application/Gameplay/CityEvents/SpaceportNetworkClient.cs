using System;
using System.Net.Http;
using System.Threading.Tasks;
namespace BattleArena.Online
{
    [Serializable] public sealed class NetworkPortPublish {public NetworkArenaSquad squad;public int teamLevel,power;}
    [Serializable] public sealed class NetworkPortDefense {public NetworkArenaPlayer player;public int teamLevel,power;public NetworkPortClone cloneSource;}
    [Serializable] public sealed class NetworkPortSector {public int sector;public NetworkPortDefense defender;}
    [Serializable] public sealed class NetworkPortRun {public string guestId;public int flight,seed,offset,power;public int[] cleared;public NetworkPortSector[] sectors;}
    [Serializable] public sealed class NetworkPortTicket {public string id,guestId;public int flight,sector,seed;public NetworkPortDefense attacker,defender;public NetworkPortReceipt receipt;}
    [Serializable] public sealed class NetworkPortStatus {public NetworkPortRun run;public NetworkPortTicket pending;public NetworkPortReceipt[] receipts;}
    [Serializable] public sealed class NetworkPortCandidate {public string status;public NetworkPortDefense defender;public int minimumPower,maximumPower;}
}
