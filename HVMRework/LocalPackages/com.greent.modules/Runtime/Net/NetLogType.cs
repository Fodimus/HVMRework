using System;

namespace GreenT.Modules.Net
{
    /// <summary>
    /// Типы логов для Net модуля (битовые флаги)
    /// </summary>
    [Flags]
    public enum LogType
    {
        Error = 1 << 1,
        Warning = 1 << 2,
        Data = 1 << 3,
        Net = 1 << 4,
        Game = 1 << 5,
        PlayerStats = 1 << 6,
        BundleLoad = 1 << 8,
        Analytic = 1 << 10,
        Messenger = 1 << 11,
        Lootbox = 1 << 12,
        Payments = 1 << 14,
        Events = 1 << 15,
        Patterns = 1 << 16,
        Tutorial = 1 << 17,
        SaveEvent = 1 << 18,
        RoomObject = 1 << 22,
    }
}
