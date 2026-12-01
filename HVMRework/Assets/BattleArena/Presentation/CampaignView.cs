using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;
using BattleArena.Ports;

namespace BattleArena.Presentation
{
    [DisallowMultipleComponent]
    public sealed partial class CampaignView : MonoBehaviour
    {
        public event Action<int> StageSelected, FighterToggled, UltimateRequested;
        public event Action BackRequested, FightRequested, ContinueRequested, RetryRequested;

        private const float Width = 1440, Height = 810;
        private static readonly Color Navy = new Color32(14, 25, 38, 255);
        private static readonly Color Panel = new Color32(24, 40, 53, 247);
        private static readonly Color PanelLight = new Color32(41, 60, 72, 255);
        private static readonly Color Brass = new Color32(177, 135, 73, 255);
        private static readonly Color Gold = new Color32(252, 211, 126, 255);
        private static readonly Color Paper = new Color32(246, 239, 219, 255);
        private static readonly Color Muted = new Color32(186, 203, 204, 255);
        private static readonly Color Teal = new Color32(34, 111, 103, 255);
        private static readonly Color HealthGreen = new Color32(84, 201, 123, 255);
        private static readonly Color HealthRed = new Color32(229, 108, 89, 255);
        private static readonly Color EnergyBlue = new Color32(70, 183, 239, 255);

        private readonly Dictionary<string, Texture2D> art = new Dictionary<string, Texture2D>();
        private Font font;
        private Canvas uiCanvas;
        private RectTransform canvasRect, screen;
        private string screenType;
        private GameObject ownedEventSystem;

        private void Awake() => EnsureCanvas();

        private void EnsureCanvas()
        {
            if (uiCanvas != null) return;
            var host = new GameObject("CampaignCanvas", typeof(RectTransform), typeof(Canvas),
                typeof(CanvasScaler), typeof(GraphicRaycaster));
            host.transform.SetParent(transform, false);
            uiCanvas = host.GetComponent<Canvas>();
            uiCanvas.renderMode = RenderMode.ScreenSpaceOverlay;
            uiCanvas.sortingOrder = 20;
            var scaler = host.GetComponent<CanvasScaler>();
            scaler.uiScaleMode = CanvasScaler.ScaleMode.ScaleWithScreenSize;
            scaler.referenceResolution = new Vector2(Width, Height);
            scaler.matchWidthOrHeight = .5f;
            canvasRect = (RectTransform)host.transform;
            var backdrop = Box(canvasRect, "Letterbox", 0, 0, Width, Height, Navy);
            Stretch(backdrop.rectTransform);
            font = Resources.GetBuiltinResource<Font>("LegacyRuntime.ttf");
            if (FindAnyObjectByType<EventSystem>() != null) return;
            ownedEventSystem = new GameObject("CampaignEventSystem", typeof(EventSystem));
#if ENABLE_INPUT_SYSTEM
            ownedEventSystem.AddComponent<UnityEngine.InputSystem.UI.InputSystemUIInputModule>();
#else
            ownedEventSystem.AddComponent<StandaloneInputModule>();
#endif
        }

        private void OnDestroy()
        {
            if (dialogPanelSprite) Destroy(dialogPanelSprite);
            if (episodeFocus) Destroy(episodeFocus);
            windowFigures.Clear();
            castPreview = null;
            ReleaseUnusedFigureSheets(true);
            ReleaseField();
            if (ownedEventSystem) Destroy(ownedEventSystem);
        }

        private void LateUpdate()
        {
            FitScreen();
            if (dialogTitle) LayoutStoryLine();
            if (screenType == "SecretBook" && bookSurface) LayoutSecretBook();
        }

        private void FitScreen()
        {
            if (!screen || !canvasRect) return;
            var bounds = canvasRect.rect.size;
            bool wideBattle = screenType == "Battle" && episodeHud && bounds.x > 0 && bounds.y > 0;
            float virtualHeight = wideBattle ? Mathf.Clamp(Width * bounds.y / bounds.x, 540, 930) : Height;
            if (!Mathf.Approximately(screen.sizeDelta.y, virtualHeight))
                screen.SetSizeWithCurrentAnchors(RectTransform.Axis.Vertical, virtualHeight);
            float scale = Mathf.Min(bounds.x / Width, bounds.y / virtualHeight);
            if (scale > 0) screen.localScale = Vector3.one * scale;
        }

        private void Open(string name)
        {
            CloseMissionHint();
            EnsureCanvas();
            if (dialogTitle) CloseEpisodeModal();
            CloseCastPreview();
            if (screen)
            {
                screen.gameObject.SetActive(false);
                Destroy(screen.gameObject);
            }
            screenType = name;
            screen = Area(canvasRect, name, 0, 0, Width, Height);
            screen.anchorMin = screen.anchorMax = screen.pivot = new Vector2(.5f, .5f);
            screen.anchoredPosition = Vector2.zero;
            FitScreen();
        }

        private Texture2D Art(string path)
        {
            if (!art.TryGetValue(path, out Texture2D texture))
            {
                texture = GameAssets.Load<Texture2D>("BattleArena/Presentation/" + path);
                art[path] = texture;
            }
            return texture;
        }

        private static RectTransform Area(RectTransform parent, string name, float x, float y, float w, float h)
        {
            var rect = (RectTransform)new GameObject(name, typeof(RectTransform)).transform;
            rect.SetParent(parent, false);
            rect.pivot = rect.anchorMin = rect.anchorMax = new Vector2(0, 1);
            rect.anchoredPosition = new Vector2(x, -y);
            rect.sizeDelta = new Vector2(w, h);
            return rect;
        }

        private static void Stretch(RectTransform r)
        {
            r.anchorMin = Vector2.zero;
            r.anchorMax = Vector2.one;
            r.offsetMin = r.offsetMax = Vector2.zero;
        }

        private static Image Box(RectTransform p, string name, float x, float y, float w, float h, Color color)
        {
            var pic = Area(p, name, x, y, w, h).gameObject.AddComponent<Image>();
            pic.color = color;
            pic.raycastTarget = false;
            return pic;
        }

        private static RawImage Picture(RectTransform p, string name, float x, float y, float w, float h,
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

        private Text Label(RectTransform p, string name, string caption, float x, float y, float w, float h,
            int size, Color color, TextAnchor align = TextAnchor.MiddleLeft, bool bold = false)
        {
            var text = Area(p, name, x, y, w, h).gameObject.AddComponent<Text>();
            text.font = font;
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

        private static Button ActionOn(Image target, Action action, bool enabled)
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

        private Button ActionButton(RectTransform p, string name, string text, float x, float y,
            float w, float h, Action action, bool enabled = true, bool primary = false)
        {
            var outer = Box(p, name, x, y, w, h, primary ? Brass : PanelLight);
            var face = Box(outer.rectTransform, "Face", 2, 2, w - 4, h - 4, primary ? new Color32(235, 187, 100, 255) : Navy);
            Label(face.rectTransform, "Label", text, 5, 0, w - 14, h - 4, primary ? 25 : 20,
                primary ? Navy : Paper, TextAnchor.MiddleCenter, true);
            return ActionOn(face, action, enabled);
        }

        private void TopBar(string heading, string profile, bool back)
        {
            var bar = Box(screen, "TopBar", 0, 0, Width, 86, Navy).rectTransform;
            Box(bar, "Edge", 0, 83, Width, 3, Brass);
            if (back) ActionButton(bar, "Back", "Назад", 28, 18, 108, 48, () => BackRequested?.Invoke());
            Label(bar, "Heading", heading, back ? 162 : 46, 6, 720, 73, 37, Paper, TextAnchor.MiddleLeft, true);
            Label(bar, "Profile", profile, 896, 13, 497, 59, 21, Gold, TextAnchor.MiddleRight, true);
        }

        private ScrollRect Scroll(RectTransform p, string name, float x,float y,float w,float h, float contentHeight)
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

        private RawImage Portrait(RectTransform p, float x, float y, float size, Texture2D texture)
        {
            var mask = Picture(p, "PortraitMask", x,y,size,size, Art("Interface/PortraitMask"));
            mask.gameObject.AddComponent<Mask>().showMaskGraphic = false;
            var photo = Picture(mask.rectTransform, "Portrait", 0,0,size,size, texture ?? Art("Interface/Enemy"), true);
            Picture(p, "PortraitFrame", x,y,size,size, Art("Interface/PortraitFrame"));
            return photo;
        }
    }
}
