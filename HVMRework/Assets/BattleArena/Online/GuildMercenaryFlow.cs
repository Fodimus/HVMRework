using System;
using System.Linq;
using System.Threading.Tasks;
using BattleArena.Progression;

namespace BattleArena.Online
{
    internal sealed class GuildMercenaryFlow
    {

        readonly GuildScreenFlow core;
        internal GuildMercenaryFlow(GuildScreenFlow core) => this.core = core;

        internal 
        async Task LoadCamp()
        {
            if(core.membership==null) return;
            string id=core.membership.id;
            var response=await core.client.GuildMercenaryClient.Camp(id,core.progress.Profile.teamLevel);
            if(core.membership?.id==id)
                core.view.GuildMercenaryView.SetGuildCamp(response,core.progress.Profile.heroes.Select(core.snapshot).ToArray());
        }

        internal void RefreshCamp()=>core.Request(LoadCamp);
        internal void PostHero(string order,int slot,int heroId)=>core.Request(async ()=>
        {
            if(core.membership==null) return;
            var hero=core.progress.Profile.Hero(heroId)??throw new InvalidOperationException("Герой отсутствует в вашей коллекции.");
            await core.client.GuildMercenaryClient.SendMercenary(core.membership.id,order,slot,core.snapshot(hero));
            core.view.GuildMercenaryView.CloseCampChild();
            await LoadCamp();
        });
        internal void RecallHero(string post)=>core.Request(async ()=>
        {
            if(core.membership==null) return;
            await core.client.GuildMercenaryClient.RecallMercenary(core.membership.id,post);
            core.view.GuildMercenaryView.CloseCampChild();
            await LoadCamp();
        });
    }
}
