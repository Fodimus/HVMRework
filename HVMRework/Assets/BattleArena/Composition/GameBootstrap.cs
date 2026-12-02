using System;
using System.Threading;
using BattleArena.Infrastructure;
using BattleArena.Ports;
using Cysharp.Threading.Tasks;
using UnityEngine;
using UnityEngine.SceneManagement;
using UnityEngine.UI;
using Zenject;

namespace BattleArena.Composition
{
    // Entry scene of the game (Assets/Scenes/Bootstrap.unity, build index 0, created by ba_bootstrap_setup).
    // Its SceneContext makes Zenject create the ProjectContext and every service before any game scene runs.
    // This component then shows a loading screen, loads the heaviest asset the first screen reads at startup
    // and switches to the first game scene. A loading failure stays on screen instead of leaving a black window.
    public sealed class GameBootstrap : MonoBehaviour
    {
        public const string FirstScene = "Campaign";

        // The editor writes the scene that was open when Play was pressed (BootstrapPlayMode), so Play from any
        // scene goes through this scene and then returns to the scene being edited.
        public const string EditorReturnSceneKey = "BattleArena.Bootstrap.ReturnScene";

        private const string FightersKey = "BattleArena/Fighters";

        private IAssetProvider assets;
        private LoadingScreen screen;

        [Inject]
        internal void Construct(IAssetProvider assets) => this.assets = assets;

        private void Start() => Run(destroyCancellationToken).Forget();

        private async UniTaskVoid Run(CancellationToken token)
        {
            screen = LoadingScreen.Create(transform);
            try
            {
                screen.Show("Загрузка…", 0.05f);
                await assets.LoadAsync<FighterCatalogAsset>(FightersKey, token);
                screen.Show("Загрузка…", 0.3f);
                await LoadScene(TargetScene(), progress => screen.Show("Загрузка…", 0.3f + 0.7f * progress));
            }
            catch (OperationCanceledException)
            {
            }
            catch (Exception e)
            {
                Debug.LogException(e);
                if (screen != null) screen.Show("Не удалось загрузить игру:\n" + e.Message, 0f);
            }
        }

        // Not cancelled by this object's destruction: the scene switch itself destroys it.
        private static UniTask LoadScene(string scene, Action<float> progress)
        {
            var report = Progress.Create(progress);
#if UNITY_EDITOR
            if (scene.EndsWith(".unity", StringComparison.Ordinal) && SceneUtility.GetBuildIndexByScenePath(scene) < 0)
                return UnityEditor.SceneManagement.EditorSceneManager
                    .LoadSceneAsyncInPlayMode(scene, new LoadSceneParameters(LoadSceneMode.Single))
                    .ToUniTask(report);
#endif
            return SceneManager.LoadSceneAsync(scene, LoadSceneMode.Single).ToUniTask(report);
        }

        private string TargetScene()
        {
#if UNITY_EDITOR
            var path = UnityEditor.SessionState.GetString(EditorReturnSceneKey, "");
            UnityEditor.SessionState.EraseString(EditorReturnSceneKey);
            if (path.Length > 0 && path != gameObject.scene.path) return path;
#endif
            return FirstScene;
        }

        // A plain uGUI screen built in code, like the rest of the game's interface.
        private sealed class LoadingScreen : MonoBehaviour
        {
            private Text label;
            private RectTransform fill;

            public static LoadingScreen Create(Transform parent)
            {
                var root = new GameObject("LoadingScreen", typeof(RectTransform));
                root.transform.SetParent(parent, false);
                var canvas = root.AddComponent<Canvas>();
                canvas.renderMode = RenderMode.ScreenSpaceOverlay;
                canvas.sortingOrder = short.MaxValue;
                var scaler = root.AddComponent<CanvasScaler>();
                scaler.uiScaleMode = CanvasScaler.ScaleMode.ScaleWithScreenSize;
                scaler.referenceResolution = new Vector2(1920, 1080);
                scaler.matchWidthOrHeight = 0.5f;

                var screen = root.AddComponent<LoadingScreen>();
                Panel(root.transform, "Background", new Color(0.02f, 0.03f, 0.06f), Vector2.zero, Vector2.one, Vector2.zero, Vector2.zero);

                var labelObject = new GameObject("Label", typeof(RectTransform));
                labelObject.transform.SetParent(root.transform, false);
                Place((RectTransform)labelObject.transform, new Vector2(0.5f, 0.5f), new Vector2(0.5f, 0.5f), new Vector2(-600, 10), new Vector2(600, 210));
                screen.label = labelObject.AddComponent<Text>();
                screen.label.font = Resources.GetBuiltinResource<Font>("LegacyRuntime.ttf");
                screen.label.fontSize = 40;
                screen.label.alignment = TextAnchor.LowerCenter;
                screen.label.color = Color.white;
                screen.label.horizontalOverflow = HorizontalWrapMode.Wrap;
                screen.label.verticalOverflow = VerticalWrapMode.Overflow;

                var track = Panel(root.transform, "ProgressTrack", new Color(1f, 1f, 1f, 0.12f),
                    new Vector2(0.5f, 0.5f), new Vector2(0.5f, 0.5f), new Vector2(-400, -40), new Vector2(400, -24));
                screen.fill = Panel(track, "ProgressFill", new Color(0.95f, 0.75f, 0.3f), Vector2.zero, new Vector2(0f, 1f), Vector2.zero, Vector2.zero);
                return screen;
            }

            public void Show(string text, float progress)
            {
                label.text = text;
                fill.anchorMax = new Vector2(Mathf.Clamp01(progress), 1f);
            }

            private static RectTransform Panel(Transform parent, string name, Color color, Vector2 anchorMin, Vector2 anchorMax, Vector2 offsetMin, Vector2 offsetMax)
            {
                var panel = new GameObject(name, typeof(RectTransform));
                panel.transform.SetParent(parent, false);
                panel.AddComponent<Image>().color = color;
                var rect = (RectTransform)panel.transform;
                Place(rect, anchorMin, anchorMax, offsetMin, offsetMax);
                return rect;
            }

            private static void Place(RectTransform rect, Vector2 anchorMin, Vector2 anchorMax, Vector2 offsetMin, Vector2 offsetMax)
            {
                rect.anchorMin = anchorMin;
                rect.anchorMax = anchorMax;
                rect.offsetMin = offsetMin;
                rect.offsetMax = offsetMax;
            }
        }
    }
}
