using System;
using System.Net.Http;
using System.Threading.Tasks;
using BattleArena.Progression;
namespace BattleArena.Online
{
    [Serializable] public sealed class GuildAdvertisement { public GuildInfo guild; public string[] tags; public long sentAt; }
    [Serializable] public sealed class GuildRecruitmentFeed { public long serverTime, availableAt; public GuildAdvertisement[] entries; }
    [Serializable] public sealed class GuildRecruitmentReceipt { public string requestId, guildId, publisherId; }
}
