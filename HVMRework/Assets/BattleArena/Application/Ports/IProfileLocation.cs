namespace BattleArena.Ports
{
    // The folder that holds the player's profile. The command line can point it at another profile
    // (-arena-profile) or, in development builds, at an isolated verification profile.
    public interface IProfileLocation
    {
        string Directory { get; }
    }
}
