using System;
using System.Net.Http;
using System.Threading.Tasks;
namespace BattleArena.Online
{
    [Serializable]
    public sealed class DungeonStanding
    {
        public int rank, teamLevel, reachedFloor;
        public string playerId, name, guildName;
    }

    [Serializable]
    public sealed class DungeonStandings
    {
        public DungeonStanding[] rows;
        public DungeonStanding self;
    }
}
