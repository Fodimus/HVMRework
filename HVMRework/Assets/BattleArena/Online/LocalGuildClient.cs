using System;
using System.IO;
using System.Net.Http;
using System.Threading.Tasks;
using BattleArena.Ports;
namespace BattleArena.Online
{

    public sealed partial class LocalGuildClient : IDisposable
    {
        [Serializable] sealed class GuestRequest { public string displayName; }
        [Serializable] sealed class GuildRequest { public string name, description,region; public int badgeBackground,badgeEmblem,entryType,minFame; }
        [Serializable] sealed class AdmissionDecision { public bool accept; }
        [Serializable] sealed class GuildMessageInput { public string requestId,text; }

        readonly IGameServiceConnection service;
        readonly string credential;
        string token;
        public bool HasIdentity => !string.IsNullOrEmpty(token);

        // The guest credential lives in the profile folder; the transport comes from the container.
        public LocalGuildClient(string directory, IGameServiceConnection service)
        {
            this.service = service ?? throw new ArgumentNullException(nameof(service));
            Directory.CreateDirectory(directory);
            credential = Path.Combine(directory, "guild-guest.key");
            if (File.Exists(credential)) token = File.ReadAllText(credential).Trim();
        }

        Task<T> Send<T>(HttpMethod method, string path, object payload = null) where T : class =>
            service.Send<T>(method.Method, path, payload, HasIdentity ? token : null);

        public async Task<GuestIdentity> Register(string displayName)
        {
            var guest = await Send<GuestReceipt>(HttpMethod.Post, "guests", new GuestRequest { displayName = displayName });
            if (string.IsNullOrEmpty(guest.token) || guest.profile == null)
                throw new InvalidDataException("Не удалось создать гостевой профиль.");
            var tmp = credential + ".new";
            File.WriteAllText(tmp, guest.token);
            if (File.Exists(credential)) File.Replace(tmp, credential, null);
            else File.Move(tmp, credential);
            token = guest.token;
            return guest.profile;
        }
        public Task<GuestIdentity> Me() => Send<GuestIdentity>(HttpMethod.Get,"me");
        public Task<GuildSearch> Search(string query) => Send<GuildSearch>(HttpMethod.Get,"guilds?q="+Uri.EscapeDataString(query ?? ""));
        public Task<GuildInfo> Details(string id) => Send<GuildInfo>(HttpMethod.Get,"guilds/"+Uri.EscapeDataString(id));
        public Task<GuildInfo> Create(string name,string description="",int background=17,int emblem=1,string region="any",int entryType=0,int minFame=0) =>
            Send<GuildInfo>(HttpMethod.Post,"guilds",new GuildRequest {
                name=name,description=description,badgeBackground=background,badgeEmblem=emblem,region=region,entryType=entryType,minFame=minFame });
        public Task<GuildInfo> ReviewApplication(string id,string request,bool accept) =>
            Send<GuildInfo>(HttpMethod.Post,"guilds/"+Uri.EscapeDataString(id)+"/applications/"+Uri.EscapeDataString(request),new AdmissionDecision {accept=accept});
        public Task<GuildInfo> EditGuild(string id,string name,string description,int background,int emblem,string region,int entryType,int minFame) =>
            Send<GuildInfo>(HttpMethod.Put,"guilds/"+Uri.EscapeDataString(id),new GuildRequest {
                name=name,description=description,badgeBackground=background,badgeEmblem=emblem,region=region,entryType=entryType,minFame=minFame });
        public Task<GuildChatHistory> History(string id) => Send<GuildChatHistory>(HttpMethod.Get,
            "guilds/"+Uri.EscapeDataString(id)+"/chat");
        public Task<GuildChatEntry> PostMessage(string id,string requestId,string text) => Send<GuildChatEntry>(
            HttpMethod.Post,"guilds/"+Uri.EscapeDataString(id)+"/chat",new GuildMessageInput { requestId=requestId,text=text });
        public Task<GuildInfo> Join(string id) => Send<GuildInfo>(HttpMethod.Post,"guilds/"+Uri.EscapeDataString(id)+"/join");
        public Task<GuestIdentity> Leave(string id) => Send<GuestIdentity>(HttpMethod.Post,"guilds/"+Uri.EscapeDataString(id)+"/leave");
        // The connection belongs to the container; nothing to release here.
        public void Dispose() { }
    }
}
