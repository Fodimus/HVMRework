using BattleArena.Composition;
using UnityEditor;
using UnityEditor.SceneManagement;

namespace BattleArena.Editor.Commands
{
    // Play in the editor starts like the Player: from the Bootstrap scene, which then opens the scene that was being
    // edited (or Campaign when Bootstrap itself was open). Turn it off with BattleArena > Play From Bootstrap to
    // enter Play directly in the open scene; the choice is stored per machine.
    [InitializeOnLoad]
    static class BootstrapPlayMode
    {
        const string MenuPath = "BattleArena/Play From Bootstrap";
        const string EnabledKey = "BattleArena.PlayFromBootstrap";

        static BootstrapPlayMode()
        {
            EditorApplication.delayCall += Apply;
            EditorApplication.playModeStateChanged += state =>
            {
                if (state != PlayModeStateChange.ExitingEditMode) return;
                Apply();
                if (Enabled && EditorSceneManager.playModeStartScene != null)
                    SessionState.SetString(GameBootstrap.EditorReturnSceneKey, EditorSceneManager.GetActiveScene().path);
                else
                    SessionState.EraseString(GameBootstrap.EditorReturnSceneKey);
            };
        }

        static bool Enabled
        {
            get => EditorPrefs.GetBool(EnabledKey, true);
            set => EditorPrefs.SetBool(EnabledKey, value);
        }

        [MenuItem(MenuPath, priority = 0)]
        static void Toggle()
        {
            Enabled = !Enabled;
            Apply();
        }

        [MenuItem(MenuPath, true)]
        static bool ToggleState()
        {
            Menu.SetChecked(MenuPath, Enabled);
            return !EditorApplication.isPlayingOrWillChangePlaymode;
        }

        static void Apply() => EditorSceneManager.playModeStartScene =
            Enabled ? AssetDatabase.LoadAssetAtPath<SceneAsset>(CompositionSetup.BootstrapScenePath) : null;
    }
}
