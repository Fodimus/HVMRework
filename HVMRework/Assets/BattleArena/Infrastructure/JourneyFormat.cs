using System;
using BattleArena.Market;
using BattleArena.Ports;
using BattleArena.Progression;

namespace BattleArena.Infrastructure
{
    // The profile JSON exactly as Unity serializes it, so existing saves stay readable.
    // Older web profiles also carry the guild expedition shop, imported from the raw text.
    public sealed class JourneyFormat : IDocumentFormat<PlayerJourney>
    {
        public string Serialize(PlayerJourney profile) => UnityJson.ToJson(profile);

        public PlayerJourney Deserialize(string json)
        {
            try
            {
                var profile = UnityJson.FromJson<PlayerJourney>(json);
                if (profile != null) GuildExpeditionImport.Read(profile, json);
                return profile;
            }
            catch (ArgumentException) { return null; }
            catch (Newtonsoft.Json.JsonException) { return null; }
        }
    }
}
