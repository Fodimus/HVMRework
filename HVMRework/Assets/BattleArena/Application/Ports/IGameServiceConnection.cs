using System.Threading.Tasks;

namespace BattleArena.Ports
{
    // The game service (guilds, arena, tournaments, hydra, spaceport): JSON requests over HTTP.
    public interface IGameServiceConnection
    {
        // Sends the request and reads the JSON answer. A refusal by the service throws GuildServiceFailure with the
        // service's code and message; no connection throws HttpRequestException, no answer in time TaskCanceledException.
        Task<T> Send<T>(string method, string path, object payload, string bearerToken) where T : class;
    }
}
