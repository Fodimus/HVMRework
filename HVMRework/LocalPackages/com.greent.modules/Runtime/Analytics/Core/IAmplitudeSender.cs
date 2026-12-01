namespace GreenT.Modules.Analytics
{
    public interface IAmplitudeSender<T> : IAnalyticSender<T> where T : AnalyticsEvent
    {
        void AddProperty(AmplitudePropertiesEvent analyticsEvent);
    }
}
