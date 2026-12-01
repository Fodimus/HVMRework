using BattleArena.Online;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed class ArenaPlayerCard
    {
        public string Name,Guild;
        public int? Level,Rating;
        public Texture2D Avatar;
        public string GuildCaption => Guild==null?"":Guild.Length==0?"Без альянса":Guild;

        public static ArenaPlayerCard Waiting(GuestIdentity guest,int level,int rating,Texture2D avatar)
        {
            string guild=guest?.guildName;
            if(string.IsNullOrEmpty(guild))
                guild=string.IsNullOrEmpty(guest?.guildId)?"":null;
            return new ArenaPlayerCard {Name=guest?.displayName,Guild=guild,Level=level,Rating=rating,Avatar=avatar};
        }

        public static ArenaPlayerCard Confirmed(NetworkArenaPlayer player,Texture2D avatar)
        {
            var badge=player.badge;
            return new ArenaPlayerCard {
                Name=player.displayName,Guild=badge==null?null:badge.guildName??"",
                Level=badge?.teamLevel>0?badge.teamLevel:(int?)null,Rating=badge?.rating,Avatar=avatar
            };
        }
    }
}
