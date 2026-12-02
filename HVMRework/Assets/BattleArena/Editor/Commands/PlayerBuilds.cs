using System;
using UnityEditor;
using UnityEditor.Build;
using UnityEditor.Build.Profile;
using UnityEditor.Build.Reporting;

namespace BattleArena.Editor.Builds
{
    // Windows Player builds. The build profiles (ba_build_profiles) are the source of truth:
    //   unity build HVMRework --profile "Windows Release" --output-path Builds/BattleArena-Windows-x64/BattleArena.exe
    //   unity build HVMRework --profile "Windows Development" --output-path Builds/BattleArena-Dev-x64/BattleArena.exe
    // These methods build the same profiles for callers that use --execute-method; Addressables content is built with
    // the Player (BuildAddressablesWithPlayerBuild). The CLI passes --output-path as -buildOutput.
    public static class PlayerBuilds
    {
        public static void WindowsRelease() => Build(BuildProfiles.ReleaseName);

        // Development builds compile DEVELOPMENT_BUILD, which keeps the Verification scenarios in the Player.
        public static void WindowsDevelopment() => Build(BuildProfiles.DevelopmentName);

        static void Build(string profileName)
        {
            var output = Argument("-buildOutput")
                ?? throw new InvalidOperationException("Pass the Player path with --output-path.");
            var report = BuildPipeline.BuildPlayer(new BuildPlayerWithProfileOptions
            {
                buildProfile = BuildProfiles.Load(profileName),
                locationPathName = output,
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
