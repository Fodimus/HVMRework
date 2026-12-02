using System;
using System.Linq;
using System.Threading.Tasks;
using BattleArena.Progression;

namespace BattleArena.Online
{
    public sealed partial class GuildScreenFlow
    {
        readonly Func<HeroProgress,NetworkArenaHero> snapshot;

        async Task LoadCamp()
        {
            if(membership==null) return;
            string id=membership.id;
            var response=await client.Camp(id,progress.Profile.teamLevel);
            if(membership?.id==id)
                view.GuildMercenaryView.SetGuildCamp(response,progress.Profile.heroes.Select(snapshot).ToArray());
        }

        void RefreshCamp()=>Request(LoadCamp);
        void PostHero(string order,int slot,int heroId)=>Request(async ()=>
        {
            if(membership==null) return;
            var hero=progress.Profile.Hero(heroId)??throw new InvalidOperationException("Герой отсутствует в вашей коллекции.");
            await client.SendMercenary(membership.id,order,slot,snapshot(hero));
            view.GuildMercenaryView.CloseCampChild();
            await LoadCamp();
        });
        void RecallHero(string post)=>Request(async ()=>
        {
            if(membership==null) return;
            await client.RecallMercenary(membership.id,post);
            view.GuildMercenaryView.CloseCampChild();
            await LoadCamp();
        });
    }
}
