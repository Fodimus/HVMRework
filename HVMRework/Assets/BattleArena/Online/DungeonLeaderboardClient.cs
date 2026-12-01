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

    public sealed partial class LocalGuildClient
    {
        [Serializable] sealed class DungeonRecord { public int reachedFloor, teamLevel; }

        public Task<DungeonStanding> PublishDungeonRecord(int reachedFloor,int teamLevel) =>
            Send<DungeonStanding>(HttpMethod.Put,"dungeon/record",new DungeonRecord {reachedFloor=reachedFloor,teamLevel=teamLevel});

        public Task<DungeonStandings> DungeonLeaders() => Send<DungeonStandings>(HttpMethod.Get,"dungeon/leaders");
    }
}
