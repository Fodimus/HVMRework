using System;
using System.IO;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Text;
using System.Threading.Tasks;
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
}
