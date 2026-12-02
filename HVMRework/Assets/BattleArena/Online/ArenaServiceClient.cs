using System;
using System.Linq;
using System.Net.Http;
using System.Threading.Tasks;
using BattleArena.Combat;
using BattleArena.Progression;
namespace BattleArena.Online
{

    public sealed partial class LocalGuildClient
    {
        [Serializable] sealed class ArenaOrder { public int turn, unitId; public string action; }
        [Serializable] sealed class ArenaReport { public int turn, winnerSeat; public string stateHash; }
        [Serializable] sealed class ArenaChestAuto { public bool enabled; }
        [Serializable] sealed class SoulReservation { public int utcOffsetMinutes; }
        static string MatchPath(string id, bool tournament) => (tournament ? "tournament/matches/" : "arena/matches/") + Uri.EscapeDataString(id);
        public Task<NetworkArenaSquad> PublishSquad(NetworkArenaHero[] heroes, CampaignPetLoadout pet = null,int portPower=0,int teamLevel=0) =>
            Send<NetworkArenaSquad>(HttpMethod.Put, "arena/squad", new NetworkArenaSquad
                { heroes = heroes, rulesVersion = BattleSession.CurrentRulesVersion, companion=NetworkArenaCompanion.FromLoadout(pet),
                    portPower=portPower,teamLevel=teamLevel });
        public Task<ArenaQueueState> ArenaQueue() => Send<ArenaQueueState>(HttpMethod.Get, "arena/queue");
        public Task<ArenaQueueState> JoinArenaQueue(bool rated = true) =>
            Send<ArenaQueueState>(HttpMethod.Post, rated ? "arena/chest-queue" : "arena/unrated-queue");
        public Task<NetworkArenaChestState> ArenaChests() => Send<NetworkArenaChestState>(HttpMethod.Get,"arena/chests");
        // The reservation carries the player's local UTC offset, taken from the game clock.
        public Task<NetworkArenaChestState> ReserveSoulChest(int sequence,TimeSpan localOffset) => Send<NetworkArenaChestState>(HttpMethod.Post,
            "arena/soul-chests/"+sequence+"/reserve",new SoulReservation { utcOffsetMinutes=(int)localOffset.TotalMinutes });
        public Task<NetworkArenaChestState> StartArenaChest(string id) => Send<NetworkArenaChestState>(HttpMethod.Post,"arena/chests/"+Uri.EscapeDataString(id)+"/start");
        public Task<NetworkArenaChestState> ClaimArenaChest(string id) => Send<NetworkArenaChestState>(HttpMethod.Post,"arena/chests/"+Uri.EscapeDataString(id)+"/claim");
        public Task<NetworkArenaChestState> RushArenaChest(string id,ArenaChestRushRequest order) =>
            Send<NetworkArenaChestState>(HttpMethod.Post,"arena/chests/"+Uri.EscapeDataString(id)+"/rush",order);
        public Task<NetworkArenaChestState> SetArenaChestAuto(bool enabled) => Send<NetworkArenaChestState>(HttpMethod.Put,"arena/chests/auto",new ArenaChestAuto { enabled=enabled });
        public Task<NetworkArenaHistory> ArenaHistory() => Send<NetworkArenaHistory>(HttpMethod.Get, "arena/history");
        public Task<ArenaQueueState> CancelArenaQueue() => Send<ArenaQueueState>(HttpMethod.Delete, "arena/queue");
        public Task<NetworkArenaMatch> ArenaMatch(string id, int after, bool tournament = false) =>
            Send<NetworkArenaMatch>(HttpMethod.Get, MatchPath(id, tournament) + "?after=" + after);
        public Task<NetworkArenaMatch> Order(string id, int turn, int unit, bool tournament = false) =>
            Send<NetworkArenaMatch>(HttpMethod.Post, MatchPath(id, tournament) + "/commands",
                new ArenaOrder { turn = turn, unitId = unit, action = unit == 0 ? "advance" : "ultimate" });
        public Task<NetworkArenaMatch> Report(string id, int turn, int seat, string hash, bool tournament = false) =>
            Send<NetworkArenaMatch>(HttpMethod.Post, MatchPath(id, tournament) + "/result",
                new ArenaReport { turn = turn, winnerSeat = seat, stateHash = hash });
        public Task<NetworkArenaMatch> Forfeit(string id, bool tournament = false) =>
            Send<NetworkArenaMatch>(HttpMethod.Post, MatchPath(id, tournament) + "/forfeit");
    }
}
