using System;
using BattleArena.Ports;
using GreenTClockSource = GreenT.Modules.Time.IClock;

namespace BattleArena.Infrastructure
{
    // The game's clock port over GreenT Time.
    public sealed class GreenTClock : IClock
    {
        private readonly GreenTClockSource source;

        public GreenTClock(GreenTClockSource source) => this.source = source ?? throw new ArgumentNullException(nameof(source));

        public DateTime UtcNow => source.GetTime();
    }
}
