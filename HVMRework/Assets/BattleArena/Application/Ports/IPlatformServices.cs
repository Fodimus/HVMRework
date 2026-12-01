namespace BattleArena.Ports
{
    // The store platform (Steam or none): its availability and achievements.
    public interface IPlatformServices
    {
        bool IsAvailable { get; }
        void UnlockAchievement(string id);
    }
}
