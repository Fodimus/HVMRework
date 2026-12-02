using System;

namespace BattleArena.Ports
{
    // The current time. Game rules read it through this port so tests and replays can fix it.
    public interface IClock
    {
        // The current instant with the player's local offset. Unix time does not depend on the offset.
        DateTimeOffset Now { get; }
    }

    public static class ClockExtensions
    {
        public static long UnixSeconds(this IClock clock) => clock.Now.ToUnixTimeSeconds();
    }
}
