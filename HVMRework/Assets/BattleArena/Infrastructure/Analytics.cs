using System.Collections.Generic;
using System.Linq;
using BattleArena.Ports;
using UnityEngine;

namespace BattleArena.Infrastructure
{
    // Sends nothing: the default until an analytics key is configured outside the repository.
    public sealed class NullAnalytics : IAnalytics
    {
        public void Track(string eventName, IReadOnlyDictionary<string, object> properties = null) { }
    }

    // Writes each event to the Unity log, for development builds.
    public sealed class LogAnalytics : IAnalytics
    {
        public void Track(string eventName, IReadOnlyDictionary<string, object> properties = null)
        {
            var details = properties == null ? "" : " " + string.Join(", ", properties.Select(pair => pair.Key + "=" + pair.Value));
            Debug.Log("[Analytics] " + eventName + details);
        }
    }
}
