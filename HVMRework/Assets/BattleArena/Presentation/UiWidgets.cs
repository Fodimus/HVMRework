using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;
using BattleArena.Ports;

namespace BattleArena.Presentation
{
    internal sealed class UiWidgets
    {

        readonly CampaignCanvas core;
        internal UiWidgets(CampaignCanvas core) => this.core = core;
        internal static RectTransform Area(RectTransform parent, string name, float x, float y, float w, float h)
        {
            var rect = (RectTransform)new GameObject(name, typeof(RectTransform)).transform;
            rect.SetParent(parent, false);
            rect.pivot = rect.anchorMin = rect.anchorMax = new Vector2(0, 1);
            rect.anchoredPosition = new Vector2(x, -y);
            rect.sizeDelta = new Vector2(w, h);
            return rect;
        }
        internal static void Stretch(RectTransform r)
        {
            r.anchorMin = Vector2.zero;
            r.anchorMax = Vector2.one;
            r.offsetMin = r.offsetMax = Vector2.zero;
        }
        internal static Image Box(RectTransform p, string name, float x, float y, float w, float h, Color color)
        {
            var pic = Area(p, name, x, y, w, h).gameObject.AddComponent<Image>();
            pic.color = color;
            pic.raycastTarget = false;
            return pic;
        }
        internal static RawImage Picture(RectTransform p, string name, float x, float y, float w, float h,
            Texture2D texture, bool cover = false)
        {
            var pic = Area(p, name, x, y, w, h).gameObject.AddComponent<RawImage>();
            pic.texture = texture;
            pic.raycastTarget = false;
            pic.enabled = texture != null;
            if (texture && cover)
            {
                float ratio = w / h, source = (float)texture.width / texture.height;
                float ux = Mathf.Min(1, ratio / source), uy = Mathf.Min(1, source / ratio);
                pic.uvRect = new Rect((1 - ux) / 2, (1 - uy) / 2, ux, uy);
            }
            return pic;
        }
        internal Text Label(RectTransform p, string name, string caption, float x, float y, float w, float h,
            int size, Color color, TextAnchor align = TextAnchor.MiddleLeft, bool bold = false)
        {
            var text = Area(p, name, x, y, w, h).gameObject.AddComponent<Text>();
            text.font = core.font;
            text.fontSize = size;
            text.fontStyle = bold ? FontStyle.Bold : FontStyle.Normal;
            text.color = color;
            text.alignment = align;
            text.raycastTarget = false;
            text.supportRichText = false;
            text.resizeTextForBestFit = true;
            text.resizeTextMaxSize = size;
            text.resizeTextMinSize = Mathf.Max(12, Mathf.RoundToInt(size * .72f));
            text.text = caption ?? string.Empty;
            return text;
        }
        internal static Button ActionOn(Image target, Action action, bool enabled)
        {
            target.raycastTarget = true;
            var button = target.gameObject.AddComponent<Button>();
            button.targetGraphic = target;
            var tint = button.colors;
            tint.normalColor = Color.white;
            tint.highlightedColor = new Color(1.13f,1.13f,1.13f);
            tint.selectedColor = new Color(1.1f,1.08f,.94f);
            tint.pressedColor = new Color(.8f,.82f,.8f);
            tint.disabledColor = new Color(.65f,.68f,.68f);
            button.colors = tint;
            button.interactable = enabled;
            if (action != null) button.onClick.AddListener(() => action());
            return button;
        }
        internal Button ActionButton(RectTransform p, string name, string text, float x, float y,
            float w, float h, Action action, bool enabled = true, bool primary = false)
        {
            var outer = Box(p, name, x, y, w, h, primary ? CampaignCanvas.Brass : CampaignCanvas.PanelLight);
            var face = Box(outer.rectTransform, "Face", 2, 2, w - 4, h - 4, primary ? new Color32(235, 187, 100, 255) : CampaignCanvas.Navy);
            Label(face.rectTransform, "Label", text, 5, 0, w - 14, h - 4, primary ? 25 : 20,
                primary ? CampaignCanvas.Navy : CampaignCanvas.Paper, TextAnchor.MiddleCenter, true);
            return ActionOn(face, action, enabled);
        }
        internal void TopBar(string heading, string profile, bool back)
        {
            var bar = Box(core.screen, "TopBar", 0, 0, CampaignCanvas.Width, 86, CampaignCanvas.Navy).rectTransform;
            Box(bar, "Edge", 0, 83, CampaignCanvas.Width, 3, CampaignCanvas.Brass);
            if (back) ActionButton(bar, "Back", "Назад", 28, 18, 108, 48, () => core.BackRequested?.Invoke());
            Label(bar, "Heading", heading, back ? 162 : 46, 6, 720, 73, 37, CampaignCanvas.Paper, TextAnchor.MiddleLeft, true);
            Label(bar, "Profile", profile, 896, 13, 497, 59, 21, CampaignCanvas.Gold, TextAnchor.MiddleRight, true);
        }
        internal ScrollRect Scroll(RectTransform p, string name, float x,float y,float w,float h, float contentHeight)
        {
            var root = Area(p, name, x, y, w, h);
            var scroller = root.gameObject.AddComponent<ScrollRect>();
            var viewport = Box(root, "Viewport", 0, 0, w, h, Color.clear);
            viewport.raycastTarget = true;
            viewport.gameObject.AddComponent<RectMask2D>();
            var content = Area(viewport.rectTransform, "Content", 0, 0, w, Mathf.Max(h, contentHeight));
            scroller.viewport = viewport.rectTransform;
            scroller.content = content;
            scroller.horizontal = false;
            scroller.vertical = true;
            scroller.scrollSensitivity = 31;
            scroller.movementType = ScrollRect.MovementType.Clamped;
            return scroller;
        }
        internal RawImage Portrait(RectTransform p, float x, float y, float size, Texture2D texture)
        {
            var mask = Picture(p, "PortraitMask", x,y,size,size, core.Art("Interface/PortraitMask"));
            mask.gameObject.AddComponent<Mask>().showMaskGraphic = false;
            var photo = Picture(mask.rectTransform, "Portrait", 0,0,size,size, texture ?? core.Art("Interface/Enemy"), true);
            Picture(p, "PortraitFrame", x,y,size,size, core.Art("Interface/PortraitFrame"));
            return photo;
        }
    }
}
