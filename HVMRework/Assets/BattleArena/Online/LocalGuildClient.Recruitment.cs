using System;
using System.Net.Http;
using System.Threading.Tasks;
using BattleArena.Progression;
namespace BattleArena.Online
{

    public sealed partial class LocalGuildClient
    {
        [Serializable] sealed class RecruitmentInput { public string requestId; public string[] tags; }
        public Task<GuildRecruitmentFeed> Recruitment() => Send<GuildRecruitmentFeed>(HttpMethod.Get, "recruitment");
        public Task<GuildRecruitmentReceipt> Publish(GuildRecruitmentOrder order) => Send<GuildRecruitmentReceipt>(
            HttpMethod.Post, "guilds/" + Uri.EscapeDataString(order.guildId) + "/recruitment",
            new RecruitmentInput { requestId = order.requestId, tags = order.tags });
    }
}
