using System;

namespace GreenT.Modules.Dates.Extensions
{
    [Flags]
    public enum EntityStatus
    {
        Blocked = 1,
        InProgress = 2,
        Complete = 4,
        Rewarded = 8,
    }
}