using System;
using System.Net.Http;
using System.Threading.Tasks;
using BattleArena.Progression;

namespace BattleArena.Online
{
    [Serializable] public sealed class GuildAdvertisement { public GuildInfo guild; public string[] tags; public long sentAt; }
    [Serializable] public sealed class GuildRecruitmentFeed { public long serverTime, availableAt; public GuildAdvertisement[] entries; }
    [Serializable] public sealed class GuildRecruitmentReceipt { public string requestId, guildId, publisherId; }

    public sealed partial class LocalGuildClient
    {
        [Serializable] sealed class RecruitmentInput { public string requestId; public string[] tags; }
        public Task<GuildRecruitmentFeed> Recruitment() => Send<GuildRecruitmentFeed>(HttpMethod.Get, "recruitment");
        public Task<GuildRecruitmentReceipt> Publish(GuildRecruitmentOrder order) => Send<GuildRecruitmentReceipt>(
            HttpMethod.Post, "guilds/" + Uri.EscapeDataString(order.guildId) + "/recruitment",
            new RecruitmentInput { requestId = order.requestId, tags = order.tags });
    }
}
