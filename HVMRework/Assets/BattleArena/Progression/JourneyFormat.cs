using System;
using BattleArena.Ports;

namespace BattleArena.Progression
{
    // The profile JSON exactly as Unity serializes it, so existing saves and verification fixtures stay readable.
    // Older web profiles also carry the guild expedition shop, imported from the raw text.
    public sealed class JourneyFormat : IDocumentFormat<PlayerJourney>
    {
        public string Serialize(PlayerJourney profile) => BattleArena.Infrastructure.UnityJson.ToJson(profile);

        public PlayerJourney Deserialize(string json)
        {
            try
            {
                var profile = BattleArena.Infrastructure.UnityJson.FromJson<PlayerJourney>(json);
                if (profile != null) BattleArena.Market.GuildExpeditionImport.Read(profile, json);
                return profile;
            }
            catch (ArgumentException) { return null; }
            catch (Newtonsoft.Json.JsonException) { return null; }
        }
    }

    // Opens profile stores with the game's GreenT storage. Transitional for the verification scenarios that build
    // stores directly (about 280 call sites); the game gets the storage and format from the container.
    public static class ProfileStores
    {
        public static CampaignProgress OpenProgress(BattleArena.Campaign.CampaignCatalog campaign, string directory) =>
            new CampaignProgress(campaign, directory, new BattleArena.Infrastructure.GreenTDocumentStorageFactory(), new JourneyFormat());

        public static JourneyStore OpenJourney(string directory, Func<PlayerJourney> create) =>
            new JourneyStore(directory, create, new BattleArena.Infrastructure.GreenTDocumentStorageFactory(), new JourneyFormat());
    }
}
