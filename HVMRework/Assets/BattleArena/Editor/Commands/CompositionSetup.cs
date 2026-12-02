using System.IO;
using System.Linq;
using BattleArena.Composition;
using Unity.Pipeline.Commands;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using Zenject;

namespace BattleArena.Editor.Commands
{
    // Creates the Zenject composition the game runs in. Idempotent: running it again changes nothing.
    static class CompositionSetup
    {
        public const string ProjectContextPath = "Assets/BattleArena/Composition/Resources/ProjectContext.prefab";
        public const string CampaignScenePath = "Assets/Scenes/Campaign.unity";
        public const string BootstrapScenePath = "Assets/Scenes/Bootstrap.unity";

        // Build order: the Bootstrap entry scene first, then the game scenes it loads.
        public static readonly string[] BuildScenes = { BootstrapScenePath, CampaignScenePath };

        [CliCommand("ba_scene_setup", "Create the ProjectContext prefab with ProjectInstaller and add a SceneContext to the Campaign scene. Not undoable via Ctrl+Z.")]
        internal static ExitCode SceneSetup(CommandContext cmd)
        {
            bool prefabChanged = EnsureProjectContext();
            bool sceneChanged = EnsureSceneContext();
            cmd.Result.Write(new { projectContext = ProjectContextPath, prefabChanged, scene = CampaignScenePath, sceneChanged });
            return ExitCode.Success;
        }

        [CliCommand("ba_bootstrap_setup", "Create the Bootstrap entry scene (SceneContext, camera, GameBootstrap) and put it first in the build scene list before Campaign. Idempotent. Not undoable via Ctrl+Z.")]
        internal static ExitCode BootstrapSetup(CommandContext cmd)
        {
            bool prefabChanged = EnsureProjectContext();
            bool sceneCreated = EnsureBootstrapScene();
            var scenes = BuildScenes.Select(path => new EditorBuildSettingsScene(path, true)).ToArray();
            // The global list, not EditorBuildSettings.scenes: with a build profile active that property is the
            // profile's own list. The Windows profiles get the same scenes from ba_build_profiles.
            bool buildListChanged = !EditorBuildSettings.globalScenes.Select(s => s.path).SequenceEqual(BuildScenes)
                                    || EditorBuildSettings.globalScenes.Any(s => !s.enabled);
            if (buildListChanged)
            {
                EditorBuildSettings.globalScenes = scenes;
                AssetDatabase.SaveAssets();
            }
            cmd.Result.Write(new { scene = BootstrapScenePath, sceneCreated, prefabChanged, buildListChanged, buildScenes = BuildScenes });
            return ExitCode.Success;
        }

        static bool EnsureBootstrapScene()
        {
            if (AssetDatabase.LoadAssetAtPath<SceneAsset>(BootstrapScenePath) != null) return false;
            var scene = EditorSceneManager.NewScene(NewSceneSetup.EmptyScene, NewSceneMode.Single);

            var context = new GameObject("SceneContext");
            context.AddComponent<SceneContext>();

            var camera = new GameObject("Camera");
            camera.tag = "MainCamera";
            var lens = camera.AddComponent<Camera>();
            lens.clearFlags = CameraClearFlags.SolidColor;
            lens.backgroundColor = new Color(0.02f, 0.03f, 0.06f);
            lens.orthographic = true;
            camera.AddComponent<AudioListener>();

            new GameObject("Bootstrap").AddComponent<GameBootstrap>();

            Directory.CreateDirectory(Path.GetDirectoryName(BootstrapScenePath));
            return EditorSceneManager.SaveScene(scene, BootstrapScenePath);
        }

        static bool EnsureProjectContext()
        {
            var existing = AssetDatabase.LoadAssetAtPath<GameObject>(ProjectContextPath);
            if (existing != null && existing.GetComponent<ProjectContext>() is ProjectContext context
                && context.Installers.OfType<ProjectInstaller>().Any())
                return false;

            Directory.CreateDirectory(Path.GetDirectoryName(ProjectContextPath));
            var root = new GameObject("ProjectContext");
            try
            {
                var installer = root.AddComponent<ProjectInstaller>();
                root.AddComponent<ProjectContext>().Installers = new MonoInstaller[] { installer };
                PrefabUtility.SaveAsPrefabAsset(root, ProjectContextPath);
            }
            finally
            {
                Object.DestroyImmediate(root);
            }
            return true;
        }

        static bool EnsureSceneContext()
        {
            var scene = EditorSceneManager.OpenScene(CampaignScenePath, OpenSceneMode.Single);
            if (scene.GetRootGameObjects().Any(root => root.GetComponent<SceneContext>() != null)) return false;
            var host = new GameObject("SceneContext");
            host.AddComponent<SceneContext>();
            host.transform.SetAsFirstSibling();
            EditorSceneManager.MarkSceneDirty(scene);
            return EditorSceneManager.SaveScene(scene);
        }
    }
}
