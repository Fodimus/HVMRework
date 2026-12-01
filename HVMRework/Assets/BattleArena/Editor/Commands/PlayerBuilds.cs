using System;
using System.Linq;
using UnityEditor;
using UnityEditor.Build;
using UnityEditor.Build.Reporting;

namespace BattleArena.Editor.Builds
{
    // Windows Player builds for the Unity CLI:
    //   unity build HVMRework --target StandaloneWindows64 --execute-method BattleArena.Editor.Builds.PlayerBuilds.WindowsRelease --output-path <exe>
    //   unity build HVMRework --target StandaloneWindows64 --execute-method BattleArena.Editor.Builds.PlayerBuilds.WindowsDevelopment --output-path <exe>
    // The CLI passes --output-path to Unity as -buildOutput. A failed build throws, so the batch Editor exits non-zero.
    public static class PlayerBuilds
    {
        public static void WindowsRelease() => Build(BuildOptions.None);

        // Development builds compile DEVELOPMENT_BUILD, which keeps the Verification scenarios in the Player.
        public static void WindowsDevelopment() => Build(BuildOptions.Development);

        static void Build(BuildOptions options)
        {
            var output = Argument("-buildOutput")
                ?? throw new InvalidOperationException("Pass the Player path with --output-path.");
            var scenes = EditorBuildSettings.scenes.Where(scene => scene.enabled).Select(scene => scene.path).ToArray();
            if (scenes.Length == 0)
                throw new InvalidOperationException("No enabled scenes in Build Settings.");

            var report = BuildPipeline.BuildPlayer(new BuildPlayerOptions
            {
                scenes = scenes,
                locationPathName = output,
                target = BuildTarget.StandaloneWindows64,
                targetGroup = BuildTargetGroup.Standalone,
                options = options,
            });
            var summary = report.summary;
            if (summary.result != BuildResult.Succeeded)
                throw new BuildFailedException($"Build {summary.result}: {summary.totalErrors} errors, output {output}.");
        }

        static string Argument(string name)
        {
            var args = Environment.GetCommandLineArgs();
            var index = Array.IndexOf(args, name);
            return index >= 0 && index + 1 < args.Length ? args[index + 1] : null;
        }
    }
}
