using System.Collections;
using System.Threading;
using BattleArena.Presentation;
using BattleArena.Presentation.Core;
using BattleArena.Testing;
using Cysharp.Threading.Tasks;
using DG.Tweening;
using NUnit.Framework;
using UnityEngine;
using UnityEngine.TestTools;
using UnityEngine.UI;

namespace BattleArena.Tests.PlayMode
{
    // Interface timing and the canvas in Play mode, where the player loop, DOTween and uGUI actually run.
    public sealed class PresentationPlayModeTests
    {
        [UnityTest]
        public IEnumerator FramesResumeOnTheNextFrame() => UniTask.ToCoroutine(async () =>
        {
            int frame = Time.frameCount;
            await Frames.Next(CancellationToken.None);
            Assert.AreEqual(frame + 1, Time.frameCount);
        });

        [UnityTest]
        public IEnumerator RealtimeWaitLastsAtLeastItsDuration() => UniTask.ToCoroutine(async () =>
        {
            float start = Time.realtimeSinceStartup;
            await Frames.Realtime(.2f, CancellationToken.None);
            Assert.GreaterOrEqual(Time.realtimeSinceStartup - start, .19f);
        });

        [UnityTest]
        public IEnumerator CancelledWaitsStop() => UniTask.ToCoroutine(async () =>
        {
            using var cancel = new CancellationTokenSource();
            cancel.Cancel();
            bool stopped = false;
            try { await Frames.Next(cancel.Token); }
            catch (System.OperationCanceledException) { stopped = true; }
            Assert.IsTrue(stopped);
        });

        [UnityTest]
        public IEnumerator WindowRevealTakesTheReferenceDuration()
        {
            var host = new GameObject("Window", typeof(RectTransform), typeof(CanvasGroup));
            var shade = new GameObject("Shade", typeof(RectTransform), typeof(Image)).GetComponent<Image>();
            try
            {
                var panel = host.GetComponent<CanvasGroup>();
                float start = Time.unscaledTime;
                var tween = WindowTransitions.Reveal(panel, shade);
                yield return tween.WaitForCompletion();
                Assert.AreEqual(WindowTransitions.RevealSeconds, Time.unscaledTime - start, .1f);
                Assert.AreEqual(1f, panel.alpha, 1e-3f);
            }
            finally
            {
                Object.Destroy(host);
                Object.Destroy(shade.gameObject);
            }
        }

        [UnityTest]
        public IEnumerator TheCanvasBuildsAScreenWithWidgets()
        {
            var assets = new InMemoryAssetProvider();
            var previous = BattleArena.Ports.GameAssets.Provider;
            BattleArena.Ports.GameAssets.Provider = assets;
            var host = new GameObject("Canvas host");
            try
            {
                var canvas = host.AddComponent<CampaignCanvas>();
                yield return null;
                canvas.Open("PlayModeCheck");
                var label = canvas.UiWidgets.Label(canvas.screen, "Title", "Проверка", 10, 10, 300, 40, 24, Color.white);
                yield return null;
                Assert.AreEqual("PlayModeCheck", canvas.screenType);
                Assert.AreEqual("Проверка", label.text);
                Assert.IsNotNull(canvas.GetComponentInChildren<Canvas>());
            }
            finally
            {
                Object.Destroy(host);
                BattleArena.Ports.GameAssets.Provider = previous;
            }
        }
    }
}
