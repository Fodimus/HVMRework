using System;
using System.Net.Http;
using System.Threading.Tasks;
namespace BattleArena.Online
{
    internal sealed class GuildMercenaryClient
    {

        readonly LocalGuildClient core;
        internal GuildMercenaryClient(LocalGuildClient core) => this.core = core;
        internal         static string CampPath(string id)=>"guilds/"+Uri.EscapeDataString(id)+"/mercenaries";
        public Task<GuildMercenaryCamp> Camp(string id,int teamLevel)=>core.Send<GuildMercenaryCamp>(HttpMethod.Get,CampPath(id)+"?teamLevel="+teamLevel);
        public Task<GuildMercenaryPosting> SendMercenary(string id,string key,int slot,NetworkArenaHero hero)=>
            core.Send<GuildMercenaryPosting>(HttpMethod.Post,CampPath(id),new MercenaryInput {requestId=key,slot=slot,hero=hero});
        public Task<GuildMercenaryPosting> RecallMercenary(string id,string post)=>
            core.Send<GuildMercenaryPosting>(HttpMethod.Post,CampPath(id)+"/"+Uri.EscapeDataString(post)+"/recall");
    }

    [Serializable] internal sealed class MercenaryInput { public string requestId; public int slot; public NetworkArenaHero hero; }
}
