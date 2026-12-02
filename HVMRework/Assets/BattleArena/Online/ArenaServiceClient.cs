using System;
using System.Linq;
using System.Net.Http;
using System.Threading.Tasks;
using BattleArena.Combat;
using BattleArena.Progression;
namespace BattleArena.Online
{

    internal sealed class ArenaServiceClient
    {

        readonly LocalGuildClient core;
        internal ArenaServiceClient(LocalGuildClient core) => this.core = core;
        internal         static string MatchPath(string id, bool tournament) => (tournament ? "tournament/matches/" : "arena/matches/") + Uri.EscapeDataString(id);
        public Task<NetworkArenaSquad> PublishSquad(NetworkArenaHero[] heroes, CampaignPetLoadout pet = null,int portPower=0,int teamLevel=0) =>
            core.Send<NetworkArenaSquad>(HttpMethod.Put, "arena/squad", new NetworkArenaSquad
                { heroes = heroes, rulesVersion = BattleSession.CurrentRulesVersion, companion=NetworkArenaCompanion.FromLoadout(pet),
                    portPower=portPower,teamLevel=teamLevel });
        public Task<ArenaQueueState> ArenaQueue() => core.Send<ArenaQueueState>(HttpMethod.Get, "arena/queue");
        public Task<ArenaQueueState> JoinArenaQueue(bool rated = true) =>
            core.Send<ArenaQueueState>(HttpMethod.Post, rated ? "arena/chest-queue" : "arena/unrated-queue");
        public Task<NetworkArenaChestState> ArenaChests() => core.Send<NetworkArenaChestState>(HttpMethod.Get,"arena/chests");
        // The reservation carries the player's local UTC offset, taken from the game clock.
        public Task<NetworkArenaChestState> ReserveSoulChest(int sequence,TimeSpan localOffset) => core.Send<NetworkArenaChestState>(HttpMethod.Post,
            "arena/soul-chests/"+sequence+"/reserve",new SoulReservation { utcOffsetMinutes=(int)localOffset.TotalMinutes });
        public Task<NetworkArenaChestState> StartArenaChest(string id) => core.Send<NetworkArenaChestState>(HttpMethod.Post,"arena/chests/"+Uri.EscapeDataString(id)+"/start");
        public Task<NetworkArenaChestState> ClaimArenaChest(string id) => core.Send<NetworkArenaChestState>(HttpMethod.Post,"arena/chests/"+Uri.EscapeDataString(id)+"/claim");
        public Task<NetworkArenaChestState> RushArenaChest(string id,ArenaChestRushRequest order) =>
            core.Send<NetworkArenaChestState>(HttpMethod.Post,"arena/chests/"+Uri.EscapeDataString(id)+"/rush",order);
        public Task<NetworkArenaChestState> SetArenaChestAuto(bool enabled) => core.Send<NetworkArenaChestState>(HttpMethod.Put,"arena/chests/auto",new ArenaChestAuto { enabled=enabled });
        public Task<NetworkArenaHistory> ArenaHistory() => core.Send<NetworkArenaHistory>(HttpMethod.Get, "arena/history");
        public Task<ArenaQueueState> CancelArenaQueue() => core.Send<ArenaQueueState>(HttpMethod.Delete, "arena/queue");
        public Task<NetworkArenaMatch> ArenaMatch(string id, int after, bool tournament = false) =>
            core.Send<NetworkArenaMatch>(HttpMethod.Get, MatchPath(id, tournament) + "?after=" + after);
        public Task<NetworkArenaMatch> Order(string id, int turn, int unit, bool tournament = false) =>
            core.Send<NetworkArenaMatch>(HttpMethod.Post, MatchPath(id, tournament) + "/commands",
                new ArenaOrder { turn = turn, unitId = unit, action = unit == 0 ? "advance" : "ultimate" });
        public Task<NetworkArenaMatch> Report(string id, int turn, int seat, string hash, bool tournament = false) =>
            core.Send<NetworkArenaMatch>(HttpMethod.Post, MatchPath(id, tournament) + "/result",
                new ArenaReport { turn = turn, winnerSeat = seat, stateHash = hash });
        public Task<NetworkArenaMatch> Forfeit(string id, bool tournament = false) =>
            core.Send<NetworkArenaMatch>(HttpMethod.Post, MatchPath(id, tournament) + "/forfeit");
    }

    [Serializable] internal sealed class ArenaOrder { public int turn, unitId; public string action; }

    [Serializable] internal sealed class ArenaReport { public int turn, winnerSeat; public string stateHash; }

    [Serializable] internal sealed class ArenaChestAuto { public bool enabled; }

    [Serializable] internal sealed class SoulReservation { public int utcOffsetMinutes; }
}
