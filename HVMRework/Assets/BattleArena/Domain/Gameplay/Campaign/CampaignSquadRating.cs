using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Progression;
namespace BattleArena.Campaign
{
    internal readonly struct CampaignSquadMemberRating
    {
        public readonly int Id,Level;
        public readonly double Power;
        public readonly double? Maximum;

        public CampaignSquadMemberRating(int id,int level,double power,double? maximum)
        { Id=id; Level=level; Power=power; Maximum=maximum; }

        public static IEnumerable<CampaignSquadMemberRating> Sort(IEnumerable<CampaignSquadMemberRating> members)
            => members.OrderByDescending(m=>m.Id<0).ThenByDescending(m=>m.Level).ThenByDescending(m=>m.Power);

        public static string Caption(IEnumerable<CampaignSquadMemberRating> chosen)
        {
            double power=0;
            double? maximum=0;
            foreach(var member in chosen)
            {
                power+=member.Power;
                maximum+=member.Maximum;
            }
            int whole=(int)Math.Floor(power);
            if(maximum==null) return whole.ToString();
            int percent=maximum>0?(int)Math.Floor(100*power/maximum.Value):0;
            return whole+" ("+percent+"%)";
        }
    }
}
