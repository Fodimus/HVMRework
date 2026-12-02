using System;
using System.IO;
using System.Linq;
using System.Reflection;
using Unity.Pipeline.Commands;
using UnityEditor;
using UnityEditor.AddressableAssets;
using UnityEditor.AddressableAssets.Settings;
using UnityEditor.Build.Profile;

namespace BattleArena.Editor.Builds
{
    // The Windows build profiles used by `unity build HVMRework --profile "Windows Release"|"Windows Development"`.
    // Unity 6 creates a profile's platform settings only through internal API, and `unity build --create-profile` in
    // batch mode leaves them empty (stage 0 decision log), so this command creates both profiles through that API and
    // checks the result. Addressables content is built with the Player, so a profile build is complete on its own.
    public static class BuildProfiles
    {
        public const string Folder = "Assets/Settings/Build Profiles";
        public const string ReleaseName = "Windows Release";
        public const string DevelopmentName = "Windows Development";

        public static string PathOf(string name) => Folder + "/" + name + ".asset";

        [CliCommand("ba_build_profiles", "Create or update the Windows Release and Windows Development build profiles (Assets/Settings/Build Profiles) with the Bootstrap and Campaign scenes, build Addressables content with the Player and use IL2CPP for Windows. Not undoable via Ctrl+Z.")]
        internal static ExitCode Create(CommandContext cmd)
        {
            try
            {
                if (!AssetDatabase.IsValidFolder("Assets/Settings")) AssetDatabase.CreateFolder("Assets", "Settings");
                if (!AssetDatabase.IsValidFolder(Folder)) AssetDatabase.CreateFolder("Assets/Settings", "Build Profiles");
                var release = Ensure(ReleaseName, development: false);
                var development = Ensure(DevelopmentName, development: true);

                var settings = AddressableAssetSettingsDefaultObject.Settings
                    ?? throw new InvalidOperationException("Addressables settings are missing: run ba_addressables_assign.");
                if (settings.BuildAddressablesWithPlayerBuild != AddressableAssetSettings.PlayerBuildOption.BuildWithPlayer)
                {
                    settings.BuildAddressablesWithPlayerBuild = AddressableAssetSettings.PlayerBuildOption.BuildWithPlayer;
                    EditorUtility.SetDirty(settings);
                }
                // IL2CPP: no JIT and no Mono metadata at run time. With Mono the Player stayed about 33 MB above the
                // Resources baseline, most of it outside Unity's allocators (final measurement, decision log).
                var standalone = UnityEditor.Build.NamedBuildTarget.Standalone;
                PlayerSettings.SetScriptingBackend(standalone, ScriptingImplementation.IL2CPP);
                PlayerSettings.SetManagedStrippingLevel(standalone, ManagedStrippingLevel.Medium);
                PlayerSettings.SetIl2CppCodeGeneration(standalone, UnityEditor.Build.Il2CppCodeGeneration.OptimizeSize);
                AssetDatabase.SaveAssets();
                cmd.Result.Write(new
                {
                    scriptingBackend = PlayerSettings.GetScriptingBackend(standalone).ToString(),
                    stripping = PlayerSettings.GetManagedStrippingLevel(standalone).ToString(),
                    codeGeneration = PlayerSettings.GetIl2CppCodeGeneration(standalone).ToString(),
                    profiles = new[] { Describe(release), Describe(development) },
                    addressablesWithPlayer = settings.BuildAddressablesWithPlayerBuild.ToString(),
                });
                return ExitCode.Success;
            }
            catch (Exception e)
            {
                cmd.Log.Error(e.ToString());
                return ExitCode.Failed;
            }
        }

        public static BuildProfile Load(string name) => AssetDatabase.LoadAssetAtPath<BuildProfile>(PathOf(name))
            ?? throw new InvalidOperationException($"Build profile {PathOf(name)} is missing: run ba_build_profiles.");

        public static bool IsDevelopment(BuildProfile profile) => (bool)DevelopmentProperty(PlatformSettings(profile)).GetValue(PlatformSettings(profile));

        static BuildProfile Ensure(string name, bool development)
        {
            var path = PathOf(name);
            var profile = AssetDatabase.LoadAssetAtPath<BuildProfile>(path);
            if (profile == null)
            {
                var create = typeof(BuildProfile).GetMethod("CreateInstance", BindingFlags.NonPublic | BindingFlags.Static, null,
                                 new[] { typeof(BuildTarget), typeof(StandaloneBuildSubtarget) }, null)
                             ?? throw new MissingMethodException("BuildProfile.CreateInstance(BuildTarget, StandaloneBuildSubtarget)");
                profile = (BuildProfile)create.Invoke(null, new object[] { BuildTarget.StandaloneWindows64, StandaloneBuildSubtarget.Player });
                AssetDatabase.CreateAsset(profile, path);
            }
            if (PlatformSettings(profile) == null)
                typeof(BuildProfile).GetMethod("TryCreatePlatformSettings", BindingFlags.NonPublic | BindingFlags.Instance)?.Invoke(profile, null);
            var platform = PlatformSettings(profile)
                           ?? throw new InvalidOperationException($"{path}: Unity created no Windows platform settings.");
            DevelopmentProperty(platform).SetValue(platform, development);
            Set(profile, "overrideGlobalScenes", true);
            Set(profile, "scenes", BattleArena.Editor.Commands.CompositionSetup.BuildScenes.Select(scene => new EditorBuildSettingsScene(scene, true)).ToArray());
            if (platform is UnityEngine.Object platformAsset) EditorUtility.SetDirty(platformAsset);
            EditorUtility.SetDirty(profile);
            return profile;
        }

        // Sets a property whose setter is internal in some Unity 6 versions.
        static void Set(BuildProfile profile, string property, object value) =>
            (typeof(BuildProfile).GetProperty(property, BindingFlags.NonPublic | BindingFlags.Public | BindingFlags.Instance)
             ?? throw new MissingMemberException(nameof(BuildProfile), property))
            .SetValue(profile, value);

        static object PlatformSettings(BuildProfile profile) =>
            typeof(BuildProfile).GetProperty("platformBuildProfile", BindingFlags.NonPublic | BindingFlags.Public | BindingFlags.Instance)
                ?.GetValue(profile);

        static PropertyInfo DevelopmentProperty(object platform) =>
            platform.GetType().GetProperty("development", BindingFlags.NonPublic | BindingFlags.Public | BindingFlags.Instance)
            ?? throw new MissingMemberException(platform.GetType().Name, "development");

        static object Describe(BuildProfile profile) => new
        {
            path = AssetDatabase.GetAssetPath(profile),
            target = typeof(BuildProfile).GetProperty("buildTarget", BindingFlags.NonPublic | BindingFlags.Public | BindingFlags.Instance)?.GetValue(profile)?.ToString(),
            development = IsDevelopment(profile),
            scenes = profile.scenes.Where(s => s.enabled).Select(s => s.path).ToArray(),
            platformSettings = PlatformSettings(profile).GetType().Name,
        };
    }
}
