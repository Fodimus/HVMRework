using System;
using System.Net.Http;
using System.Threading.Tasks;
namespace BattleArena.Online
{
    [Serializable] public sealed class TournamentStanding
    {
        public string guestId, displayName;
        public int points, place, coins;
    }

    [Serializable] public sealed class NetworkTournament
    {
        public string status, cupId, matchId;
        public int phase, ticketCost;
        public bool ready;
        public TournamentStanding[] standings;
        public TournamentRound[] rounds;
    }

    [Serializable] public sealed class TournamentRound { public int phase; public string matchId, stateHash; }
}
