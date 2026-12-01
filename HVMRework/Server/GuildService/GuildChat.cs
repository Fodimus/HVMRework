namespace BattleArena.Guilds;

public record GuildMessageInput(string? RequestId, string? Text);
public record GuildChatEntry(string Id, string SenderId, string DisplayName, string Text, long SentAt,string? ApplicantId=null);

public sealed partial class GuildStore
{
    public GuildChatEntry[] ChatHistory(string playerId, string guildId)
    {
        lock (gate)
        {
            var guild=ChatGuild(playerId,guildId);
            return (guild.Chat ?? []).TakeLast(100).Concat(guild.Applications ?? []).OrderBy(m => m.SentAt).ToArray();
        }
    }

    public GuildChatEntry PostMessage(string playerId, string guildId, GuildMessageInput input)
    {
        if (!Guid.TryParse(input.RequestId,out var nonce))
            throw new GuildError(400,"message_id","Неверный номер сообщения.");
        var text=TextField(input.Text,1,240,"Сообщение");
        lock (gate)
        {
            var guild=ChatGuild(playerId,guildId);
            var history=guild.Chat ?? [];
            var id=nonce.ToString("N");
            var sent=history.FirstOrDefault(m=>m.Id==id && m.SenderId==playerId);
            if (sent!=null)
            {
                if(sent.Text!=text) throw new GuildError(409,"message_conflict","Номер занят другим сообщением.");
                return sent;
            }
            var player=state.Guests.First(p=>p.Id==playerId);
            var message=new GuildChatEntry(id,player.Id,player.DisplayName,text,DateTimeOffset.UtcNow.ToUnixTimeSeconds());
            Replace(guild with { Chat=[..history,message] });
            return message;
        }
    }

    private Guild ChatGuild(string playerId,string guildId)
    {
        var guild=Membership(playerId);
        if(guild==null || guild.Id!=guildId)
            throw new GuildError(403,"members_only","Чат доступен участникам альянса.");
        return guild;
    }
}
