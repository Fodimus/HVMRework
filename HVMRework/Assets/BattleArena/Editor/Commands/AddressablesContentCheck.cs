using System.IO;
using UnityEditor;
using UnityEditor.Build;
using UnityEditor.Build.Reporting;

namespace BattleArena.Editor.Builds
{
    // Fails a Windows Player build that ships without Addressables content. Addressables only logs
    // "Failed to build Addressables content, content not included in Player Build" and lets the Player build
    // report Succeeded; such a Player stops at startup with "The game configuration manifest is missing".
    sealed class AddressablesContentCheck : IPostprocessBuildWithReport
    {
        public int callbackOrder => int.MaxValue;

        public void OnPostprocessBuild(BuildReport report)
        {
            var target = report.summary.platform;
            if (target != BuildTarget.StandaloneWindows64 && target != BuildTarget.StandaloneWindows)
                return;
            var exe = report.summary.outputPath;
            var settings = Path.Combine(Path.GetDirectoryName(exe) ?? "", Path.GetFileNameWithoutExtension(exe) + "_Data",
                "StreamingAssets", "aa", "settings.json");
            if (!File.Exists(settings))
                throw new BuildFailedException(
                    "Addressables content is missing from the Player (" + settings + "). Look for \"Addressable content build failure\" "
                    + "in the Console. An image that is a short text file usually means Git LFS files were not pulled: run git lfs pull.");
        }
    }
}
