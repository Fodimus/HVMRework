namespace GreenT.Modules.Analytics.Infrastructure
{
    /// <summary>
    /// Minimal user interface for analytics.
    /// Implement this interface in your project's User class.
    /// </summary>
    public interface IAnalyticUser
    {
        /// <summary>
        /// Unique user identifier
        /// </summary>
        string UserID { get; }
    }
}
