namespace GreenT.Modules.Steam.Achievements
{
    /// <summary>
    /// Интерфейс фабрики для создания трекеров достижений.
    /// Должен быть реализован в проекте.
    /// </summary>
    public interface IAchievementTrackerFactory
    {
        ITrackService Create(AchievementIdType idType);
    }
}
