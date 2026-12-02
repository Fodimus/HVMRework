using System;
using System.Net.Http;
using System.Threading.Tasks;
using BattleArena.Progression;
namespace BattleArena.Online
{

    internal sealed class RecruitmentPart
    {

        readonly LocalGuildClient core;
        internal RecruitmentPart(LocalGuildClient core) => this.core = core;
        public Task<GuildRecruitmentFeed> Recruitment() => core.Send<GuildRecruitmentFeed>(HttpMethod.Get, "recruitment");
        public Task<GuildRecruitmentReceipt> Publish(GuildRecruitmentOrder order) => core.Send<GuildRecruitmentReceipt>(
            HttpMethod.Post, "guilds/" + Uri.EscapeDataString(order.guildId) + "/recruitment",
            new RecruitmentInput { requestId = order.requestId, tags = order.tags });
    }

    [Serializable] internal sealed class RecruitmentInput { public string requestId; public string[] tags; }
}
