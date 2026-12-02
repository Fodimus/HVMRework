using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;
using BattleArena.Ports;

namespace BattleArena.Presentation
{
    [DisallowMultipleComponent]
    public sealed class CampaignCanvas : MonoBehaviour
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
        internal IClock clock;










internal TitanMapView titanMapViewComponent;
internal ArenaView arenaViewComponent;
internal GuildHydraRankings guildHydraRankingsComponent;
internal TitanCollectionView titanCollectionViewComponent;
internal UnownedHeroView unownedHeroViewComponent;
internal ArenaBattleHud arenaBattleHudComponent;
internal SecretBookPart secretBookPartComponent;
internal ProjectilesPart projectilesPartComponent;
internal BagFragmentsView bagFragmentsViewComponent;
internal BagSaleView bagSaleViewComponent;
internal HeroRelicBagView heroRelicBagViewComponent;
internal DialogPortraitsPart dialogPortraitsPartComponent;
internal SpaceportView spaceportViewComponent;
internal BagQuantumView bagQuantumViewComponent;
internal QuestView questViewComponent;
internal CollectionHeroTabs collectionHeroTabsComponent;
internal NetworkSpaceportView networkSpaceportViewComponent;
internal FirstEpisodePart firstEpisodePartComponent;
internal BagQuantityInputComponent bagQuantityInputComponentComponent;
internal TournamentHistoryView tournamentHistoryViewComponent;
internal CityMarketView cityMarketViewComponent;
internal ArenaMapView arenaMapViewComponent;
internal GuildExpeditionShopView guildExpeditionShopViewComponent;
internal IndividualSkillView individualSkillViewComponent;
internal RavenPart ravenPartComponent;
internal CampaignBattleView campaignBattleViewComponent;
internal GuildHydraView guildHydraViewComponent;
internal ChapterNoticesPart chapterNoticesPartComponent;
internal PetEffectsPart petEffectsPartComponent;
internal CampaignMenuView campaignMenuViewComponent;
internal TrialPortalView trialPortalViewComponent;
internal GuardianIslandView guardianIslandViewComponent;
internal LoginCalendarView loginCalendarViewComponent;
internal HeroAppearancesPart heroAppearancesPartComponent;
internal EpisodeMapPart episodeMapPartComponent;
internal CityEventView cityEventViewComponent;
internal BattleFigureAnimation battleFigureAnimationComponent;
internal GuildMercenaryView guildMercenaryViewComponent;
internal GuildRecruitmentView guildRecruitmentViewComponent;
internal EquipmentView equipmentViewComponent;
internal GuildEntryView guildEntryViewComponent;
internal CampaignActivities campaignActivitiesComponent;
internal CastPreviewPart castPreviewPartComponent;
internal DailyChestView dailyChestViewComponent;
internal HeroDetailsView heroDetailsViewComponent;
internal MissionHintsPart missionHintsPartComponent;
internal WorkshopView workshopViewComponent;
internal BagRunesView bagRunesViewComponent;
internal AudioSettingsView audioSettingsViewComponent;
internal HeroRelicSocketView heroRelicSocketViewComponent;
internal GuildChatView guildChatViewComponent;
internal CampaignSquadPetsView campaignSquadPetsViewComponent;
internal CollectionView collectionViewComponent;
internal BossRaidView bossRaidViewComponent;
internal CampaignHireView campaignHireViewComponent;
internal ArenaMatchSearchView arenaMatchSearchViewComponent;
internal GameWindowsPart gameWindowsPartComponent;
internal HeroSkillsView heroSkillsViewComponent;
internal CollectionOverviewView collectionOverviewViewComponent;
internal GuildEventsView guildEventsViewComponent;
internal TimePortalView timePortalViewComponent;
internal GuildMemberView guildMemberViewComponent;
internal GuildMercenaryInspection guildMercenaryInspectionComponent;
internal PetAssignmentView petAssignmentViewComponent;
internal SecretMissionPart secretMissionPartComponent;
internal GuildView guildViewComponent;
internal ShortSquadPart shortSquadPartComponent;
internal NavigationMapView navigationMapViewComponent;
internal EquipmentCraftingView equipmentCraftingViewComponent;
internal EquipmentEnchantView equipmentEnchantViewComponent;
internal EpisodeModalPart episodeModalPartComponent;
internal MerlinBeamPart merlinBeamPartComponent;
internal CampaignAutoBattle campaignAutoBattleComponent;
internal PetCollectionView petCollectionViewComponent;
internal DungeonView dungeonViewComponent;
internal EpisodeBattlePart episodeBattlePartComponent;
internal CollectionRosterView collectionRosterViewComponent;
internal RegionAtlasPart regionAtlasPartComponent;
internal IntroQuestsView introQuestsViewComponent;
internal TournamentView tournamentViewComponent;
internal EnergyPurchaseView energyPurchaseViewComponent;
internal ArenaChestView arenaChestViewComponent;
internal CampaignTrophyRoadView campaignTrophyRoadViewComponent;
internal ActorMotionPart actorMotionPartComponent;
internal CampaignRaidView campaignRaidViewComponent;
internal HeroExperienceView heroExperienceViewComponent;
internal DefeatPart defeatPartComponent;
internal HeroEquipmentPart heroEquipmentPartComponent;
internal BagPotionView bagPotionViewComponent;
internal EquipmentSourcesView equipmentSourcesViewComponent;
internal DungeonLeaderboardView dungeonLeaderboardViewComponent;
internal CampaignBossView campaignBossViewComponent;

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
            var backdrop = UiWidgets.Box(canvasRect, "Letterbox", 0, 0, Width, Height, Navy);
            UiWidgets.Stretch(backdrop.rectTransform);
            font = Resources.GetBuiltinResource<Font>("LegacyRuntime.ttf");
            if (EventSystem.current != null) return;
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
            screen = UiWidgets.Area(canvasRect, name, 0, 0, Width, Height);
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
        internal TitanMapView TitanMapView => titanMapViewComponent ??= new TitanMapView(this);
        internal ArenaView ArenaView => arenaViewComponent ??= new ArenaView(this);
        internal GuildHydraRankings GuildHydraRankings => guildHydraRankingsComponent ??= new GuildHydraRankings(this);
        internal TitanCollectionView TitanCollectionView => titanCollectionViewComponent ??= new TitanCollectionView(this);
        internal UnownedHeroView UnownedHeroView => unownedHeroViewComponent ??= new UnownedHeroView(this);
        internal ArenaBattleHud ArenaBattleHud => arenaBattleHudComponent ??= new ArenaBattleHud(this);
        internal SecretBookPart SecretBookPart => secretBookPartComponent ??= new SecretBookPart(this);
        internal ProjectilesPart ProjectilesPart => projectilesPartComponent ??= new ProjectilesPart(this);
        internal BagFragmentsView BagFragmentsView => bagFragmentsViewComponent ??= new BagFragmentsView(this);
        internal BagSaleView BagSaleView => bagSaleViewComponent ??= new BagSaleView(this);
        internal HeroRelicBagView HeroRelicBagView => heroRelicBagViewComponent ??= new HeroRelicBagView(this);
        internal DialogPortraitsPart DialogPortraitsPart => dialogPortraitsPartComponent ??= new DialogPortraitsPart(this);
        internal SpaceportView SpaceportView => spaceportViewComponent ??= new SpaceportView(this);
        internal BagQuantumView BagQuantumView => bagQuantumViewComponent ??= new BagQuantumView(this);
        internal QuestView QuestView => questViewComponent ??= new QuestView(this);
        internal CollectionHeroTabs CollectionHeroTabs => collectionHeroTabsComponent ??= new CollectionHeroTabs(this);
        internal NetworkSpaceportView NetworkSpaceportView => networkSpaceportViewComponent ??= new NetworkSpaceportView(this);
        internal FirstEpisodePart FirstEpisodePart => firstEpisodePartComponent ??= new FirstEpisodePart(this);
        internal BagQuantityInputComponent BagQuantityInputComponent => bagQuantityInputComponentComponent ??= new BagQuantityInputComponent(this);
        internal TournamentHistoryView TournamentHistoryView => tournamentHistoryViewComponent ??= new TournamentHistoryView(this);
        internal CityMarketView CityMarketView => cityMarketViewComponent ??= new CityMarketView(this);
        internal ArenaMapView ArenaMapView => arenaMapViewComponent ??= new ArenaMapView(this);
        internal GuildExpeditionShopView GuildExpeditionShopView => guildExpeditionShopViewComponent ??= new GuildExpeditionShopView(this);
        internal IndividualSkillView IndividualSkillView => individualSkillViewComponent ??= new IndividualSkillView(this);
        internal RavenPart RavenPart => ravenPartComponent ??= new RavenPart(this);
        internal CampaignBattleView CampaignBattleView => campaignBattleViewComponent ??= new CampaignBattleView(this);
        internal GuildHydraView GuildHydraView => guildHydraViewComponent ??= new GuildHydraView(this);
        internal ChapterNoticesPart ChapterNoticesPart => chapterNoticesPartComponent ??= new ChapterNoticesPart(this);
        internal PetEffectsPart PetEffectsPart => petEffectsPartComponent ??= new PetEffectsPart(this);
        internal CampaignMenuView CampaignMenuView => campaignMenuViewComponent ??= new CampaignMenuView(this);
        internal TrialPortalView TrialPortalView => trialPortalViewComponent ??= new TrialPortalView(this);
        internal GuardianIslandView GuardianIslandView => guardianIslandViewComponent ??= new GuardianIslandView(this);
        internal LoginCalendarView LoginCalendarView => loginCalendarViewComponent ??= new LoginCalendarView(this);
        internal HeroAppearancesPart HeroAppearancesPart => heroAppearancesPartComponent ??= new HeroAppearancesPart(this);
        internal EpisodeMapPart EpisodeMapPart => episodeMapPartComponent ??= new EpisodeMapPart(this);
        internal CityEventView CityEventView => cityEventViewComponent ??= new CityEventView(this);
        internal BattleFigureAnimation BattleFigureAnimation => battleFigureAnimationComponent ??= new BattleFigureAnimation(this);
        internal GuildMercenaryView GuildMercenaryView => guildMercenaryViewComponent ??= new GuildMercenaryView(this);
        internal GuildRecruitmentView GuildRecruitmentView => guildRecruitmentViewComponent ??= new GuildRecruitmentView(this);
        internal EquipmentView EquipmentView => equipmentViewComponent ??= new EquipmentView(this);
        internal GuildEntryView GuildEntryView => guildEntryViewComponent ??= new GuildEntryView(this);
        internal CampaignActivities CampaignActivities => campaignActivitiesComponent ??= new CampaignActivities(this);
        internal CastPreviewPart CastPreviewPart => castPreviewPartComponent ??= new CastPreviewPart(this);
        internal DailyChestView DailyChestView => dailyChestViewComponent ??= new DailyChestView(this);
        internal HeroDetailsView HeroDetailsView => heroDetailsViewComponent ??= new HeroDetailsView(this);
        internal MissionHintsPart MissionHintsPart => missionHintsPartComponent ??= new MissionHintsPart(this);
        internal WorkshopView WorkshopView => workshopViewComponent ??= new WorkshopView(this);
        internal BagRunesView BagRunesView => bagRunesViewComponent ??= new BagRunesView(this);
        internal AudioSettingsView AudioSettingsView => audioSettingsViewComponent ??= new AudioSettingsView(this);
        internal HeroRelicSocketView HeroRelicSocketView => heroRelicSocketViewComponent ??= new HeroRelicSocketView(this);
        internal GuildChatView GuildChatView => guildChatViewComponent ??= new GuildChatView(this);
        internal CampaignSquadPetsView CampaignSquadPetsView => campaignSquadPetsViewComponent ??= new CampaignSquadPetsView(this);
        internal CollectionView CollectionView => collectionViewComponent ??= new CollectionView(this);
        internal BossRaidView BossRaidView => bossRaidViewComponent ??= new BossRaidView(this);
        internal CampaignHireView CampaignHireView => campaignHireViewComponent ??= new CampaignHireView(this);
        internal ArenaMatchSearchView ArenaMatchSearchView => arenaMatchSearchViewComponent ??= new ArenaMatchSearchView(this);
        internal GameWindowsPart GameWindowsPart => gameWindowsPartComponent ??= new GameWindowsPart(this);
        internal HeroSkillsView HeroSkillsView => heroSkillsViewComponent ??= new HeroSkillsView(this);
        internal CollectionOverviewView CollectionOverviewView => collectionOverviewViewComponent ??= new CollectionOverviewView(this);
        internal GuildEventsView GuildEventsView => guildEventsViewComponent ??= new GuildEventsView(this);
        internal TimePortalView TimePortalView => timePortalViewComponent ??= new TimePortalView(this);
        internal GuildMemberView GuildMemberView => guildMemberViewComponent ??= new GuildMemberView(this);
        internal GuildMercenaryInspection GuildMercenaryInspection => guildMercenaryInspectionComponent ??= new GuildMercenaryInspection(this);
        internal PetAssignmentView PetAssignmentView => petAssignmentViewComponent ??= new PetAssignmentView(this);
        internal SecretMissionPart SecretMissionPart => secretMissionPartComponent ??= new SecretMissionPart(this);
        internal GuildView GuildView => guildViewComponent ??= new GuildView(this);
        internal ShortSquadPart ShortSquadPart => shortSquadPartComponent ??= new ShortSquadPart(this);
        internal NavigationMapView NavigationMapView => navigationMapViewComponent ??= new NavigationMapView(this);
        internal EquipmentCraftingView EquipmentCraftingView => equipmentCraftingViewComponent ??= new EquipmentCraftingView(this);
        internal EquipmentEnchantView EquipmentEnchantView => equipmentEnchantViewComponent ??= new EquipmentEnchantView(this);
        internal EpisodeModalPart EpisodeModalPart => episodeModalPartComponent ??= new EpisodeModalPart(this);
        internal MerlinBeamPart MerlinBeamPart => merlinBeamPartComponent ??= new MerlinBeamPart(this);
        internal CampaignAutoBattle CampaignAutoBattle => campaignAutoBattleComponent ??= new CampaignAutoBattle(this);
        internal PetCollectionView PetCollectionView => petCollectionViewComponent ??= new PetCollectionView(this);
        internal DungeonView DungeonView => dungeonViewComponent ??= new DungeonView(this);
        internal EpisodeBattlePart EpisodeBattlePart => episodeBattlePartComponent ??= new EpisodeBattlePart(this);
        internal CollectionRosterView CollectionRosterView => collectionRosterViewComponent ??= new CollectionRosterView(this);
        internal RegionAtlasPart RegionAtlasPart => regionAtlasPartComponent ??= new RegionAtlasPart(this);
        internal IntroQuestsView IntroQuestsView => introQuestsViewComponent ??= new IntroQuestsView(this);
        internal TournamentView TournamentView => tournamentViewComponent ??= new TournamentView(this);
        internal EnergyPurchaseView EnergyPurchaseView => energyPurchaseViewComponent ??= new EnergyPurchaseView(this);
        internal ArenaChestView ArenaChestView => arenaChestViewComponent ??= new ArenaChestView(this);
        internal CampaignTrophyRoadView CampaignTrophyRoadView => campaignTrophyRoadViewComponent ??= new CampaignTrophyRoadView(this);
        internal ActorMotionPart ActorMotionPart => actorMotionPartComponent ??= new ActorMotionPart(this);
        internal CampaignRaidView CampaignRaidView => campaignRaidViewComponent ??= new CampaignRaidView(this);
        internal HeroExperienceView HeroExperienceView => heroExperienceViewComponent ??= new HeroExperienceView(this);
        internal DefeatPart DefeatPart => defeatPartComponent ??= new DefeatPart(this);
        internal HeroEquipmentPart HeroEquipmentPart => heroEquipmentPartComponent ??= new HeroEquipmentPart(this);
        internal BagPotionView BagPotionView => bagPotionViewComponent ??= new BagPotionView(this);
        internal EquipmentSourcesView EquipmentSourcesView => equipmentSourcesViewComponent ??= new EquipmentSourcesView(this);
        internal DungeonLeaderboardView DungeonLeaderboardView => dungeonLeaderboardViewComponent ??= new DungeonLeaderboardView(this);
        internal CampaignBossView CampaignBossView => campaignBossViewComponent ??= new CampaignBossView(this);
internal void Update() { BattleFigureAnimation.Update(); }
        [System.NonSerialized] UiWidgets uiWidgetsComponent;
        internal UiWidgets UiWidgets => uiWidgetsComponent ??= new UiWidgets(this);
    }
}
