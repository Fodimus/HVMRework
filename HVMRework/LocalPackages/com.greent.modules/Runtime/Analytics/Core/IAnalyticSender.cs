namespace GreenT.Modules.Analytics
{
    public interface IAnalyticSender<T> where T : AnalyticsEvent
    {
        void AddEvent(T analyticsEvent);
    }
}
