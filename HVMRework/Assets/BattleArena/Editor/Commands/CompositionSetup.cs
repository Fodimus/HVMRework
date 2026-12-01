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

        [CliCommand("ba_scene_setup", "Create the ProjectContext prefab with ProjectInstaller and add a SceneContext to the Campaign scene. Not undoable via Ctrl+Z.")]
        internal static ExitCode SceneSetup(CommandContext cmd)
        {
            bool prefabChanged = EnsureProjectContext();
            bool sceneChanged = EnsureSceneContext();
            cmd.Result.Write(new { projectContext = ProjectContextPath, prefabChanged, scene = CampaignScenePath, sceneChanged });
            return ExitCode.Success;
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
