using System;
using System.Net.Http;
using System.Threading.Tasks;
namespace BattleArena.Online
{

    internal sealed class TournamentClient
    {

        readonly LocalGuildClient core;
        internal TournamentClient(LocalGuildClient core) => this.core = core;
        public Task PublishTournamentSquad(int level, NetworkArenaHero[] squad, Combat.CampaignPetLoadout pet = null) =>
            core.Send<TournamentSquad>(HttpMethod.Put, "tournament/squad", new TournamentSquad
                { teamLevel = level, heroes = squad, rulesVersion = Combat.BattleSession.CurrentRulesVersion,
                    companion=NetworkArenaCompanion.FromLoadout(pet) });

        public Task<NetworkTournament> TournamentState() => core.Send<NetworkTournament>(HttpMethod.Get, "tournament/queue");
        public Task<NetworkTournament> TournamentCup(string cupId) =>
            core.Send<NetworkTournament>(HttpMethod.Get, "tournament/cups/" + Uri.EscapeDataString(cupId));
        public Task<NetworkTournament> CancelTournament(NetworkTournament state)
        {
            string path = "tournament/queue";
            if (state?.status == "between") path += "?afterMatchId=" + Uri.EscapeDataString(state.matchId);
            return core.Send<NetworkTournament>(HttpMethod.Delete, path);
        }
        public Task<NetworkTournament> EnterTournament(NetworkTournament state)
        {
            string path = "tournament/queue";
            if (state.status == "between") path += "?afterMatchId=" + Uri.EscapeDataString(state.matchId);
            if (state.status == "finished" || state.status == "disputed") path += "?afterCupId=" + Uri.EscapeDataString(state.cupId);
            return core.Send<NetworkTournament>(HttpMethod.Post, path);
        }
    }

    [Serializable] internal sealed class TournamentSquad { public int teamLevel, rulesVersion; public NetworkArenaHero[] heroes; public NetworkArenaCompanion companion; }
}
