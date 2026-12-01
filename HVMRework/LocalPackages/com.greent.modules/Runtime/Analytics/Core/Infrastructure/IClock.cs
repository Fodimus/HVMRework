using System;

namespace GreenT.Modules.Analytics.Infrastructure
{
    public interface IClock
    {
        DateTime GetTime();
    }
}
