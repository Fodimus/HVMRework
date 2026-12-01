using System;

namespace GreenT.Modules.Time
{
    // A clock that moves only when told to: for tests and for replaying recorded sessions.
    public sealed class ManualClock : IClock
    {
        private DateTime now;

        public ManualClock(DateTime utcNow) => now = utcNow;

        public DateTime GetTime() => now;

        public void Set(DateTime utcNow) => now = utcNow;

        public void Advance(TimeSpan delta) => now += delta;
    }
}
