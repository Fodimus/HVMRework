using System;
using System.IO;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Text;
using System.Threading.Tasks;
using UnityEngine;

namespace BattleArena.Online
{
    [Serializable] public sealed class GuestIdentity { public string id, displayName, guildId,guildName; public int fame; }
    [Serializable] public sealed class GuestReceipt { public string token; public GuestIdentity profile; }
    [Serializable] public sealed class GuildMember { public string id, displayName; public bool isLeader,activityKnown; public int fame,teamLevel,activityPoints; }
    [Serializable] public sealed class GuildInfo
    {
        public string id, name, description, leaderId;
        public int memberCount, badgeBackground=17, badgeEmblem=1;
        public GuildMember[] members;
        public string region="any";
        public int entryType,minFame;
        public bool applied;
    }
    [Serializable] public sealed class GuildSearch { public GuildInfo[] guilds; }
    [Serializable] public sealed class GuildChatEntry { public string id,senderId,displayName,text,applicantId; public long sentAt; }
    [Serializable] public sealed class GuildChatHistory { public GuildChatEntry[] messages; }

    public sealed class GuildServiceFailure : InvalidOperationException
    {
        public string Code { get; }
        public GuildServiceFailure(string code, string message) : base(message) => Code = code;
    }

    public sealed partial class LocalGuildClient : IDisposable
    {
        [Serializable] sealed class GuestRequest { public string displayName; }
        [Serializable] sealed class GuildRequest { public string name, description,region; public int badgeBackground,badgeEmblem,entryType,minFame; }
        [Serializable] sealed class AdmissionDecision { public bool accept; }
        [Serializable] sealed class GuildMessageInput { public string requestId,text; }
        [Serializable] sealed class Failure { public string code, message; }

        readonly HttpClient http;
        readonly string credential;
        string token;
        public bool HasIdentity => !string.IsNullOrEmpty(token);

        public LocalGuildClient(string directory) : this(directory,DefaultPort()) {}

        static int DefaultPort()
        {
#if DEVELOPMENT_BUILD || UNITY_EDITOR
            var args=Environment.GetCommandLineArgs();
            int profile=Array.IndexOf(args,"-arena-verification-profile");
            int option=Array.IndexOf(args,"-arena-service-port");
            if (profile>=0 && profile+1<args.Length && Guid.TryParse(args[profile+1],out _) &&
                option>=0 && option+1<args.Length && int.TryParse(args[option+1],out int port))
                return port;
#endif
            return 5184;
        }

        internal LocalGuildClient(string directory,int loopbackPort)
        {
            if (loopbackPort < 1 || loopbackPort > 65535) throw new ArgumentOutOfRangeException(nameof(loopbackPort));
            Directory.CreateDirectory(directory);
            credential = Path.Combine(directory, "guild-guest.key");
            if (File.Exists(credential)) token = File.ReadAllText(credential).Trim();
            http = new HttpClient(new HttpClientHandler { UseProxy = false })
            {
                BaseAddress = new Uri($"http://127.0.0.1:{loopbackPort}/api/"),
                Timeout = TimeSpan.FromSeconds(6)
            };
        }

        async Task<T> Send<T>(HttpMethod method, string path, object payload = null) where T : class
        {
            using (var request = new HttpRequestMessage(method, path))
            {
                if (HasIdentity) request.Headers.Authorization = new AuthenticationHeaderValue("Bearer", token);
                if (payload != null) request.Content = new StringContent(JsonUtility.ToJson(payload), Encoding.UTF8, "application/json");
                using (var response = await http.SendAsync(request))
                {
                    string text = await response.Content.ReadAsStringAsync();
                    if (!response.IsSuccessStatusCode)
                    {
                        Failure error = null;
                        try { error = JsonUtility.FromJson<Failure>(text); }
                        catch (ArgumentException) { }
                        throw new GuildServiceFailure(error?.code, error?.message ?? $"Ошибка сервиса ({(int)response.StatusCode}).");
                    }
                    return JsonUtility.FromJson<T>(text) ?? throw new InvalidDataException("Пустой ответ сервиса гильдий.");
                }
            }
        }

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
        public void Dispose() => http.Dispose();
    }
}
