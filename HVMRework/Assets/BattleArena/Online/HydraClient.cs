using System;
using System.Net.Http;
using System.Threading.Tasks;
namespace BattleArena.Online
{

    internal sealed class HydraClient
    {

        readonly LocalGuildClient core;
        internal HydraClient(LocalGuildClient core) => this.core = core;

        public Task<HydraState> Hydra(string eventId = null) => core.Send<HydraState>(HttpMethod.Get,
            eventId == null ? "hydra" : "hydra?eventId=" + Uri.EscapeDataString(eventId));
        public Task<HydraState> PublishHydraRoster(int teamLevel, NetworkArenaHero[] heroes) =>
            core.Send<HydraState>(HttpMethod.Put, "hydra/roster", new HydraRosterBody { teamLevel = teamLevel, heroes = heroes });
        public Task<HydraState> StartHydra(string previousEventId = null) =>
            core.Send<HydraState>(HttpMethod.Post, "hydra/start", new HydraStartBody { previousEventId = previousEventId });
        public Task<HydraState> OpenHydraArenaChest(string eventId, string matchId) =>
            core.Send<HydraState>(HttpMethod.Post, "hydra/arena-chests/open", new HydraArenaChestBody { eventId = eventId, matchId = matchId });
        public Task<HydraState> BeginHydra(string eventId, string requestId, int[] heroIds) =>
            core.Send<HydraState>(HttpMethod.Post, "hydra/attempts", new HydraBeginBody { eventId = eventId, requestId = requestId, heroIds = heroIds });
        public Task<HydraState> FinishHydra(string eventId, string attemptId, int damage) =>
            core.Send<HydraState>(HttpMethod.Post, "hydra/attempts/result", new HydraFinishBody { eventId = eventId, attemptId = attemptId, damage = damage });
        public Task<HydraState> ClaimHydraChest(string eventId) =>
            core.Send<HydraState>(HttpMethod.Post, "hydra/claim", new HydraClaimBody { eventId = eventId });
    }

    [Serializable] internal sealed class HydraRosterBody { public int teamLevel; public NetworkArenaHero[] heroes; }

    [Serializable] internal sealed class HydraStartBody { public string previousEventId; }

    [Serializable] internal sealed class HydraArenaChestBody { public string eventId, matchId; }

    [Serializable] internal sealed class HydraBeginBody { public string eventId, requestId; public int[] heroIds; }

    [Serializable] internal sealed class HydraFinishBody { public string eventId, attemptId; public int damage; }

    [Serializable] internal sealed class HydraClaimBody { public string eventId; }
}
