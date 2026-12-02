using System;
using System.Collections;
using BattleArena.Presentation.Core;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    internal sealed class GameWindowsPart
    {

        readonly CampaignCanvas core;
        internal GameWindowsPart(CampaignCanvas core) => this.core = core;
        internal         static RectTransform OriginOf(RectTransform layer)
        {
            var origin = layer ? layer.Find("WindowOrigin") : null;
            return origin && origin.childCount > 0 ? (RectTransform)origin.GetChild(0) : null;
        }

        internal bool HasWindow(string route)
        {
            for (var layer = core.screen; layer; layer = OriginOf(layer))
                if (layer.name == route) return true;
            return false;
        }

        // Refreshing a tab discards its previous controls. Closing a child rebuilds
        // the parent with the latest profile and retains the original map behind it.
        internal void OpenOverScreen(string route)
        {
            var retained = core.screen;
            for (var layer = core.screen; layer; layer = OriginOf(layer))
            {
                if (layer.name != route) continue;
                retained = OriginOf(layer);
                break;
            }
            if (retained)
            {
                if (retained == core.screen) core.screen = null;
                else retained.SetParent(core.canvasRect, false);
            }
            core.Open(route);
            if (!retained) return;
            var originRoot = UiWidgets.Area(core.screen, "WindowOrigin", 0, 0, CampaignCanvas.Width, CampaignCanvas.Height);
            var group = originRoot.gameObject.AddComponent<CanvasGroup>();
            group.interactable = group.blocksRaycasts = false;
            retained.SetParent(originRoot, false);
            retained.localScale = Vector3.one;
        }

        internal RectTransform OpenGameWindow(string route, string frame, float w, float h, Action close, string hideParent = null, bool showClose = true)
        {
            bool opening = !HasWindow(route);
            if (hideParent != null && core.screen && core.screen.name == hideParent)
            {
                core.screen.Find("Window")?.gameObject.SetActive(false);
                core.screen.Find("ModalShade")?.gameObject.SetActive(false);
            }
            OpenOverScreen(route);
            var shade = UiWidgets.Box(core.screen, "ModalShade", 0, 0, CampaignCanvas.Width, CampaignCanvas.Height, new Color(0, 0, 0, .73f));
            UiWidgets.ActionOn(shade, close, true).transition = Selectable.Transition.None;
            var panel = UiWidgets.Area(core.screen, "Window", (CampaignCanvas.Width - w * FirstEpisodePart.EpisodeScale) / 2,
                (CampaignCanvas.Height - h * FirstEpisodePart.EpisodeScale) / 2, w, h);
            panel.localScale = new Vector3(FirstEpisodePart.EpisodeScale, FirstEpisodePart.EpisodeScale, 1);
            WindowArt(panel, frame, 0, 0, w, h).raycastTarget = true;
            if (showClose)
            {
                var face = core.FirstEpisodePart.EpisodeArt(panel, "CloseButton", w - 29, 4, 25, 26);
                core.FirstEpisodePart.EpisodeArt(panel, "Cross", w - 24, 8, 15, 16);
                core.FirstEpisodePart.EpisodeClick(panel, "Back", w - 29, 4, 25, 26, close, face: face);
            }
            if (opening) WindowTransitions.Reveal(panel.gameObject.AddComponent<CanvasGroup>(), shade);
            return panel;
        }

        internal RawImage WindowArt(RectTransform parent, string asset, float x, float y, float w, float h)
            => UiWidgets.Picture(parent, asset, x, y, w, h, core.Art("Windows/" + asset));

        internal Button WindowButton(RectTransform parent, string id, string caption, string asset,
            float x, float y, float w, float h, Action action, bool enabled = true)
        {
            var face = WindowArt(parent, asset, x, y, w, h);
            if (!enabled) face.color = new Color(.55f,.55f,.55f);
            core.FirstEpisodePart.EpisodeModalText(parent, id + "Label", caption, x+1, y, w-2, h-1, 11);
            return core.FirstEpisodePart.EpisodeClick(parent, id, x, y, w, h, action, enabled, face);
        }
    }
}
