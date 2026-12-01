using DG.Tweening;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation.Core
{
    // The shared window animations. A window fades in with its shade over RevealSeconds on an ease-out-cubic curve,
    // measured from the web client's recording of the first episode (about eight frames at 25 fps).
    public static class WindowTransitions
    {
        public const float RevealSeconds = .32f;

        // Fades the panel from transparent to opaque and the shade from clear to its current colour. Runs on unscaled
        // time and is killed with the panel's GameObject.
        public static Tween Reveal(CanvasGroup panel, Graphic shade)
        {
            var target = shade.color;
            panel.alpha = 0;
            shade.color = new Color(target.r, target.g, target.b, 0);
            return DOTween.To(() => panel.alpha, alpha =>
                {
                    panel.alpha = alpha;
                    if (shade) shade.color = new Color(target.r, target.g, target.b, target.a * alpha);
                }, 1f, RevealSeconds)
                .SetEase(Ease.OutCubic)
                .SetUpdate(true)
                .SetLink(panel.gameObject);
        }

        // The reveal curve: the share of the final opacity reached after the given share of RevealSeconds.
        public static float RevealProgress(float elapsedShare) => DOVirtual.EasedValue(0f, 1f, Mathf.Clamp01(elapsedShare), Ease.OutCubic);
    }
}
