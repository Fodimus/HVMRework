using System;
using BattleArena.Ports;
using GreenT.Modules.Steam;

namespace BattleArena.Infrastructure
{
    // The platform port over the GreenT Steam bridge. Without Steamworks.NET the bridge is DummySteamBridge,
    // the platform reports itself unavailable and achievements are ignored.
    public sealed class SteamPlatformServices : IPlatformServices
    {
        private readonly ISteamBridge bridge;

        public SteamPlatformServices(ISteamBridge bridge) => this.bridge = bridge ?? throw new ArgumentNullException(nameof(bridge));

        public bool IsAvailable => !(bridge is DummySteamBridge);

        public void UnlockAchievement(string id)
        {
            if (string.IsNullOrEmpty(id)) throw new ArgumentException("An achievement ID is required.", nameof(id));
            // Achievements reach Steam through GreenT AchievementService once a Steam build provides it (stage 8).
        }
    }
}
