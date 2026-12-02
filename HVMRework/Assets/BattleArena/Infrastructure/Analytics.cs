using System;
using System.Collections.Generic;
using BattleArena.Ports;
using GreenT.Modules.Analytics;
using UnityEngine;

namespace BattleArena.Infrastructure
{
    // A game event in the GreenT Analytics format: the name and type as core fields, the properties as parameters.
    public sealed class GameAnalyticsEvent : AnalyticsEvent
    {
        public GameAnalyticsEvent(string name, IReadOnlyDictionary<string, object> properties) : base("event_type", name, "event_properties")
        {
            if (properties == null) return;
            foreach (var pair in properties) AddEventParams(pair.Key, pair.Value);
        }
    }

    // The analytics port over GreenT Analytics: events go to the module's sender chosen by the environment.
    public sealed class GreenTAnalytics : IAnalytics
    {
        readonly IAnalyticSender<GameAnalyticsEvent> sender;

        public GreenTAnalytics(IAnalyticSender<GameAnalyticsEvent> sender) => this.sender = sender ?? throw new ArgumentNullException(nameof(sender));

        public void Track(string eventName, IReadOnlyDictionary<string, object> properties = null)
        {
            if (string.IsNullOrEmpty(eventName)) throw new ArgumentException("An event needs a name.", nameof(eventName));
            sender.AddEvent(new GameAnalyticsEvent(eventName, properties));
        }
    }

    // Writes each event to the Unity log as the JSON the module would send: development builds.
    public sealed class LogAnalyticSender : IAnalyticSender<GameAnalyticsEvent>
    {
        public void AddEvent(GameAnalyticsEvent analyticsEvent) => Debug.Log("[Analytics] " + analyticsEvent.ToJSON());
    }

    // Drops every event: the default until an analytics key is configured outside the repository.
    public sealed class SilentAnalyticSender : IAnalyticSender<GameAnalyticsEvent>
    {
        public void AddEvent(GameAnalyticsEvent analyticsEvent) { }
    }
}
