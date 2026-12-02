namespace BattleArena.Composition
{
    // Which implementations the composition binds: Production for release builds, Development for the editor
    // and development builds (analytics go to the log).
    public enum EnvironmentKind
    {
        Production,
        Development,
    }

    public static class EnvironmentResolver
    {
        public static EnvironmentKind Resolve(bool debugBuild) => debugBuild ? EnvironmentKind.Development : EnvironmentKind.Production;
    }
}
