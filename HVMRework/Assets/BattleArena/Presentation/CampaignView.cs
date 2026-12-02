using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;
using BattleArena.Ports;

namespace BattleArena.Presentation
{
    [DisallowMultipleComponent]
    public sealed class CampaignView : MonoBehaviour
    {
        public  Action<int> StageSelected, FighterToggled, UltimateRequested;
        public  Action BackRequested, FightRequested, ContinueRequested, RetryRequested;

        internal const float Width = 1440, Height = 810;
        internal static readonly Color Navy = new Color32(14, 25, 38, 255);
        internal static readonly Color Panel = new Color32(24, 40, 53, 247);
        internal static readonly Color PanelLight = new Color32(41, 60, 72, 255);
        internal static readonly Color Brass = new Color32(177, 135, 73, 255);
        internal static readonly Color Gold = new Color32(252, 211, 126, 255);
        internal static readonly Color Paper = new Color32(246, 239, 219, 255);
        internal static readonly Color Muted = new Color32(186, 203, 204, 255);
        internal static readonly Color Teal = new Color32(34, 111, 103, 255);
        internal static readonly Color HealthGreen = new Color32(84, 201, 123, 255);
        internal static readonly Color HealthRed = new Color32(229, 108, 89, 255);
        internal static readonly Color EnergyBlue = new Color32(70, 183, 239, 255);

        internal readonly Dictionary<string, Texture2D> art = new Dictionary<string, Texture2D>();
        internal Font font;
        internal Canvas uiCanvas;
        internal RectTransform canvasRect, screen;
        internal string screenType;
        internal GameObject ownedEventSystem;

        internal void Awake() => EnsureCanvas();

        internal void EnsureCanvas()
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

        internal void OnDestroy()
        {
            if (EpisodeModalPart.dialogPanelSprite) Destroy(EpisodeModalPart.dialogPanelSprite);
            if (EpisodeModalPart.episodeFocus) Destroy(EpisodeModalPart.episodeFocus);
            BattleFigureAnimation.windowFigures.Clear();
            CastPreviewPart.castPreview = null;
            BattleFigureAnimation.ReleaseUnusedFigureSheets(true);
            CampaignBattleView.ReleaseField();
            if (ownedEventSystem) Destroy(ownedEventSystem);
        }

        internal void LateUpdate()
        {
            FitScreen();
            if (EpisodeModalPart.dialogTitle) EpisodeModalPart.LayoutStoryLine();
            if (screenType == "SecretBook" && SecretBookPart.bookSurface) SecretBookPart.LayoutSecretBook();
        }

        internal void FitScreen()
        {
            if (!screen || !canvasRect) return;
            var bounds = canvasRect.rect.size;
            bool wideBattle = screenType == "Battle" && EpisodeBattlePart.episodeHud && bounds.x > 0 && bounds.y > 0;
            float virtualHeight = wideBattle ? Mathf.Clamp(Width * bounds.y / bounds.x, 540, 930) : Height;
            if (!Mathf.Approximately(screen.sizeDelta.y, virtualHeight))
                screen.SetSizeWithCurrentAnchors(RectTransform.Axis.Vertical, virtualHeight);
            float scale = Mathf.Min(bounds.x / Width, bounds.y / virtualHeight);
            if (scale > 0) screen.localScale = Vector3.one * scale;
        }

        internal void Open(string name)
        {
            MissionHintsPart.CloseMissionHint();
            EnsureCanvas();
            if (EpisodeModalPart.dialogTitle) EpisodeModalPart.CloseEpisodeModal();
            CastPreviewPart.CloseCastPreview();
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

        internal Texture2D Art(string path)
        {
            if (!art.TryGetValue(path, out Texture2D texture))
            {
                texture = GameAssets.Load<Texture2D>("BattleArena/Presentation/" + path);
                art[path] = texture;
            }
            return texture;
        }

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
            var outer = Box(p, name, x, y, w, h, primary ? Brass : PanelLight);
            var face = Box(outer.rectTransform, "Face", 2, 2, w - 4, h - 4, primary ? new Color32(235, 187, 100, 255) : Navy);
            Label(face.rectTransform, "Label", text, 5, 0, w - 14, h - 4, primary ? 25 : 20,
                primary ? Navy : Paper, TextAnchor.MiddleCenter, true);
            return ActionOn(face, action, enabled);
        }

        internal void TopBar(string heading, string profile, bool back)
        {
            var bar = Box(screen, "TopBar", 0, 0, Width, 86, Navy).rectTransform;
            Box(bar, "Edge", 0, 83, Width, 3, Brass);
            if (back) ActionButton(bar, "Back", "Назад", 28, 18, 108, 48, () => BackRequested?.Invoke());
            Label(bar, "Heading", heading, back ? 162 : 46, 6, 720, 73, 37, Paper, TextAnchor.MiddleLeft, true);
            Label(bar, "Profile", profile, 896, 13, 497, 59, 21, Gold, TextAnchor.MiddleRight, true);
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
            var mask = Picture(p, "PortraitMask", x,y,size,size, Art("Interface/PortraitMask"));
            mask.gameObject.AddComponent<Mask>().showMaskGraphic = false;
            var photo = Picture(mask.rectTransform, "Portrait", 0,0,size,size, texture ?? Art("Interface/Enemy"), true);
            Picture(p, "PortraitFrame", x,y,size,size, Art("Interface/PortraitFrame"));
            return photo;
        }
#if UNITY_EDITOR || DEVELOPMENT_BUILD
CampaignProjectileArtCheck campaignProjectileArtCheckComponent;
#endif
#if UNITY_EDITOR || DEVELOPMENT_BUILD
internal CampaignProjectileArtCheck CampaignProjectileArtCheck => campaignProjectileArtCheckComponent ??= new CampaignProjectileArtCheck(this);
#endif
TitanMapView titanMapViewComponent;
internal TitanMapView TitanMapView => titanMapViewComponent ??= new TitanMapView(this);
ArenaView arenaViewComponent;
internal ArenaView ArenaView => arenaViewComponent ??= new ArenaView(this);
GuildHydraRankings guildHydraRankingsComponent;
internal GuildHydraRankings GuildHydraRankings => guildHydraRankingsComponent ??= new GuildHydraRankings(this);
TitanCollectionView titanCollectionViewComponent;
internal TitanCollectionView TitanCollectionView => titanCollectionViewComponent ??= new TitanCollectionView(this);
UnownedHeroView unownedHeroViewComponent;
internal UnownedHeroView UnownedHeroView => unownedHeroViewComponent ??= new UnownedHeroView(this);
ArenaBattleHud arenaBattleHudComponent;
internal ArenaBattleHud ArenaBattleHud => arenaBattleHudComponent ??= new ArenaBattleHud(this);
SecretBookPart secretBookPartComponent;
internal SecretBookPart SecretBookPart => secretBookPartComponent ??= new SecretBookPart(this);
ProjectilesPart projectilesPartComponent;
internal ProjectilesPart ProjectilesPart => projectilesPartComponent ??= new ProjectilesPart(this);
BagFragmentsView bagFragmentsViewComponent;
internal BagFragmentsView BagFragmentsView => bagFragmentsViewComponent ??= new BagFragmentsView(this);
BagSaleView bagSaleViewComponent;
internal BagSaleView BagSaleView => bagSaleViewComponent ??= new BagSaleView(this);
HeroRelicBagView heroRelicBagViewComponent;
internal HeroRelicBagView HeroRelicBagView => heroRelicBagViewComponent ??= new HeroRelicBagView(this);
DialogPortraitsPart dialogPortraitsPartComponent;
internal DialogPortraitsPart DialogPortraitsPart => dialogPortraitsPartComponent ??= new DialogPortraitsPart(this);
SpaceportView spaceportViewComponent;
internal SpaceportView SpaceportView => spaceportViewComponent ??= new SpaceportView(this);
BagQuantumView bagQuantumViewComponent;
internal BagQuantumView BagQuantumView => bagQuantumViewComponent ??= new BagQuantumView(this);
QuestView questViewComponent;
internal QuestView QuestView => questViewComponent ??= new QuestView(this);
CollectionHeroTabs collectionHeroTabsComponent;
internal CollectionHeroTabs CollectionHeroTabs => collectionHeroTabsComponent ??= new CollectionHeroTabs(this);
NetworkSpaceportView networkSpaceportViewComponent;
internal NetworkSpaceportView NetworkSpaceportView => networkSpaceportViewComponent ??= new NetworkSpaceportView(this);
FirstEpisodePart firstEpisodePartComponent;
internal FirstEpisodePart FirstEpisodePart => firstEpisodePartComponent ??= new FirstEpisodePart(this);
BagQuantityInputComponent bagQuantityInputComponentComponent;
internal BagQuantityInputComponent BagQuantityInputComponent => bagQuantityInputComponentComponent ??= new BagQuantityInputComponent(this);
TournamentHistoryView tournamentHistoryViewComponent;
internal TournamentHistoryView TournamentHistoryView => tournamentHistoryViewComponent ??= new TournamentHistoryView(this);
CityMarketView cityMarketViewComponent;
internal CityMarketView CityMarketView => cityMarketViewComponent ??= new CityMarketView(this);
ArenaMapView arenaMapViewComponent;
internal ArenaMapView ArenaMapView => arenaMapViewComponent ??= new ArenaMapView(this);
GuildExpeditionShopView guildExpeditionShopViewComponent;
internal GuildExpeditionShopView GuildExpeditionShopView => guildExpeditionShopViewComponent ??= new GuildExpeditionShopView(this);
IndividualSkillView individualSkillViewComponent;
internal IndividualSkillView IndividualSkillView => individualSkillViewComponent ??= new IndividualSkillView(this);
RavenPart ravenPartComponent;
internal RavenPart RavenPart => ravenPartComponent ??= new RavenPart(this);
CampaignBattleView campaignBattleViewComponent;
internal CampaignBattleView CampaignBattleView => campaignBattleViewComponent ??= new CampaignBattleView(this);
GuildHydraView guildHydraViewComponent;
internal GuildHydraView GuildHydraView => guildHydraViewComponent ??= new GuildHydraView(this);
ChapterNoticesPart chapterNoticesPartComponent;
internal ChapterNoticesPart ChapterNoticesPart => chapterNoticesPartComponent ??= new ChapterNoticesPart(this);
PetEffectsPart petEffectsPartComponent;
internal PetEffectsPart PetEffectsPart => petEffectsPartComponent ??= new PetEffectsPart(this);
CampaignMenuView campaignMenuViewComponent;
internal CampaignMenuView CampaignMenuView => campaignMenuViewComponent ??= new CampaignMenuView(this);
TrialPortalView trialPortalViewComponent;
internal TrialPortalView TrialPortalView => trialPortalViewComponent ??= new TrialPortalView(this);
GuardianIslandView guardianIslandViewComponent;
internal GuardianIslandView GuardianIslandView => guardianIslandViewComponent ??= new GuardianIslandView(this);
LoginCalendarView loginCalendarViewComponent;
internal LoginCalendarView LoginCalendarView => loginCalendarViewComponent ??= new LoginCalendarView(this);
HeroAppearancesPart heroAppearancesPartComponent;
internal HeroAppearancesPart HeroAppearancesPart => heroAppearancesPartComponent ??= new HeroAppearancesPart(this);
EpisodeMapPart episodeMapPartComponent;
internal EpisodeMapPart EpisodeMapPart => episodeMapPartComponent ??= new EpisodeMapPart(this);
CityEventView cityEventViewComponent;
internal CityEventView CityEventView => cityEventViewComponent ??= new CityEventView(this);
BattleFigureAnimation battleFigureAnimationComponent;
internal BattleFigureAnimation BattleFigureAnimation => battleFigureAnimationComponent ??= new BattleFigureAnimation(this);
GuildMercenaryView guildMercenaryViewComponent;
internal GuildMercenaryView GuildMercenaryView => guildMercenaryViewComponent ??= new GuildMercenaryView(this);
GuildRecruitmentView guildRecruitmentViewComponent;
internal GuildRecruitmentView GuildRecruitmentView => guildRecruitmentViewComponent ??= new GuildRecruitmentView(this);
EquipmentView equipmentViewComponent;
internal EquipmentView EquipmentView => equipmentViewComponent ??= new EquipmentView(this);
GuildEntryView guildEntryViewComponent;
internal GuildEntryView GuildEntryView => guildEntryViewComponent ??= new GuildEntryView(this);
CampaignActivities campaignActivitiesComponent;
internal CampaignActivities CampaignActivities => campaignActivitiesComponent ??= new CampaignActivities(this);
CastPreviewPart castPreviewPartComponent;
internal CastPreviewPart CastPreviewPart => castPreviewPartComponent ??= new CastPreviewPart(this);
DailyChestView dailyChestViewComponent;
internal DailyChestView DailyChestView => dailyChestViewComponent ??= new DailyChestView(this);
HeroDetailsView heroDetailsViewComponent;
internal HeroDetailsView HeroDetailsView => heroDetailsViewComponent ??= new HeroDetailsView(this);
MissionHintsPart missionHintsPartComponent;
internal MissionHintsPart MissionHintsPart => missionHintsPartComponent ??= new MissionHintsPart(this);
WorkshopView workshopViewComponent;
internal WorkshopView WorkshopView => workshopViewComponent ??= new WorkshopView(this);
BagRunesView bagRunesViewComponent;
internal BagRunesView BagRunesView => bagRunesViewComponent ??= new BagRunesView(this);
AudioSettingsView audioSettingsViewComponent;
internal AudioSettingsView AudioSettingsView => audioSettingsViewComponent ??= new AudioSettingsView(this);
HeroRelicSocketView heroRelicSocketViewComponent;
internal HeroRelicSocketView HeroRelicSocketView => heroRelicSocketViewComponent ??= new HeroRelicSocketView(this);
GuildChatView guildChatViewComponent;
internal GuildChatView GuildChatView => guildChatViewComponent ??= new GuildChatView(this);
CampaignSquadPetsView campaignSquadPetsViewComponent;
internal CampaignSquadPetsView CampaignSquadPetsView => campaignSquadPetsViewComponent ??= new CampaignSquadPetsView(this);
CollectionView collectionViewComponent;
internal CollectionView CollectionView => collectionViewComponent ??= new CollectionView(this);
BossRaidView bossRaidViewComponent;
internal BossRaidView BossRaidView => bossRaidViewComponent ??= new BossRaidView(this);
CampaignHireView campaignHireViewComponent;
internal CampaignHireView CampaignHireView => campaignHireViewComponent ??= new CampaignHireView(this);
ArenaMatchSearchView arenaMatchSearchViewComponent;
internal ArenaMatchSearchView ArenaMatchSearchView => arenaMatchSearchViewComponent ??= new ArenaMatchSearchView(this);
GameWindowsPart gameWindowsPartComponent;
internal GameWindowsPart GameWindowsPart => gameWindowsPartComponent ??= new GameWindowsPart(this);
HeroSkillsView heroSkillsViewComponent;
internal HeroSkillsView HeroSkillsView => heroSkillsViewComponent ??= new HeroSkillsView(this);
CollectionOverviewView collectionOverviewViewComponent;
internal CollectionOverviewView CollectionOverviewView => collectionOverviewViewComponent ??= new CollectionOverviewView(this);
GuildEventsView guildEventsViewComponent;
internal GuildEventsView GuildEventsView => guildEventsViewComponent ??= new GuildEventsView(this);
TimePortalView timePortalViewComponent;
internal TimePortalView TimePortalView => timePortalViewComponent ??= new TimePortalView(this);
GuildMemberView guildMemberViewComponent;
internal GuildMemberView GuildMemberView => guildMemberViewComponent ??= new GuildMemberView(this);
GuildMercenaryInspection guildMercenaryInspectionComponent;
internal GuildMercenaryInspection GuildMercenaryInspection => guildMercenaryInspectionComponent ??= new GuildMercenaryInspection(this);
PetAssignmentView petAssignmentViewComponent;
internal PetAssignmentView PetAssignmentView => petAssignmentViewComponent ??= new PetAssignmentView(this);
SecretMissionPart secretMissionPartComponent;
internal SecretMissionPart SecretMissionPart => secretMissionPartComponent ??= new SecretMissionPart(this);
GuildView guildViewComponent;
internal GuildView GuildView => guildViewComponent ??= new GuildView(this);
ShortSquadPart shortSquadPartComponent;
internal ShortSquadPart ShortSquadPart => shortSquadPartComponent ??= new ShortSquadPart(this);
NavigationMapView navigationMapViewComponent;
internal NavigationMapView NavigationMapView => navigationMapViewComponent ??= new NavigationMapView(this);
EquipmentCraftingView equipmentCraftingViewComponent;
internal EquipmentCraftingView EquipmentCraftingView => equipmentCraftingViewComponent ??= new EquipmentCraftingView(this);
EquipmentEnchantView equipmentEnchantViewComponent;
internal EquipmentEnchantView EquipmentEnchantView => equipmentEnchantViewComponent ??= new EquipmentEnchantView(this);
EpisodeModalPart episodeModalPartComponent;
internal EpisodeModalPart EpisodeModalPart => episodeModalPartComponent ??= new EpisodeModalPart(this);
MerlinBeamPart merlinBeamPartComponent;
internal MerlinBeamPart MerlinBeamPart => merlinBeamPartComponent ??= new MerlinBeamPart(this);
CampaignAutoBattle campaignAutoBattleComponent;
internal CampaignAutoBattle CampaignAutoBattle => campaignAutoBattleComponent ??= new CampaignAutoBattle(this);
PetCollectionView petCollectionViewComponent;
internal PetCollectionView PetCollectionView => petCollectionViewComponent ??= new PetCollectionView(this);
DungeonView dungeonViewComponent;
internal DungeonView DungeonView => dungeonViewComponent ??= new DungeonView(this);
EpisodeBattlePart episodeBattlePartComponent;
internal EpisodeBattlePart EpisodeBattlePart => episodeBattlePartComponent ??= new EpisodeBattlePart(this);
CollectionRosterView collectionRosterViewComponent;
internal CollectionRosterView CollectionRosterView => collectionRosterViewComponent ??= new CollectionRosterView(this);
RegionAtlasPart regionAtlasPartComponent;
internal RegionAtlasPart RegionAtlasPart => regionAtlasPartComponent ??= new RegionAtlasPart(this);
IntroQuestsView introQuestsViewComponent;
internal IntroQuestsView IntroQuestsView => introQuestsViewComponent ??= new IntroQuestsView(this);
TournamentView tournamentViewComponent;
internal TournamentView TournamentView => tournamentViewComponent ??= new TournamentView(this);
EnergyPurchaseView energyPurchaseViewComponent;
internal EnergyPurchaseView EnergyPurchaseView => energyPurchaseViewComponent ??= new EnergyPurchaseView(this);
ArenaChestView arenaChestViewComponent;
internal ArenaChestView ArenaChestView => arenaChestViewComponent ??= new ArenaChestView(this);
CampaignTrophyRoadView campaignTrophyRoadViewComponent;
internal CampaignTrophyRoadView CampaignTrophyRoadView => campaignTrophyRoadViewComponent ??= new CampaignTrophyRoadView(this);
ActorMotionPart actorMotionPartComponent;
internal ActorMotionPart ActorMotionPart => actorMotionPartComponent ??= new ActorMotionPart(this);
CampaignRaidView campaignRaidViewComponent;
internal CampaignRaidView CampaignRaidView => campaignRaidViewComponent ??= new CampaignRaidView(this);
HeroExperienceView heroExperienceViewComponent;
internal HeroExperienceView HeroExperienceView => heroExperienceViewComponent ??= new HeroExperienceView(this);
DefeatPart defeatPartComponent;
internal DefeatPart DefeatPart => defeatPartComponent ??= new DefeatPart(this);
HeroEquipmentPart heroEquipmentPartComponent;
internal HeroEquipmentPart HeroEquipmentPart => heroEquipmentPartComponent ??= new HeroEquipmentPart(this);
BagPotionView bagPotionViewComponent;
internal BagPotionView BagPotionView => bagPotionViewComponent ??= new BagPotionView(this);
EquipmentSourcesView equipmentSourcesViewComponent;
internal EquipmentSourcesView EquipmentSourcesView => equipmentSourcesViewComponent ??= new EquipmentSourcesView(this);
DungeonLeaderboardView dungeonLeaderboardViewComponent;
internal DungeonLeaderboardView DungeonLeaderboardView => dungeonLeaderboardViewComponent ??= new DungeonLeaderboardView(this);
CampaignBossView campaignBossViewComponent;
internal CampaignBossView CampaignBossView => campaignBossViewComponent ??= new CampaignBossView(this);
void Update() { BattleFigureAnimation.Update(); }
    }
}
