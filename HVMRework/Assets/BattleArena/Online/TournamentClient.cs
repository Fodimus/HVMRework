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

    public sealed partial class LocalGuildClient
    {
        [Serializable] sealed class TournamentSquad { public int teamLevel, rulesVersion; public NetworkArenaHero[] heroes; public NetworkArenaCompanion companion; }
        public Task PublishTournamentSquad(int level, NetworkArenaHero[] squad, Combat.CampaignPetLoadout pet = null) =>
            Send<TournamentSquad>(HttpMethod.Put, "tournament/squad", new TournamentSquad
                { teamLevel = level, heroes = squad, rulesVersion = Combat.BattleSession.CurrentRulesVersion,
                    companion=NetworkArenaCompanion.FromLoadout(pet) });

        public Task<NetworkTournament> TournamentState() => Send<NetworkTournament>(HttpMethod.Get, "tournament/queue");
        public Task<NetworkTournament> TournamentCup(string cupId) =>
            Send<NetworkTournament>(HttpMethod.Get, "tournament/cups/" + Uri.EscapeDataString(cupId));
        public Task<NetworkTournament> CancelTournament(NetworkTournament state)
        {
            string path = "tournament/queue";
            if (state?.status == "between") path += "?afterMatchId=" + Uri.EscapeDataString(state.matchId);
            return Send<NetworkTournament>(HttpMethod.Delete, path);
        }
        public Task<NetworkTournament> EnterTournament(NetworkTournament state)
        {
            string path = "tournament/queue";
            if (state.status == "between") path += "?afterMatchId=" + Uri.EscapeDataString(state.matchId);
            if (state.status == "finished" || state.status == "disputed") path += "?afterCupId=" + Uri.EscapeDataString(state.cupId);
            return Send<NetworkTournament>(HttpMethod.Post, path);
        }
    }
}
