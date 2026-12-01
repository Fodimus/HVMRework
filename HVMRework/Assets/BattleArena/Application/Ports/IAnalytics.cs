using System.Collections.Generic;

namespace BattleArena.Ports
{
    // Product analytics. The default implementation sends nothing.
    public interface IAnalytics
    {
        void Track(string eventName, IReadOnlyDictionary<string, object> properties = null);
    }
}
