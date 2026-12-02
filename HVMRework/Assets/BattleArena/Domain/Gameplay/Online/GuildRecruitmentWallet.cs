using System;
using BattleArena.Online;
namespace BattleArena.Progression
{
    [Serializable]
    public sealed class GuildRecruitmentOrder
    {
        public string guestId, guildId, requestId;
        public string[] tags;
        public int price;
    }
}
