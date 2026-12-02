using System;
using System.Net.Http;
using System.Threading.Tasks;
namespace BattleArena.Online
{

    internal sealed class DungeonLeaderboardClient
    {

        readonly LocalGuildClient core;
        internal DungeonLeaderboardClient(LocalGuildClient core) => this.core = core;

        public Task<DungeonStanding> PublishDungeonRecord(int reachedFloor,int teamLevel) =>
            core.Send<DungeonStanding>(HttpMethod.Put,"dungeon/record",new DungeonRecord {reachedFloor=reachedFloor,teamLevel=teamLevel});

        public Task<DungeonStandings> DungeonLeaders() => core.Send<DungeonStandings>(HttpMethod.Get,"dungeon/leaders");
    }

    [Serializable] internal sealed class DungeonRecord { public int reachedFloor, teamLevel; }
}
