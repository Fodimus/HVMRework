using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Items;
using BattleArena.Online;
using BattleArena.Presentation;
using BattleArena.Ports;
using BattleArena.Progression;
using UnityEngine;
using Zenject;

namespace BattleArena
{
    [DisallowMultipleComponent]
    public sealed class CampaignScene : MonoBehaviour
    {
        internal CampaignScreen current;
        internal CampaignCanvas view;
        internal FighterCatalog fighters;
        internal CampaignCatalog campaign;
        internal CampaignProgress progress;
        internal GuildScreenFlow guilds;
        internal CampaignStage stage;
        internal BattleSession battle;
        internal readonly List<BattleEvent> waveGains = new List<BattleEvent>();
        internal string attemptToken;
        internal string message;
        internal float nextPaint;
        internal float nextEnergyCheck;
        internal readonly Dictionary<int, Texture2D> portraits = new Dictionary<int, Texture2D>();
        internal bool settling;
        internal int inspectingHero = 1;
        internal readonly Dictionary<string, Texture2D> itemIcons = new Dictionary<string, Texture2D>();
        internal readonly Dictionary<string, Texture2D> skillIcons = new Dictionary<string, Texture2D>(StringComparer.Ordinal);
        internal AudioSource sound;
        internal AudioClip rewardSound;
        internal IDocumentStorageFactory storageFactory;
        internal IProfileLocation profileLocation;
        internal IDocumentFormat<PlayerJourney> journeyFormat;
        internal IClock clock;
        internal IGameServiceConnection serviceConnection;
        internal IAnalytics analytics;
        internal IPlatformServices platform;
        internal IWallet wallet;
        internal IDialogueService dialogues;
        internal ILocalization localization;

























internal CampaignAudio campaignAudioComponent;
internal CampaignBossRaid campaignBossRaidComponent;
internal CampaignBagQuantum campaignBagQuantumComponent;
internal CampaignWorkshop campaignWorkshopComponent;
internal CampaignIntroQuests campaignIntroQuestsComponent;
internal CampaignCollection campaignCollectionComponent;
internal CampaignHeroDetails campaignHeroDetailsComponent;
internal CampaignTitans campaignTitansComponent;
internal CampaignFirstEpisode campaignFirstEpisodeComponent;
internal CampaignArena campaignArenaComponent;
internal DungeonMarketScreen dungeonMarketScreenComponent;
internal CampaignTimePortal campaignTimePortalComponent;
internal CampaignDungeonLeaderboard campaignDungeonLeaderboardComponent;
internal CityMarketScreen cityMarketScreenComponent;
internal CampaignHiredParty campaignHiredPartyComponent;
internal CampaignItemSourceScreen campaignItemSourceScreenComponent;
internal CampaignBagRelics campaignBagRelicsComponent;
internal CampaignRankResult campaignRankResultComponent;
internal CampaignMercenarySelection campaignMercenarySelectionComponent;
internal CampaignTournamentHistory campaignTournamentHistoryComponent;
internal CampaignSkillDetails campaignSkillDetailsComponent;
internal CampaignBag campaignBagComponent;
internal CampaignBagRunes campaignBagRunesComponent;
internal CampaignActivitiesComponent campaignActivitiesComponentComponent;
internal CampaignTrophyRoadScreen campaignTrophyRoadScreenComponent;
internal CampaignNetworkSpaceport campaignNetworkSpaceportComponent;
internal CampaignChapterNoticesComponent campaignChapterNoticesComponentComponent;
internal CampaignNavigation campaignNavigationComponent;
internal CampaignPetBuilding campaignPetBuildingComponent;
internal CampaignHeroOverview campaignHeroOverviewComponent;
internal CampaignGuildEvents campaignGuildEventsComponent;
internal CampaignQuestBattleDialogue campaignQuestBattleDialogueComponent;
internal CampaignEnergyPurchase campaignEnergyPurchaseComponent;
internal CampaignArenaChests campaignArenaChestsComponent;
internal CampaignPotions campaignPotionsComponent;
internal CampaignEnchanting campaignEnchantingComponent;
internal CampaignTrials campaignTrialsComponent;
internal CampaignLoginCalendar campaignLoginCalendarComponent;
internal CampaignArenaNetwork campaignArenaNetworkComponent;
internal CampaignQuestsScreen campaignQuestsScreenComponent;
internal CampaignCrafting campaignCraftingComponent;
internal CampaignFirstEpisodeBattle campaignFirstEpisodeBattleComponent;
internal CampaignGuildHydra campaignGuildHydraComponent;
internal CampaignHireMailbox campaignHireMailboxComponent;
internal CampaignDungeon campaignDungeonComponent;
internal CampaignGuardians campaignGuardiansComponent;
internal CampaignEquipmentBatch campaignEquipmentBatchComponent;
internal CampaignTournament campaignTournamentComponent;
internal CampaignAutoBattleComponent campaignAutoBattleComponentComponent;
internal CampaignEventNavigation campaignEventNavigationComponent;
internal CampaignMapStory campaignMapStoryComponent;
internal CampaignWindowNavigation campaignWindowNavigationComponent;
internal CampaignDefeat campaignDefeatComponent;
internal CampaignBossViewComponent campaignBossViewComponentComponent;

        // Called by the scene's Zenject SceneContext before Start; the bindings come from the ProjectContext.
        [Inject]
        internal void Construct(IDocumentStorageFactory storageFactory, IProfileLocation profileLocation, IDocumentFormat<PlayerJourney> journeyFormat, IClock clock,
            IGameServiceConnection serviceConnection, IAnalytics analytics, IPlatformServices platform, IWallet wallet,
            IDialogueService dialogues, ILocalization localization)
        {
            this.storageFactory = storageFactory;
            this.profileLocation = profileLocation;
            this.journeyFormat = journeyFormat;
            this.clock = clock;
            this.serviceConnection = serviceConnection;
            this.analytics = analytics;
            this.platform = platform;
            this.wallet = wallet;
            this.dialogues = dialogues;
            this.localization = localization;
            MemoryCheckpoints.Log("scene-inject");
        }

        internal void Start()
        {
            MemoryCheckpoints.Log("scene-start");
            view = gameObject.AddComponent<CampaignCanvas>();
            view.clock = clock;
            sound = gameObject.AddComponent<AudioSource>();
            sound.playOnAwake = false;
            rewardSound = GameAssets.Load<AudioClip>("BattleArena/Audio/level_up");
            CampaignAudio.BindAudio();
            CampaignFirstEpisodeBattle.BindEpisodeBattle();
            CampaignNavigation.BindNavigation();
            view.StageSelected += SquadScreen.ShowSquad;
            view.CampaignAutoBattle.StageAutoBattleRequested += CampaignAutoBattleComponent.RunAutoBattle;
            view.CampaignActivities.ActivitiesRequested += CampaignActivitiesComponent.ShowActivities;
            view.TimePortalView.TimePortalRequested += CampaignTimePortal.ShowTimePortal;
            view.TimePortalView.PortalIslandSelected += CampaignTimePortal.ShowPortalSquad;
            CampaignBossRaid.BindBossRaid();
            CampaignGuardians.BindGuardians();
            CampaignTrials.BindTrialPortal();
            CampaignDungeon.BindDungeon();
            view.FighterToggled += SquadScreen.Toggle;
            view.FightRequested += BattleFlow.StartBattle;
            view.UltimateRequested += BattleFlow.UseUltimate;
            view.BackRequested += CampaignFlow.Back;
            view.ContinueRequested += CampaignFlow.Continue;
            view.RetryRequested += CampaignFlow.Retry;
            view.EquipmentView.InventoryRequested += () => HeroEquipmentScreen.ShowEquipment(inspectingHero);
            view.EquipmentView.InspectEnchantRequested += slot => CampaignEnchanting.OpenEnchanting(CampaignScreen.Equipment,slot);
            CampaignBag.BindBag();
            view.EquipmentView.EquipmentHeroSelected += HeroEquipmentScreen.ShowEquipment;
            view.EquipmentView.EquipSlotRequested += HeroEquipmentScreen.Equip;
            CampaignCrafting.BindCrafting();
            view.EquipmentSourcesView.EquipmentSourceRequested += CampaignItemSourceScreen.OpenItemSources;
            view.EquipmentView.RankPromotionRequested += HeroEquipmentScreen.PromoteRank;
            view.EquipmentView.RankResultClosed += CampaignFlow.Back;
            view.EquipmentView.EquipAllRequested += CampaignEquipmentBatch.ShowEquipAll;
            view.EquipmentView.EquipAllConfirmed += CampaignEquipmentBatch.ConfirmEquipAll;
            view.HeroExperienceView.HeroExperienceRequested += CampaignPotions.OpenHeroExperience;
            view.HeroExperienceView.PotionRequested += CampaignPotions.UsePotion;
            view.CollectionView.CollectionRequested += CampaignCollection.OpenCollection;
            view.CollectionView.CollectionSelected += CampaignCollection.SelectRosterHero;
            view.CollectionView.CollectionPurchase += CampaignCollection.PurchaseHero;
            view.HeroDetailsView.HeroSheetRequested += () => CampaignHeroDetails.ShowHeroSheet(HeroSheetMode.Details);
            view.HeroDetailsView.HeroSheetClosed += CampaignHeroDetails.ReturnToCollection;
            view.HeroDetailsView.StoneSourcesRequested += CampaignHeroDetails.ShowStoneSources;
            view.EnergyPurchaseView.EnergyWindowRequested += () => CampaignEnergyPurchase.ShowEnergyPurchase("");
            view.EnergyPurchaseView.EnergyPurchaseRequested += CampaignEnergyPurchase.BuyCampaignEnergy;
            view.IndividualSkillView.InspectSkillRequested += CampaignSkillDetails.InspectHeroSkill;
            view.HeroDetailsView.StoneQuestClaim += CampaignHeroDetails.ClaimStoneQuest;
            view.HeroDetailsView.StoneStageRequested += CampaignHeroDetails.VisitStoneStage;
            view.CollectionView.QuestsRequested += () =>
            {
                if (current==CampaignScreen.Arena) CampaignWindowNavigation.RememberWindowOrigin(CampaignScreen.Quests, CampaignArena.OpenArena);
                CampaignQuestsScreen.ShowQuests();
            };
            view.QuestView.ClaimQuestRequested += CampaignQuestsScreen.ClaimQuest;
            view.QuestView.ClaimDailyQuestRequested += CampaignQuestsScreen.ClaimDailyReward;
            view.QuestView.DailyChestSelected += CampaignQuestsScreen.OpenDailyChest;
            view.QuestView.DailyObjectiveRequested += CampaignQuestsScreen.VisitDailyObjective;
            view.QuestView.QuestTabSelected += CampaignQuestsScreen.SelectQuestTab;
            CampaignTrophyRoadScreen.BindCampaignTrophyRoad();
            CampaignIntroQuests.BindIntroQuests();
            view.QuestView.TeamRewardAccepted += CampaignQuestsScreen.AcceptTeamReward;
            view.HeroSkillsView.SkillsRequested += () => HeroSkillsScreen.ShowSkills(inspectingHero);
            view.HeroSkillsView.SkillHeroSelected += HeroSkillsScreen.ShowSkills;
            view.HeroSkillsView.TrainSkillRequested += HeroSkillsScreen.TrainSkill;
            view.GuildView.GuildsRequested += CampaignGuildHydra.ShowGuilds;
            CampaignGuildHydra.BindHydra();
            CampaignArena.BindArena();
            fighters = FighterCatalog.Load();
            campaign = CampaignCatalog.Load();
            try
            {
                progress = new CampaignProgress(campaign, profileLocation.Directory, storageFactory, journeyFormat, clock);
                progress.LoginCalendarProgress.RecordLoginVisit();
                if (progress.Profile.Hero(inspectingHero) == null && progress.Profile.heroes.Count > 0)
                    inspectingHero = progress.Profile.heroes[0].unitId;
                CampaignAudio.RestoreAudio();
                if (CampaignProgress.Pending(progress.Profile) && progress.Profile.attempt.IsBossRaid)
                    CampaignBossRaid.ResumeBossRaid();
                else if (CampaignProgress.Pending(progress.Profile) && progress.Profile.attempt.Kind == StageAttemptKind.Dungeon)
                    CampaignDungeon.ResumeDungeon();
                else if (CampaignProgress.Pending(progress.Profile) && progress.Profile.attempt.Kind == StageAttemptKind.GuardianIsland)
                    CampaignGuardians.ResumeGuardian();
                else if (CampaignProgress.Pending(progress.Profile) && progress.Profile.attempt.Kind == StageAttemptKind.TrialPortal)
                    CampaignTrials.ResumeTrial();
                else if (CampaignProgress.Pending(progress.Profile) && progress.Profile.attempt.Kind == StageAttemptKind.TimePortal)
                    CampaignTimePortal.ResumeTimePortal();
                else if (CampaignProgress.Pending(progress.Profile) && progress.Profile.attempt.Kind == StageAttemptKind.SpaceportPractice)
                    CampaignEventNavigation.StartPortDuel(progress.Profile.attempt.portSector);
                else if (CampaignProgress.Pending(progress.Profile) && progress.Profile.attempt.Kind == StageAttemptKind.SpaceportNetwork)
                    CampaignNetworkSpaceport.ResumeNetworkPort();
                else if (CampaignProgress.Pending(progress.Profile) && progress.Profile.attempt.stageId < 0)
                    CampaignArena.StartTraining();
                else if (CampaignProgress.Pending(progress.Profile)
                    && campaign.TryGetStage(progress.Profile.attempt.stageId, out stage))
                    BattleFlow.StartBattle();
                else if (progress.Profile.HydraProgressComponent.PendingHydra != null) CampaignGuildHydra.OpenHydra();
                else if (CampaignFlow.NeedsTutorialEquipment()) CampaignFirstEpisode.FirstEpisodeEquipmentMap();
                else if (progress.CampaignMapStoryComponent.HasBookIntroduction) CampaignFlow.ShowCampaign();
                else if (progress.CampaignMapStoryComponent.HasOpenBookWindow) CampaignNavigation.ReturnToMap();
                else if (CampaignQuestsScreen.OpenEarnedReward()) return;
                else CampaignNavigation.ReturnToMap();
            }
            catch (Exception failure) { CampaignFlow.ShowError(failure); }
        }





        internal void OnDestroy() { CampaignDungeonLeaderboard.dungeonLeaderboardGeneration++; CampaignGuildHydra.hydraGeneration++; CampaignArena.arenaGeneration++; guilds?.Dispose(); CampaignArena.onlineClient?.Dispose(); }
        internal CampaignAudio CampaignAudio => campaignAudioComponent ??= new CampaignAudio(this);
        internal CampaignBossRaid CampaignBossRaid => campaignBossRaidComponent ??= new CampaignBossRaid(this);
        internal CampaignBagQuantum CampaignBagQuantum => campaignBagQuantumComponent ??= new CampaignBagQuantum(this);
        internal CampaignWorkshop CampaignWorkshop => campaignWorkshopComponent ??= new CampaignWorkshop(this);
        internal CampaignIntroQuests CampaignIntroQuests => campaignIntroQuestsComponent ??= new CampaignIntroQuests(this);
        internal CampaignCollection CampaignCollection => campaignCollectionComponent ??= new CampaignCollection(this);
        internal CampaignHeroDetails CampaignHeroDetails => campaignHeroDetailsComponent ??= new CampaignHeroDetails(this);
        internal CampaignTitans CampaignTitans => campaignTitansComponent ??= new CampaignTitans(this);
        internal CampaignFirstEpisode CampaignFirstEpisode => campaignFirstEpisodeComponent ??= new CampaignFirstEpisode(this);
        internal CampaignArena CampaignArena => campaignArenaComponent ??= new CampaignArena(this);
        internal DungeonMarketScreen DungeonMarketScreen => dungeonMarketScreenComponent ??= new DungeonMarketScreen(this);
        internal CampaignTimePortal CampaignTimePortal => campaignTimePortalComponent ??= new CampaignTimePortal(this);
        internal CampaignDungeonLeaderboard CampaignDungeonLeaderboard => campaignDungeonLeaderboardComponent ??= new CampaignDungeonLeaderboard(this);
        internal CityMarketScreen CityMarketScreen => cityMarketScreenComponent ??= new CityMarketScreen(this);
        internal CampaignHiredParty CampaignHiredParty => campaignHiredPartyComponent ??= new CampaignHiredParty(this);
        internal CampaignItemSourceScreen CampaignItemSourceScreen => campaignItemSourceScreenComponent ??= new CampaignItemSourceScreen(this);
        internal CampaignBagRelics CampaignBagRelics => campaignBagRelicsComponent ??= new CampaignBagRelics(this);
        internal CampaignRankResult CampaignRankResult => campaignRankResultComponent ??= new CampaignRankResult(this);
        internal CampaignMercenarySelection CampaignMercenarySelection => campaignMercenarySelectionComponent ??= new CampaignMercenarySelection(this);
        internal CampaignTournamentHistory CampaignTournamentHistory => campaignTournamentHistoryComponent ??= new CampaignTournamentHistory(this);
        internal CampaignSkillDetails CampaignSkillDetails => campaignSkillDetailsComponent ??= new CampaignSkillDetails(this);
        internal CampaignBag CampaignBag => campaignBagComponent ??= new CampaignBag(this);
        internal CampaignBagRunes CampaignBagRunes => campaignBagRunesComponent ??= new CampaignBagRunes(this);
        internal CampaignActivitiesComponent CampaignActivitiesComponent => campaignActivitiesComponentComponent ??= new CampaignActivitiesComponent(this);
        internal CampaignTrophyRoadScreen CampaignTrophyRoadScreen => campaignTrophyRoadScreenComponent ??= new CampaignTrophyRoadScreen(this);
        internal CampaignNetworkSpaceport CampaignNetworkSpaceport => campaignNetworkSpaceportComponent ??= new CampaignNetworkSpaceport(this);
        internal CampaignChapterNoticesComponent CampaignChapterNoticesComponent => campaignChapterNoticesComponentComponent ??= new CampaignChapterNoticesComponent(this);
        internal CampaignNavigation CampaignNavigation => campaignNavigationComponent ??= new CampaignNavigation(this);
        internal CampaignPetBuilding CampaignPetBuilding => campaignPetBuildingComponent ??= new CampaignPetBuilding(this);
        internal CampaignHeroOverview CampaignHeroOverview => campaignHeroOverviewComponent ??= new CampaignHeroOverview(this);
        internal CampaignGuildEvents CampaignGuildEvents => campaignGuildEventsComponent ??= new CampaignGuildEvents(this);
        internal CampaignQuestBattleDialogue CampaignQuestBattleDialogue => campaignQuestBattleDialogueComponent ??= new CampaignQuestBattleDialogue(this);
        internal CampaignEnergyPurchase CampaignEnergyPurchase => campaignEnergyPurchaseComponent ??= new CampaignEnergyPurchase(this);
        internal CampaignArenaChests CampaignArenaChests => campaignArenaChestsComponent ??= new CampaignArenaChests(this);
        internal CampaignPotions CampaignPotions => campaignPotionsComponent ??= new CampaignPotions(this);
        internal CampaignEnchanting CampaignEnchanting => campaignEnchantingComponent ??= new CampaignEnchanting(this);
        internal CampaignTrials CampaignTrials => campaignTrialsComponent ??= new CampaignTrials(this);
        internal CampaignLoginCalendar CampaignLoginCalendar => campaignLoginCalendarComponent ??= new CampaignLoginCalendar(this);
        internal CampaignArenaNetwork CampaignArenaNetwork => campaignArenaNetworkComponent ??= new CampaignArenaNetwork(this);
        internal CampaignQuestsScreen CampaignQuestsScreen => campaignQuestsScreenComponent ??= new CampaignQuestsScreen(this);
        internal CampaignCrafting CampaignCrafting => campaignCraftingComponent ??= new CampaignCrafting(this);
        internal CampaignFirstEpisodeBattle CampaignFirstEpisodeBattle => campaignFirstEpisodeBattleComponent ??= new CampaignFirstEpisodeBattle(this);
        internal CampaignGuildHydra CampaignGuildHydra => campaignGuildHydraComponent ??= new CampaignGuildHydra(this);
        internal CampaignHireMailbox CampaignHireMailbox => campaignHireMailboxComponent ??= new CampaignHireMailbox(this);
        internal CampaignDungeon CampaignDungeon => campaignDungeonComponent ??= new CampaignDungeon(this);
        internal CampaignGuardians CampaignGuardians => campaignGuardiansComponent ??= new CampaignGuardians(this);
        internal CampaignEquipmentBatch CampaignEquipmentBatch => campaignEquipmentBatchComponent ??= new CampaignEquipmentBatch(this);
        internal CampaignTournament CampaignTournament => campaignTournamentComponent ??= new CampaignTournament(this);
        internal CampaignAutoBattleComponent CampaignAutoBattleComponent => campaignAutoBattleComponentComponent ??= new CampaignAutoBattleComponent(this);
        internal CampaignEventNavigation CampaignEventNavigation => campaignEventNavigationComponent ??= new CampaignEventNavigation(this);
        internal CampaignMapStory CampaignMapStory => campaignMapStoryComponent ??= new CampaignMapStory(this);
        internal CampaignWindowNavigation CampaignWindowNavigation => campaignWindowNavigationComponent ??= new CampaignWindowNavigation(this);
        internal CampaignDefeat CampaignDefeat => campaignDefeatComponent ??= new CampaignDefeat(this);
        internal CampaignBossViewComponent CampaignBossViewComponent => campaignBossViewComponentComponent ??= new CampaignBossViewComponent(this);
internal void LateUpdate() { CampaignAudio.LateUpdate(); }
internal void OnApplicationQuit() { CampaignAudio.OnApplicationQuit(); }
        [System.NonSerialized] BattleFlow battleFlowComponent;
        internal BattleFlow BattleFlow => battleFlowComponent ??= new BattleFlow(this);
        [System.NonSerialized] CampaignFlow campaignFlowComponent;
        internal CampaignFlow CampaignFlow => campaignFlowComponent ??= new CampaignFlow(this);
        [System.NonSerialized] HeroCards heroCardsComponent;
        internal HeroCards HeroCards => heroCardsComponent ??= new HeroCards(this);
        [System.NonSerialized] HeroEquipmentScreen heroEquipmentScreenComponent;
        internal HeroEquipmentScreen HeroEquipmentScreen => heroEquipmentScreenComponent ??= new HeroEquipmentScreen(this);
        [System.NonSerialized] HeroSkillsScreen heroSkillsScreenComponent;
        internal HeroSkillsScreen HeroSkillsScreen => heroSkillsScreenComponent ??= new HeroSkillsScreen(this);
        [System.NonSerialized] SquadScreen squadScreenComponent;
        internal SquadScreen SquadScreen => squadScreenComponent ??= new SquadScreen(this);
        void Update() { BattleFlow.Update(); }
    }

    internal enum CampaignScreen { City, World, Campaign, Squad, Battle, Result, CampaignRaidReceipt, Equipment, Skills, Guilds, Collection, CollectionHero, HeroSheet, StoneSources, Quests, TeamReward, EquipAll, Potions, RankResult, Arena, ArenaSquad, ArenaTraining, ArenaOnline, ArenaResult, Crafting, Bag, ItemSale, RelicWindow, SkillDetails, TournamentReplay, EnergyPurchase, TournamentHistory, Activities, TimePortal, PortalSquad, PortalResult, BossRaid, BossRaidSquad, BossRaidResult, HydraHub, HydraSquad, HydraResult, HydraRanking, TrophyRoad, IntroQuests, ItemSources, AudioSettings, GuardianIsland, GuardianSquad, GuardianResult, CityMarket, TrialPortal, TrialSquad, TrialResult, ArenaMarket, ArenaLadder, ArenaChests, Pets, BossRaidChest, DailyChestLoot, Enchanting, Workshop, WorkshopLoot, LoginCalendar, BagPotion, Dungeon, DungeonGate, DungeonSquad, DungeonResult, DungeonChests, DungeonMarket, DungeonLeaders, TitanCollection, TitanCard, MapStory, SecretMission, SecretBook, CityMail, CityValor, Spaceport, ChapterNotice, SpaceportSquad, SpaceportResult, BagFragments, QuantumHeroes, QuantumExchange, HeroOverviewWindow }
}
