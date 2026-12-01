using System;

namespace BattleArena.Ports
{
    // The current time. Game rules read it through this port so tests and replays can fix it.
    public interface IClock
    {
        DateTime UtcNow { get; }
    }
}
