using System;
using System.Collections;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        static RectTransform OriginOf(RectTransform layer)
        {
            var origin = layer ? layer.Find("WindowOrigin") : null;
            return origin && origin.childCount > 0 ? (RectTransform)origin.GetChild(0) : null;
        }

        bool HasWindow(string route)
        {
            for (var layer = screen; layer; layer = OriginOf(layer))
                if (layer.name == route) return true;
            return false;
        }

        // Refreshing a tab discards its previous controls. Closing a child rebuilds
        // the parent with the latest profile and retains the original map behind it.
        void OpenOverScreen(string route)
        {
            var retained = screen;
            for (var layer = screen; layer; layer = OriginOf(layer))
            {
                if (layer.name != route) continue;
                retained = OriginOf(layer);
                break;
            }
            if (retained)
            {
                if (retained == screen) screen = null;
                else retained.SetParent(canvasRect, false);
            }
            Open(route);
            if (!retained) return;
            var originRoot = Area(screen, "WindowOrigin", 0, 0, Width, Height);
            var group = originRoot.gameObject.AddComponent<CanvasGroup>();
            group.interactable = group.blocksRaycasts = false;
            retained.SetParent(originRoot, false);
            retained.localScale = Vector3.one;
        }

        RectTransform OpenGameWindow(string route, string frame, float w, float h, Action close, string hideParent = null, bool showClose = true)
        {
            bool opening = !HasWindow(route);
            if (hideParent != null && screen && screen.name == hideParent)
            {
                screen.Find("Window")?.gameObject.SetActive(false);
                screen.Find("ModalShade")?.gameObject.SetActive(false);
            }
            OpenOverScreen(route);
            var shade = Box(screen, "ModalShade", 0, 0, Width, Height, new Color(0, 0, 0, .73f));
            ActionOn(shade, close, true).transition = Selectable.Transition.None;
            var panel = Area(screen, "Window", (Width - w * EpisodeScale) / 2,
                (Height - h * EpisodeScale) / 2, w, h);
            panel.localScale = new Vector3(EpisodeScale, EpisodeScale, 1);
            WindowArt(panel, frame, 0, 0, w, h).raycastTarget = true;
            if (showClose)
            {
                var face = EpisodeArt(panel, "CloseButton", w - 29, 4, 25, 26);
                EpisodeArt(panel, "Cross", w - 24, 8, 15, 16);
                EpisodeClick(panel, "Back", w - 29, 4, 25, 26, close, face: face);
            }
            if (opening) StartCoroutine(RevealWindow(panel.gameObject.AddComponent<CanvasGroup>(), shade));
            return panel;
        }

        IEnumerator RevealWindow(CanvasGroup panel, Graphic shade)
        {
            const float duration = .32f;
            float start = Time.unscaledTime;
            var targetShade = shade.color;
            while (panel && shade)
            {
                float time = Mathf.Clamp01((Time.unscaledTime - start) / duration);
                float remaining = 1 - time;
                panel.alpha = 1 - remaining * remaining * remaining;
                shade.color = new Color(targetShade.r, targetShade.g, targetShade.b, targetShade.a * panel.alpha);
                if (time >= 1) yield break;
                yield return null;
            }
        }

        RawImage WindowArt(RectTransform parent, string asset, float x, float y, float w, float h)
            => Picture(parent, asset, x, y, w, h, Art("Windows/" + asset));

        Button WindowButton(RectTransform parent, string id, string caption, string asset,
            float x, float y, float w, float h, Action action, bool enabled = true)
        {
            var face = WindowArt(parent, asset, x, y, w, h);
            if (!enabled) face.color = new Color(.55f,.55f,.55f);
            EpisodeModalText(parent, id + "Label", caption, x+1, y, w-2, h-1, 11);
            return EpisodeClick(parent, id, x, y, w, h, action, enabled, face);
        }
    }
}
