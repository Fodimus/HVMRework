using System;
using System.Net.Http;
using System.Threading.Tasks;
namespace BattleArena.Online
{

    public sealed partial class LocalGuildClient
    {
        [Serializable] sealed class DungeonRecord { public int reachedFloor, teamLevel; }

        public Task<DungeonStanding> PublishDungeonRecord(int reachedFloor,int teamLevel) =>
            Send<DungeonStanding>(HttpMethod.Put,"dungeon/record",new DungeonRecord {reachedFloor=reachedFloor,teamLevel=teamLevel});

        public Task<DungeonStandings> DungeonLeaders() => Send<DungeonStandings>(HttpMethod.Get,"dungeon/leaders");
    }
}
