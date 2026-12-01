using System;

namespace GreenT.Modules.Time
{
    /// <summary>
    /// Default implementation using system UTC time
    /// </summary>
    public class SystemClock : IClock
    {
        public DateTime GetTime() => DateTime.UtcNow;
    }
}
