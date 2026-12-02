using System;
using System.Net.Http;
using System.Threading.Tasks;
namespace BattleArena.Online
{
    [Serializable] public sealed class NetworkPortClone {public string sourceGuestId,sourceDisplayName;public int hpMod,pdMod;}
    [Serializable] public sealed class NetworkPortReceipt {public string id,chestType,finalChestType;public int flight,sector,experience,gold,chestLevel,stars;public bool victory;}
    [Serializable] public sealed class NetworkPortOrder {public int tick,unit;}
}
