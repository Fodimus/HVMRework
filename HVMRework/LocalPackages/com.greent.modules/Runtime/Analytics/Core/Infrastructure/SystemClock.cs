using System;

namespace GreenT.Modules.Analytics.Infrastructure
{
    /// <summary>
    /// Default implementation using system UTC time
    /// </summary>
    public class SystemClock : IClock
    {
        public DateTime GetTime() => DateTime.UtcNow;
    }
}
