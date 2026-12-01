using System;

namespace GreenT.Modules.Analytics.Extensions
{
    public static class DateTimeExtensions
    {
        public static long ConvertToUnixTimestamp(this DateTime date)
        {
            var epoch = new DateTime(1970, 1, 1, 0, 0, 0, DateTimeKind.Utc);
            return (long)(date.ToUniversalTime() - epoch).TotalSeconds;
        }
    }
}
