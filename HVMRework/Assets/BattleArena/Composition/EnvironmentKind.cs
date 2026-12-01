using System;

namespace BattleArena.Composition
{
    // Which implementations the composition binds. Test is never selected at runtime: tests start from
    // Development and apply BattleArena.Testing.TestEnvironment.
    public enum EnvironmentKind
    {
        Production,
        Development,
        Verification,
        Test,
    }

    public static class EnvironmentResolver
    {
        public static EnvironmentKind Resolve(string[] args, bool debugBuild)
        {
            if (!debugBuild) return EnvironmentKind.Production;
            return Array.IndexOf(args ?? Array.Empty<string>(), "-arena-verification-profile") >= 0
                ? EnvironmentKind.Verification
                : EnvironmentKind.Development;
        }
    }
}
