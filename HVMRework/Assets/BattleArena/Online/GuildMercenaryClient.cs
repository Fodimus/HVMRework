using System;
using System.Net.Http;
using System.Threading.Tasks;
namespace BattleArena.Online
{
    public sealed partial class LocalGuildClient
    {
        [Serializable] sealed class MercenaryInput { public string requestId; public int slot; public NetworkArenaHero hero; }
        static string CampPath(string id)=>"guilds/"+Uri.EscapeDataString(id)+"/mercenaries";
        public Task<GuildMercenaryCamp> Camp(string id,int teamLevel)=>Send<GuildMercenaryCamp>(HttpMethod.Get,CampPath(id)+"?teamLevel="+teamLevel);
        public Task<GuildMercenaryPosting> SendMercenary(string id,string key,int slot,NetworkArenaHero hero)=>
            Send<GuildMercenaryPosting>(HttpMethod.Post,CampPath(id),new MercenaryInput {requestId=key,slot=slot,hero=hero});
        public Task<GuildMercenaryPosting> RecallMercenary(string id,string post)=>
            Send<GuildMercenaryPosting>(HttpMethod.Post,CampPath(id)+"/"+Uri.EscapeDataString(post)+"/recall");
    }
}
