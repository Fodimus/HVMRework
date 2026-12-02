#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;
using BattleArena.Infrastructure;
using System.Collections.Generic;
using BattleArena.Campaign;
using BattleArena.Combat;
using System.Security.Cryptography;
using System.Text;
using System.Text.RegularExpressions;
using System.Threading.Tasks;
using BattleArena.Arena.Training;
using BattleArena.Online;
using BattleArena.Pets;
using System.Globalization;
using BattleArena.Portals;
using System.Reflection;
using BattleArena.Collection;
using BattleArena.Dungeon;
using BattleArena.Items;
using BattleArena.Ports;
using BattleArena.Presentation;
using UnityEngine.Rendering;

namespace BattleArena.Verification
{
    // Drives the actual standalone uGUI controls. A second player process verifies recovery.
    public sealed class CampaignPlayerCheck : MonoBehaviour
    {
        internal const int AllianceStage = 112;
        internal static readonly int[] AllianceTeam = { 645, 35, 39, 516, 547 };
        internal const string AuraAttack = "PHYSICAL_DAMAGE", AuraMagic = "MAGIC_STRENGTH",
            AuraArmor = "PHYSICAL_ARMOR", AuraResistance = "MAGIC_RESISTANCE", AuraPenetration = "PHYSICAL_ARMOR_PENETRATION";
        internal static readonly (int unit, string attribute, float bonus)[] AlliedAuraCases =
        {
            (593,AuraAttack,1203), (604,AuraAttack,410), (636,AuraAttack,241),
            (584,AuraMagic,403), (592,AuraMagic,403), (615,AuraMagic,410), (633,AuraMagic,410),
            (18,AuraResistance,41), (623,AuraResistance,121), (651,AuraResistance,243), (100005,AuraResistance,41),
            (571,AuraArmor,42), (22,AuraPenetration,32.8f)
        };
        internal static readonly int[] AlliedAuraTeam = { 571,636,22,584,18 };
        internal string arenaCheck;
        internal string arenaConfirmation;
        internal const int EnergyStage = 39;
        internal static readonly int[] EnergyTeam = { 39, 16, 8, 501, 687 };
        internal static readonly int[] RitualTeam={14,5,21,3,45};
        internal const int CriticalStage=112;
        internal static readonly int[] CriticalTeam={5,554,605,659,586};
        internal const int CriticalShotsStage=113;
        internal static readonly int[] SundayPreparedQuests = { 10, 11, 13, 21, 22, 23, 24, 25, 26, 27 };
        internal static readonly int[] ExpeditionHeroes={1,2,45,4,3};
        internal const int ExpeditionKittyStone=135;
        internal const string ExpeditionEvidence="dungeon-expedition.tsv";
        internal const string ExpeditionWallet="dungeon-expedition-balances.txt";
        internal const string ExpeditionLeaderName="Проводник";
        internal const string DungeonChallengerName="Следопыт";
        internal const int ExpertRaidStage = 2236;
        internal const int FactionStage = 112;
        internal static readonly int[] FactionTeam = { 14, 1, 56, 4, 45 };
        internal static readonly int[] EpisodeRewardItems = {101,102,116};
        internal static readonly int[] HealingTeam={45,545,1,2,4};
        internal const int HealingStage=112;
        internal static readonly int[] IceSummonTeam = { 518, 16, 8, 501, 687 };
        internal const int JokerStage=112;
        internal const int LifeStealStage=112;
        internal const int LoanUnit=4;
        internal const long LoanStartingGold=500000;
        internal static long loginCalendarTestTime;
        internal const int PeriodicStage = 107;
        internal static readonly int[] PeriodicParty = {7, 22, 501, 507, 4};
        internal const int MineStage=55;
        internal const int ownerCheckPet = 5113;
        internal static readonly int[] PhysicalAuraTeam = { 2, 31, 4, 501, 687 };
        internal const int PiercingStage = 109;
        internal static readonly int[] PiercingParty = {38,539,561,1,45};
        internal string folder;
        internal bool reload;
        internal bool verifyTraining;
        internal bool introOnly;
        internal string guildMode, guildName;
        internal string collectionCheck;
        internal string checkMode;
        internal string error;
        internal static readonly int[] FlightArtIds={21,22,31,100,103,121,451,452};
        internal static readonly string[][] FlightArtModes={
            Array.Empty<string>(),new[]{"normal","screen","additive"},new[]{"additive","normal","additive"},
            new[]{"normal","additive"},new[]{"normal","additive"},new[]{"normal","additive","screen","additive","screen","additive"},
            new[]{"additive","normal"},new[]{"additive","multiply","additive","normal","additive"}
        };
        internal const int WoundsStage = 122;
        internal const long WoundsStartingGold = 250000;
        internal static readonly int[] WoundsParty = { 4, 1, 2, 45, 8 };
        internal const int RecoveryStage=111;
        internal const int ScreamerStage=75;
        internal int recordedBookClips;
        internal static readonly string[] ExpectedBookIntro = {
            "Книга на адском наречии, хм..", "Вам никогда не проникнуть в тайны этого фолианта!",
            "Да? А я, кажется, знаю, кто может нам помочь!"
        };
        internal static readonly int[] StarterFigureParty = { 1, 2, 45, 4, 646 };
        internal static readonly int[] DetailedFigureParty = { 7, 11, 19, 25, 39 };
        internal const int BypassStage = 145, Ranger = 649, RapidFire = 6490, BypassUpgrade = 6495;
        internal static readonly int[] BypassParty = { 1, Ranger, 45, 4, 2 };
        internal const int InjuryStage = 120;
        internal const long InjuryStartingCoins = 250000;
        internal static readonly int[] InjuryTeam = { 1, 9, 45, 4, 2 };
        internal const int UtilityPetStage = 107;
        internal static readonly int[] UtilityParty = { 9, 619, 1, 2, 45 };
        internal const int VampireStage = 90;
        internal static readonly int[] VampireParty = {580, 1};
        internal const long PetFirstDeparture = 1728000000L + 20 * 3600;
        internal static readonly int[] PetCheckHeroes = { 1, 2, 4, 8, 45 };

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
internal static void Install()
        {
            var args = Environment.GetCommandLineArgs();
            int mode = Array.IndexOf(args, "-arena-player-check");
            int profile = Array.IndexOf(args, "-arena-verification-profile");
            if (mode < 0 || mode + 1 >= args.Length || profile < 0 || profile + 1 >= args.Length
                || !Guid.TryParse(args[profile + 1], out var id)) return;
            // Verification windows run unattended and can lose focus to another test client.
            Application.runInBackground = true;
            var runner = new GameObject("Campaign Player Check").AddComponent<CampaignPlayerCheck>();
            runner.folder = Path.Combine(Application.temporaryCachePath, "BattleArenaVerification", id.ToString("N"));
            runner.checkMode = args[mode+1];
            if(runner.checkMode.StartsWith("arena-chest-",StringComparison.Ordinal) || runner.checkMode.StartsWith("arena-unrated-",StringComparison.Ordinal)) runner.CampaignArenaChestCheck.PrepareArenaChestCheck();
            if(runner.checkMode.StartsWith("hero-overview") && runner.checkMode!="hero-overview-cold") runner.CampaignHeroOverviewCheck.PrepareHeroOverview();
            if(runner.checkMode.StartsWith("campaign-short-squad",StringComparison.Ordinal)) runner.CampaignShortSquadCheck.PrepareShortCampaignSquad();
            if(runner.checkMode.StartsWith("campaign-defeat-")) runner.CampaignDefeatCheck.PrepareCampaignDefeat();
            if(runner.checkMode.StartsWith("hydra-ranking",StringComparison.Ordinal)) runner.CampaignHydraRankingCheck.PrepareHydraRankingCheck();
            if(runner.checkMode=="hero-sheet-windows") runner.CampaignHeroSheetWindowsCheck.PrepareHeroSheetWindows();
            if(runner.checkMode=="unowned-heroes") runner.CampaignUnownedHeroCheck.PrepareUnownedHeroes();
            if(runner.checkMode=="hero-card-interactions") runner.CampaignHeroCardInteractionsCheck.PrepareHeroCardInteractions();
            if(runner.checkMode=="hero-equipment-dialogs") runner.CampaignHeroEquipmentDialogsCheck.PrepareHeroEquipmentDialogs();
            if(runner.checkMode.StartsWith("campaign-stage-list-",StringComparison.Ordinal)) runner.CampaignStageListCheck.PrepareCampaignStageList();
            if(runner.checkMode=="campaign-atlas-tour") runner.CampaignRegionAtlasCheck.PrepareRegionAtlas();
            if(runner.checkMode.StartsWith("chapter-notice-",StringComparison.Ordinal)) runner.CampaignChapterNoticeCheck.PrepareChapterNotice();
            if (runner.checkMode.StartsWith("episode-first-map-cityevents",StringComparison.Ordinal))
                runner.CityEventPlayerCheck.PrepareCityEvents();
            if (runner.CampaignQuestBattleDialogueCheck.QuestStoryCheck && (runner.checkMode.EndsWith("-auto",StringComparison.Ordinal) || runner.checkMode.EndsWith("-click",StringComparison.Ordinal)))
                runner.CampaignQuestBattleDialogueCheck.PrepareQuestBattleStory();
            if (runner.checkMode=="episode-first-map-book-expired") runner.CampaignSecretMissionCheck.PrepareExpiredBook();
            if (runner.checkMode=="episode-first-map-book-complete") runner.CampaignSecretMissionCheck.PrepareBookBoundary(240);
            if (runner.checkMode=="episode-first-map-book-track") runner.CampaignSecretMissionCheck.PrepareBookBoundary(240);
            const string partialBook="episode-first-map-book-partial";
            if (runner.checkMode.StartsWith(partialBook,StringComparison.Ordinal) &&
                int.TryParse(runner.checkMode.Substring(partialBook.Length),out int bookStars)) runner.CampaignSecretMissionCheck.PrepareBookBoundary(bookStars);
            if (runner.checkMode=="episode-first-map-book-boundary12" || runner.checkMode=="episode-first-map-book-boundary15")
                runner.CampaignSecretMissionCheck.PrepareBookBoundary(runner.checkMode.EndsWith("12",StringComparison.Ordinal)?12:15);
            runner.CampaignTrialPortalCheck.SetIslandVerificationCalendar();
            if (runner.checkMode.StartsWith("titan-collection",StringComparison.Ordinal)) runner.CampaignTitanCollectionCheck.PrepareTitanCollection();
            if (runner.checkMode is "pet-building-owner" or "pet-building-locked") runner.CampaignPetOwnerCheck.PreparePetOwnerCheck();
            if (runner.checkMode == "pet-building-open") runner.PetBuildingCheck.PreparePetBuildingCheck();
            if (runner.checkMode == "pet-bombardier") runner.CampaignPetMineCheck.PreparePetMineCheck();
            if (runner.checkMode == "pet-octopus") runner.CampaignPetOctopusCheck.PreparePetOctopusCheck();
            if (runner.checkMode == "pet-magnetic") runner.CampaignPetMagneticCheck.PrepareMagneticCheck();
            if (runner.checkMode=="bag-sale") runner.CampaignBagSaleCheck.PrepareBagSale();
            if (runner.checkMode.StartsWith("bag-runes",StringComparison.Ordinal)) runner.CampaignBagRunesCheck.PrepareBagRunes();
            if (runner.checkMode=="bag-fragments") runner.CampaignBagFragmentsCheck.PrepareFragmentStacks();
            if (runner.checkMode=="bag-quantum") runner.CampaignBagQuantumCheck.PrepareQuantumStacks();
            if (runner.checkMode.StartsWith("bag-relics-",StringComparison.Ordinal)) runner.CampaignBagRelicCheck.PrepareRelicBag();
            if (runner.checkMode.StartsWith("bag-item-",StringComparison.Ordinal)) runner.CampaignBagItemDetailsCheck.PrepareBagItemDetails();
            if (runner.checkMode.StartsWith("hero-owned-tabs-",StringComparison.Ordinal)) runner.CampaignOwnedHeroTabsCheck.PrepareOwnedHeroTabs();
            if (runner.checkMode == "hero-appearances") runner.CampaignOwnedHeroTabsCheck.PrepareUnlockedWardrobe();
            if (runner.checkMode.StartsWith("hero-roster-",StringComparison.Ordinal)) runner.CampaignHeroRosterCheck.PrepareHeroRosterCheck();
            if (runner.checkMode is "bag-dose" or "bag-dose-pet" or "feature-windows") runner.CampaignBagPotionCheck.PrepareBagDose();
            if (runner.checkMode=="dungeon-expedition") runner.CampaignDungeonExpeditionCheck.PrepareDungeonExpedition();
            else if (runner.checkMode!="dungeon-expedition-restore" && runner.checkMode.StartsWith("dungeon-",StringComparison.Ordinal))
                runner.CampaignDungeonCheck.PrepareDungeonCheck();
            if (runner.checkMode is "pet-cat-aura" or "pet-fly-aura" or "pet-pixie-aura" or "pet-bowie-aura") runner.CampaignTaggedPetAuraCheck.PrepareTaggedPetCampaign();
            if (runner.CampaignUtilityPetCheck.UtilityPetScenario) runner.CampaignUtilityPetCheck.PrepareUtilityPetCampaign();
            if (runner.checkMode is "login-calendar" or "login-calendar-restore") runner.CampaignLoginCalendarCheck.PrepareLoginCalendar();
            if (runner.checkMode == "combat-joker") runner.CampaignJokerPlayerCheck.PrepareJokerPlayerCheck();
            if (runner.checkMode == "combat-accuracy") runner.CampaignPhysicalAccuracyCheck.PrepareAccuracyPlayerCheck();
            if (runner.checkMode == "combat-critical") runner.CampaignCriticalPlayerCheck.PrepareCriticalPlayerCheck();
            if (runner.checkMode == "combat-raven-wounds") runner.CampaignRavenWoundsPlayerCheck.PrepareRavenWoundsPlayer();
            if (runner.checkMode is "combat-flipper" or "combat-jetti") runner.CampaignCriticalAuraPartyCheck.PrepareCriticalAuraParty();
            if (runner.checkMode == "combat-critical-shots") runner.CampaignCriticalShotsCheck.PrepareCriticalShotsCheck();
            if (runner.checkMode == "combat-lifesteal") runner.CampaignLifeStealPlayerCheck.PrepareLifeStealPlayerCheck();
            if (runner.checkMode == "combat-faction") runner.CampaignFactionPlayerCheck.PrepareFactionPlayerCheck();
            if (runner.checkMode == "combat-alliance") runner.CampaignAlliancePlayerCheck.PrepareAlliancePlayerCheck();
            if (runner.checkMode == "combat-recovery") runner.CampaignRecoveryPlayerCheck.PrepareRecoveryCheck();
            if (runner.checkMode == "combat-healing") runner.CampaignHealingPlayerCheck.PrepareHealingPlayerCheck();
            if (runner.checkMode == "combat-nosferatu") runner.CampaignNosferatuPlayerCheck.PrepareNosferatuPlayerCheck();
            if (runner.checkMode == "pet-screamer") runner.CampaignScreamerPlayerCheck.PrepareScreamerPlayerCheck();
            if (runner.checkMode == "arena-early-access" || runner.checkMode == "arena-below-access")
                runner.CampaignArenaEarlyAccessCheck.PrepareArenaEarlyAccess();
            if (runner.checkMode.StartsWith("campaign-hire-",StringComparison.Ordinal)) runner.CampaignHireUiCheck.PrepareCampaignHireUi();
            if (runner.checkMode.StartsWith("campaign-loan-",StringComparison.Ordinal)) runner.CampaignLoanCheck.PrepareCampaignLoan();
            if (runner.checkMode == "expert-raid") runner.CampaignExpertRaidCheck.PrepareExpertRaid();
            if (runner.checkMode == "stage-autobattle-series") runner.CampaignStageAutoBattleCheck.PrepareStageAutoBattleSeries();
            if (runner.checkMode == "campaign-trophy-road") runner.CampaignTrophyRoadCheck.PrepareCampaignTrophyRoadCheck();
            if (runner.checkMode == "equipment-sources") runner.CampaignEquipmentSourcesCheck.PrepareEquipmentSources();
            if (runner.checkMode == "world-navigation-late") runner.CampaignNavigationCheck.PrepareLateWorldMap();
            if (runner.checkMode == "intro-quests") runner.CampaignIntroQuestCheck.PrepareIntroQuestCheck();
            if (runner.checkMode == "combat-physical-aura") runner.CampaignPhysicalAuraCheck.PreparePhysicalAuraCheck();
            if (runner.checkMode == "combat-allied-auras") runner.CampaignAlliedAuraCheck.PrepareAlliedAuraCheck();
            if (runner.checkMode == "combat-raven") runner.CampaignRavenCheck.PrepareRavenCheck();
            if (runner.checkMode == "combat-role-strikes") runner.CampaignRoleStrikeCheck.PrepareRoleStrikeCheck();
            if (runner.checkMode == "combat-projectiles") runner.CampaignProjectileCheck.PrepareProjectileCheck();
            if (runner.checkMode == "campaign-early-arrows" || runner.checkMode == "campaign-cold-arrow")
                runner.CampaignEarlyArrowCheck.PrepareEarlyArrowCheck();
            if (runner.checkMode == "combat-death-effects") runner.CampaignDeathEffectCheck.PrepareDeathEffectCheck();
            if (runner.checkMode == "combat-periodic") runner.CampaignPeriodicCheck.PreparePeriodicCampaign();
            if (runner.checkMode == "daily-trials") runner.CampaignTrialPortalCheck.PrepareTrialCheck();
            if (runner.checkMode == "island-catalog") runner.CampaignTrialPortalCheck.PrepareTrialCheck();
            if (runner.checkMode == "combat-hostile-aura") runner.CampaignHostileAuraCheck.PrepareHostileAuraCheck();
            if (runner.checkMode is "trial-portal" or "trial-portal-locked" or "trial-portal-enter" or "trial-portal-city") runner.CampaignTrialPortalCheck.PrepareTrialCheck();
            if (runner.checkMode == "combat-knockback") runner.CampaignKnockbackCheck.PrepareKnockbackCheck();
            if (runner.checkMode == "city-market") runner.CampaignCityMarketCheck.PrepareCityMarketCheck();
            if (runner.checkMode is "guardian-island" or "guardian-island-locked" or "guardian-island-enter") runner.CampaignGuardianIslandCheck.PrepareGuardianCheck();
            if (runner.checkMode == "boss-raid-win" || runner.checkMode == "boss-raid-loss" ||
                runner.checkMode == "boss-raid-locked" || runner.checkMode == "boss-raid-enter" ||
                runner.checkMode == "boss-chest-open") runner.CampaignBossRaidCheck.PrepareBossRaidCheck();
            if (runner.checkMode == "daily-quests") runner.CampaignDailyQuestCheck.PrepareDailyQuestCheck();
            if (runner.checkMode == "workshop-open") runner.CampaignWorkshopCheck.PrepareWorkshop();
            if (runner.checkMode == "enchant-equipment") runner.CampaignEnchantPlayerCheck.PrepareEnchantPlayerCheck();
            if (runner.checkMode is "daily-chest-open" or "daily-chest-restore" or "daily-chest-royal" or "daily-chest-royal-restore")
            {
                BattleArena.Portals.IslandRules.UseVerificationDay(20786);
                if (runner.checkMode == "daily-chest-open") runner.CampaignDailyChestPlayerCheck.PrepareDailyChestPlayerCheck();
                if (runner.checkMode == "daily-chest-royal") runner.CampaignDailyChestRoyalCheck.PrepareDailyChestRoyal();
            }
            if (runner.checkMode == "ice-summon") runner.CampaignIceSummonCheck.PrepareIceSummonCheck();
            if (runner.checkMode == "portal-enter" || runner.checkMode == "portal-loss")
                runner.CampaignTimePortalCheck.PrepareTimePortalCheck();
            if (runner.checkMode is "skill-figures" or "skill-figure-detail") runner.CampaignSkillFigureCheck.PrepareSkillFigureCheck();
            if (runner.checkMode == "combat-stunning-strikes") runner.CampaignStunningStrikesCheck.PrepareStunningStrikesCheck();
            if (runner.checkMode is "campaign-interrupt-magic" or "campaign-interrupt-physical")
                runner.CampaignInterruptPartyCheck.PrepareInterruptParty();
            if (runner.checkMode == "combat-piercing") runner.CampaignPiercingCheck.PreparePiercingCheck();
            if (runner.checkMode == "combat-ultimate-injury") runner.CampaignUltimateInjuryCheck.PrepareUltimateInjury();
            if (runner.checkMode == "combat-ultimate-bypass") runner.CampaignUltimateBypassCheck.PrepareUltimateBypass();
            if (runner.checkMode == "combat-enchantress-volley") runner.CampaignUltimateBypassCheck.PrepareUltimateBypass(697);
            if (runner.checkMode == "combat-vampire-touch") runner.CampaignVampireTouchCheck.PrepareVampireTouchCheck();
            if(runner.checkMode=="equipment-craft") runner.CampaignCraftingPlayerCheck.PrepareEquipmentCraftingCheck();
            if(runner.checkMode=="team-spirit") runner.CampaignTeamSpiritQuestCheck.PrepareTeamSpiritQuestCheck();
            if(runner.checkMode=="combat-energy") runner.CampaignCombatEnergyCheck.PrepareCombatEnergyCheck();
            if(runner.checkMode=="merlin-beam") runner.CampaignMerlinBeamCheck.PrepareMerlinBeamCheck();
            if(runner.checkMode=="energy-purchase") runner.CampaignEnergyPurchaseCheck.PrepareEnergyPurchaseCheck();
            if(runner.checkMode == "tournament-left" || runner.checkMode == "tournament-right" || runner.checkMode == "tournament-locked")
                runner.CampaignTournamentCheck.PrepareTournamentCheck();
            runner.reload = args[mode + 1] == "reload";
            runner.verifyTraining = args[mode + 1] == "trained";
            runner.introOnly = args[mode + 1] == "intro-only";
            if(args[mode+1]=="arena-campaign-entry") runner.arenaCheck=args[mode+1];
            if(args[mode+1]=="campaign-boss") runner.arenaCheck=args[mode+1];
            if (args[mode + 1] == "arena-train" || args[mode + 1] == "arena-camp-finish" || args[mode + 1] == "arena-restore" ||
                args[mode + 1] == "arena-pvp-left" || args[mode + 1] == "arena-pvp-right" ||
                args[mode + 1] == "arena-pvp-interrupt" || args[mode + 1] == "arena-pvp-resume" ||
                args[mode + 1] == "arena-unrated-left" || args[mode + 1] == "arena-unrated-right" ||
                args[mode + 1] == "arena-unrated-queue" || args[mode + 1] == "arena-unrated-cancel" ||
                args[mode + 1] == "arena-previous")
                runner.arenaCheck = args[mode + 1];
            if (args[mode + 1] == "quest-path" || args[mode + 1] == "quest-restore" ||
                args[mode + 1] == "rank-path" || args[mode + 1] == "rank-restore" ||
                args[mode + 1] == "skill-quest" || args[mode + 1] == "skill-quest-restore" ||
                args[mode + 1]=="raven-rematch" || args[mode + 1]=="potion-quest" || args[mode + 1]=="potion-restore")
                runner.collectionCheck = args[mode + 1];
            if (args[mode + 1].StartsWith("guild-", StringComparison.Ordinal))
            {
                int fixture = Array.IndexOf(args, "-arena-guild-fixture");
                if (fixture < 0 || fixture + 1 >= args.Length || !Guid.TryParse(args[fixture + 1], out var runId))
                    throw new ArgumentException("Guild verification needs a fixture GUID.");
                runner.guildMode = args[mode + 1];
                runner.guildName = "Гильдия " + runId.ToString("N").Substring(0, 10);
                if(!File.Exists(Path.Combine(runner.folder,"campaign-v1.json")))
                    ProfileStores.OpenJourney(runner.folder,()=>PlayerJourney.Create(Campaign.CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
                    {
                        p.introductoryBattleWon=true;
                        p.sideIntroductionLinesRead=2;
                        p.teamLevel=runner.guildMode=="guild-locked"?9:10;
                        foreach(int stage in new[]{1,2}) if(!p.completedStages.Contains(stage)) p.completedStages.Add(stage);
                        p.gems=230;
                        p.Hero(1).equipment=new[]{102};
                        p.landingMap=Campaign.LandingMap.City;
                    });
                runner.CampaignGuildExpeditionShopCheck.PrepareGuildExpeditionShopCheck();
            }
        }

        internal IEnumerator SelectedScenario()
        {
            if(checkMode.StartsWith("campaign-stage-list-",StringComparison.Ordinal)) return CampaignStageListCheck.CampaignStageListScenario();
            if(checkMode.StartsWith("hydra-ranking-events-",StringComparison.Ordinal)) return CampaignGuildEventsCheck.RunGuildEventsCheck();
            if(checkMode.StartsWith("bag-relics-sockets",StringComparison.Ordinal)) return CampaignBagRelicCheck.RelicSocketScenario();
            if(checkMode.StartsWith("hero-sheet-windows",StringComparison.Ordinal)) return CampaignHeroSheetWindowsCheck.HeroSheetWindowsScenario();
            if(checkMode is "unowned-heroes" or "unowned-heroes-restore") return CampaignUnownedHeroCheck.UnownedHeroesScenario();
            if(checkMode.StartsWith("hero-card-interactions",StringComparison.Ordinal)) return CampaignHeroCardInteractionsCheck.HeroCardInteractions();
            if(checkMode.StartsWith("hero-equipment-dialogs",StringComparison.Ordinal)) return CampaignHeroEquipmentDialogsCheck.HeroEquipmentDialogsScenario();
            if(checkMode.StartsWith("campaign-hire-",StringComparison.Ordinal)) return CampaignHireUiCheck.CampaignHireUiScenario();
            if(checkMode.StartsWith("campaign-loan-",StringComparison.Ordinal)) return CampaignLoanCheck.CampaignLoanScenario();
            if(checkMode is "campaign-atlas-tour" or "campaign-atlas-restore") return CampaignRegionAtlasCheck.RegionAtlasScenario();
            if (checkMode.StartsWith("episode-first-map-book-partial",StringComparison.Ordinal) ||
                checkMode.StartsWith("episode-first-map-book-track",StringComparison.Ordinal)) return CampaignFirstEpisodeCaptureCheck.FirstEpisodeCaptureScenario();
            if(checkMode.StartsWith("chapter-notice-",StringComparison.Ordinal)) return CampaignChapterNoticeCheck.ChapterNoticeScenario();
            if(CampaignQuestBattleDialogueCheck.QuestStoryCheck || checkMode.StartsWith("episode-first-map-cityevents",StringComparison.Ordinal)) return CampaignFirstEpisodeCaptureCheck.FirstEpisodeCaptureScenario();
            switch(checkMode)
            {
                case "hydra-ranking": case "hydra-ranking-reopen": return CampaignHydraRankingCheck.RunHydraRankingCheck();
                case "hero-overview": case "hero-overview-cold": case "hero-overview-paragon-locked": case "hero-overview-paragon-open":
                case "hero-overview-rating-1": case "hero-overview-rating-2": return CampaignHeroOverviewCheck.HeroOverviewScenario();
                case "campaign-short-squad": case "campaign-short-squad-full": return CampaignShortSquadCheck.RunShortCampaignSquad();
                case "campaign-defeat-next": case "campaign-defeat-skills": case "campaign-defeat-cold": return CampaignDefeatCheck.RunCampaignDefeat();
                case "arena-chest-rush": case "arena-chest-rush-restore": return CampaignArenaChestCheck.ArenaChestScenario();
                case "pet-building-locked": case "pet-building-owner": case "pet-building-owner-restore": return CampaignPetOwnerCheck.PetOwnerScenario();
                case "pet-building-open": case "pet-building-resume": case "pet-building-restore": return PetBuildingCheck.PetBuildingScenario();
                case "pet-bombardier": case "pet-bombardier-resume": case "pet-bombardier-restore": return CampaignPetMineCheck.PetMineScenario();
                case "pet-octopus": return CampaignPetOctopusCheck.PetOctopusScenario();
                case "pet-magnetic": return CampaignPetMagneticCheck.MagneticScenario();
                case "pet-cat-aura": case "pet-fly-aura": case "pet-pixie-aura": case "pet-bowie-aura": return CampaignTaggedPetAuraCheck.TaggedPetCampaign();
                case "login-calendar": case "login-calendar-restore": return CampaignLoginCalendarCheck.LoginCalendarScenario();
                case "combat-joker": return CampaignJokerPlayerCheck.JokerPlayerScenario();
                case "combat-accuracy": return CampaignPhysicalAccuracyCheck.AccuracyPlayerScenario();
                case "combat-critical": return CampaignCriticalPlayerCheck.CriticalPlayerScenario();
                case "combat-critical-shots": return CampaignCriticalShotsCheck.CriticalShotsScenario();
                case "combat-lifesteal": return CampaignLifeStealPlayerCheck.LifeStealPlayerScenario();
                case "combat-faction": return CampaignFactionPlayerCheck.FactionPlayerScenario();
                case "combat-alliance": return CampaignAlliancePlayerCheck.AlliancePlayerScenario();
                case "combat-recovery": return CampaignRecoveryPlayerCheck.RecoveryScenario();
                case "combat-healing": return CampaignHealingPlayerCheck.HealingPlayerScenario();
                case "combat-nosferatu": return CampaignNosferatuPlayerCheck.NosferatuPlayerScenario();
                case "pet-screamer": return CampaignScreamerPlayerCheck.ScreamerPlayerScenario();
                case "arena-early-access": case "arena-below-access": return CampaignArenaEarlyAccessCheck.ArenaEarlyAccessScenario();
                case "expert-raid": case "expert-raid-cold": return CampaignExpertRaidCheck.ExpertRaidScenario();
                case "stage-autobattle-series": return CampaignStageAutoBattleCheck.StageAutoBattleSeriesScenario();
                case "campaign-trophy-road": case "campaign-trophy-road-restore": return CampaignTrophyRoadCheck.RunCampaignTrophyRoadCheck();
                case "equipment-sources": case "equipment-sources-restore": return CampaignEquipmentSourcesCheck.EquipmentSourcesScenario();
                case "world-navigation": case "world-navigation-late": case "world-navigation-resume": return CampaignNavigationCheck.RunWorldNavigation();
                case "intro-quests": case "intro-quests-restore": return CampaignIntroQuestCheck.RunIntroQuestCheck();
                case "combat-physical-aura": return CampaignPhysicalAuraCheck.RunPhysicalAuraCheck();
                case "combat-allied-auras": return CampaignAlliedAuraCheck.RunAlliedAuraCheck();
                case "combat-raven": return CampaignRavenCheck.RunRavenCheck();
                case "combat-raven-wounds": case "combat-raven-wounds-restore": return CampaignRavenWoundsPlayerCheck.RavenWoundsPlayerScenario();
                case "pet-lucky-penetration": case "pet-kotsume-penetration": return CampaignUtilityPetCheck.UtilityPetCampaign();
                case "titan-collection": case "titan-collection-locked": return CampaignTitanCollectionCheck.TitanCollectionScenario();
                case "combat-flipper": case "combat-jetti": case "combat-flipper-restore": return CampaignCriticalAuraPartyCheck.CriticalAuraPartyScenario();
                case "combat-role-strikes": return CampaignRoleStrikeCheck.RunRoleStrikeCheck();
                case "combat-projectiles": return CampaignProjectileCheck.RunProjectileCheck();
                case "campaign-early-arrows": case "campaign-cold-arrow": return CampaignEarlyArrowCheck.EarlyArrowScenario();
                case "projectile-art-v27": return CampaignProjectileArtCheckComponent.ProjectileArtScenario();
                case "episode-first-capture": case "episode-first-restore": return CampaignFirstEpisodeCaptureCheck.FirstEpisodeCaptureScenario();
                case "episode-first-map-story": case "episode-first-map-resume": case "episode-first-map-settled":
                case "episode-first-map-stage2":
                case "episode-first-map-hunter-auto": case "episode-first-map-hunter-click":
                case "episode-first-map-hunter-resume": case "episode-first-map-hunter-replay":
                case "episode-first-map-raven-auto":
                case "episode-first-map-book-win": case "episode-first-map-book-read":
                case "episode-first-map-book-reopen": case "episode-first-map-book-expired":
                case "episode-first-map-book-reader-resume":
                case "episode-first-map-book-complete": case "episode-first-map-book-complete-cold":
                case "episode-first-map-book-boundary12": case "episode-first-map-book-boundary12-cold":
                case "episode-first-map-book-boundary15": case "episode-first-map-book-boundary15-cold":
                    return CampaignFirstEpisodeCaptureCheck.FirstEpisodeCaptureScenario();
                case "combat-death-effects": return CampaignDeathEffectCheck.RunDeathEffectCheck();
                case "combat-periodic": case "combat-periodic-restore": return CampaignPeriodicCheck.PeriodicCampaignScenario();
                case "arena-chest-start": case "arena-chest-peer": case "arena-chest-claim": case "arena-chest-restore": return CampaignArenaChestCheck.ArenaChestScenario();
                case "arena-souls": case "arena-souls-cold": case "arena-souls-progress": return CampaignArenaChestCheck.ArenaSoulScenario();
                case "daily-trials": case "daily-trials-restore": return CampaignTrialPortalCheck.DailyTrialQuestScenario();
                case "island-catalog": case "island-catalog-restore": return CampaignTrialPortalCheck.IslandCatalogScenario();
                case "island-legacy-time": case "island-legacy-trial": return CampaignIslandUpgradeCheck.IslandUpgradeScenario();
                case "island-final-tiers": return RunIslandFinalTiers();
                case "combat-hostile-aura": return CampaignHostileAuraCheck.RunHostileAuraCheck();
                case "arena-economy-store": case "arena-economy-restore": case "arena-economy-peer": return CampaignArenaEconomyCheck.ArenaEconomyScenario();
                case "trial-portal": case "trial-portal-enter": case "trial-portal-locked":
                case "trial-portal-resume": case "trial-portal-restore": case "trial-portal-city": return CampaignTrialPortalCheck.TrialPortalScenario();
                case "combat-knockback": return CampaignKnockbackCheck.RunKnockbackCheck();
                case "city-market": case "city-market-restore": return CampaignCityMarketCheck.CityMarketScenario();
                case "audio-settings": case "audio-settings-restore": return CampaignAudioCheck.AudioScenario();
                case "guardian-island": case "guardian-island-locked": case "guardian-island-enter":
                case "guardian-island-restore": case "guardian-island-resume": return CampaignGuardianIslandCheck.GuardianScenario();
                case "hydra-start": case "hydra-enter": case "hydra-finish": case "hydra-claim": case "hydra-restore":
                    return CampaignHydraCheck.RunHydraCheck();
                case "boss-raid-win": case "boss-raid-loss": case "boss-raid-locked": case "boss-raid-enter":
                case "boss-raid-resume": case "boss-raid-restore": case "boss-chest-open": case "boss-chest-restore":
                    return CampaignBossRaidCheck.BossRaidScenario();
                case "daily-quests": case "daily-restore": return CampaignDailyQuestCheck.RunDailyQuestCheck();
                case "enchant-equipment": case "enchant-equipment-restore": return CampaignEnchantPlayerCheck.EnchantPlayerScenario();
                case "daily-chest-open": case "daily-chest-restore": return CampaignDailyChestPlayerCheck.RunDailyChestPlayerCheck();
                case "daily-chest-royal": case "daily-chest-royal-restore": return CampaignDailyChestRoyalCheck.DailyChestRoyalScenario(checkMode);
                case "workshop-open": case "workshop-restore": return CampaignWorkshopCheck.WorkshopScenario();
                case "daily-arena-receipt": return CampaignArenaDailyReceiptCheck.DailyArenaReceiptScenario();
                case "ice-summon": return CampaignIceSummonCheck.IceSummonScenario();
                case "arena-ice-replay": return CampaignArenaIceReplayCheck.ArenaIceReplayScenario();
                case "stage-autobattle": case "stage-autobattle-restore": return CampaignStageAutoBattleCheck.StageAutoBattleScenario();
                case "portal-locked": case "portal-enter": case "portal-resume": case "portal-restore":
                case "portal-loss": return CampaignTimePortalCheck.TimePortalScenario();
                case "tournament-left": case "tournament-right": case "tournament-restore": case "tournament-locked":
                    return CampaignTournamentCheck.RunTournamentCheck();
                case "tournament-history-restore": return CampaignTournamentHistoryCheck.TournamentHistoryRestoreScenario();
                case "tournament-next-left": case "tournament-next-right": return CampaignTournamentHistoryCheck.StartSecondTournamentCheck();
                case "merlin-beam": return CampaignMerlinBeamCheck.MerlinBeamScenario();
                case "energy-purchase": case "energy-purchase-restore": return CampaignEnergyPurchaseCheck.EnergyPurchaseScenario();
                case "evolution-path":
                case "evolution-restore": return CampaignEvolutionCheck.EvolutionScenario(checkMode);
                case "art-roster": return CampaignArtRosterCheck.ArtRosterScenario();
                case "skill-figures": case "skill-figure-detail": return CampaignSkillFigureCheck.SkillFigureScenario();
                case "combat-stunning-strikes": return CampaignStunningStrikesCheck.StunningStrikesScenario();
                case "campaign-interrupt-magic": case "campaign-interrupt-physical": return CampaignInterruptPartyCheck.InterruptPartyScenario();
                case "combat-piercing": return CampaignPiercingCheck.PiercingScenario();
                case "combat-ultimate-injury": return CampaignUltimateInjuryCheck.UltimateInjuryScenario();
                case "combat-ultimate-injury-restore": return CampaignUltimateInjuryCheck.UltimateInjuryRestoreScenario();
                case "combat-ultimate-bypass": return CampaignUltimateBypassCheck.UltimateBypassScenario();
                case "combat-ultimate-bypass-restore": return CampaignUltimateBypassCheck.UltimateBypassRestoreScenario();
                case "combat-enchantress-volley": return CampaignUltimateBypassCheck.EnchantressVolleyScenario();
                case "combat-vampire-touch": return CampaignVampireTouchCheck.VampireTouchScenario();
                case "cast-roster": return CampaignCastRosterCheck.CastRosterScenario();
                case "team-spirit":
                case "team-spirit-restore": return CampaignTeamSpiritQuestCheck.RunTeamSpiritQuestCheck();
                case "combat-targets": return CombatTargetCheckComponent.CombatTargetsScenario();
                case "combat-energy": return CampaignCombatEnergyCheck.CombatEnergyScenario();
                case "collection-skills": return CampaignCollectionSkillCheck.CollectionSkillScenario();
                case "bag-item-claw":
                case "bag-item-selection": return CampaignBagItemDetailsCheck.BagItemDetailsScenario();
                case "hero-owned-tabs-14":
                case "hero-owned-tabs-15":
                case "hero-owned-tabs-unlocked": return CampaignOwnedHeroTabsCheck.OwnedHeroTabsScenario();
                case "hero-roster-low":
                case "hero-roster-empty":
                case "hero-roster-filters": return CampaignHeroRosterCheck.HeroRosterScenario();
                case "hero-appearances": return CampaignHeroAppearancesCheck.HeroAppearancesScenario();
                case "collection-injury": return CampaignCollectionSkillCheck.CollectionInjuryScenario();
                case "collection-bypass": return CampaignCollectionSkillCheck.CollectionBypassScenario();
                case "equipment-craft": return CampaignCraftingPlayerCheck.EquipmentCraftingScenario();
                case "feature-windows": return CampaignFeatureWindowCheck.FeatureWindowScenario();
                case "bag-dose": case "bag-dose-restore": case "bag-dose-pet": return CampaignBagPotionCheck.BagDoseScenario();
                case "bag-runes": case "bag-runes-cold": return CampaignBagRunesCheck.BagRunesScenario();
                case "bag-fragments": case "bag-fragments-restore": return CampaignBagFragmentsCheck.BagFragmentsScenario();
                case "bag-quantum": case "bag-quantum-cold": return CampaignBagQuantumCheck.BagQuantumScenario();
                case "bag-relics-locked": case "bag-relics-empty": case "bag-relics-owned": case "bag-relics-cold": return CampaignBagRelicCheck.RelicBagScenario();
                case "dungeon-locked": case "dungeon-enter": case "dungeon-reopen": case "dungeon-loot":
                case "dungeon-retry": case "dungeon-restore": case "dungeon-upper":
                case "dungeon-visits": case "dungeon-journal": case "dungeon-reset": case "dungeon-reset-restore": return CampaignDungeonCheck.DungeonScenario();
                case "dungeon-expedition": case "dungeon-expedition-restore": return CampaignDungeonExpeditionCheck.DungeonExpeditionScenario();
                case "dungeon-leaders-first": case "dungeon-leaders-new": case "dungeon-leaders-compare":
                case "dungeon-leaders-second": return CampaignDungeonLeadersCheck.DungeonLeadersScenario();
                case "bag-sale":
                case "bag-sale-restore": return CampaignBagSaleCheck.BagSaleScenario(checkMode);
                case "chapter-clear": return CampaignChapterCheck.ChapterClearScenario();
                case "chapter-restore": return CampaignChapterCheck.ChapterRestoreScenario();
                case "campaign-boss": return CampaignBossPlayerCheck.CampaignBossScenario();
                case "arena-campaign-entry": return CampaignToArenaCheck.CampaignToArena();
            }
            if(arenaCheck!=null) return CampaignArenaCheck.ArenaScenario();
            if(guildMode!=null) return GuildScenario();
            return collectionCheck!=null ? CampaignQuestPlayerCheck.QuestPath() : Scenario();
        }

        internal static IEnumerator RunIslandFinalTiers()
        {
            Debug.Log("ISLAND_FINAL_TIERS " + IslandFinalTierCheck.Run());
            yield break;
        }

        internal IEnumerator Start()
        {
            Application.logMessageReceived += CollectErrors;
            // Existing chapter scenarios enter from the same visible city and atlas as a player.
            if (!checkMode.StartsWith("campaign-short-squad",StringComparison.Ordinal) && !checkMode.StartsWith("campaign-defeat-",StringComparison.Ordinal) && !checkMode.StartsWith("hero-overview",StringComparison.Ordinal) && !checkMode.StartsWith("hydra-ranking",StringComparison.Ordinal) && !checkMode.StartsWith("hero-sheet-windows",StringComparison.Ordinal) && !checkMode.StartsWith("hero-card-interactions",StringComparison.Ordinal) &&
                !checkMode.StartsWith("bag-item-",StringComparison.Ordinal) && !checkMode.StartsWith("hero-owned-tabs-",StringComparison.Ordinal) && !checkMode.StartsWith("hero-roster-",StringComparison.Ordinal) &&
                guildMode==null && !checkMode.StartsWith("campaign-hire-",StringComparison.Ordinal) && !checkMode.StartsWith("campaign-loan-",StringComparison.Ordinal) && !checkMode.StartsWith("expert-raid",StringComparison.Ordinal) && !checkMode.StartsWith("campaign-atlas-",StringComparison.Ordinal) &&
                !checkMode.StartsWith("campaign-stage-list-",StringComparison.Ordinal) && !checkMode.StartsWith("chapter-notice-",StringComparison.Ordinal) &&
                !checkMode.StartsWith("episode-first-",StringComparison.Ordinal) && !checkMode.StartsWith("workshop-",StringComparison.Ordinal) && checkMode!="enchant-equipment" && checkMode!="trial-portal-city" && !checkMode.StartsWith("world-navigation",StringComparison.Ordinal) &&
                !checkMode.StartsWith("pet-building-",StringComparison.Ordinal) &&
                !checkMode.StartsWith("pet-bombardier",StringComparison.Ordinal) &&
                checkMode!="pet-octopus" &&
                checkMode!="pet-magnetic" &&
                checkMode!="pet-cat-aura" && checkMode!="pet-fly-aura" && checkMode!="pet-pixie-aura" && checkMode!="pet-bowie-aura" &&
                !checkMode.StartsWith("login-calendar",StringComparison.Ordinal) &&
                !checkMode.StartsWith("combat-raven-wounds",StringComparison.Ordinal) &&
                !checkMode.StartsWith("combat-flipper",StringComparison.Ordinal) && checkMode!="combat-jetti" &&
                !CampaignUtilityPetCheck.UtilityPetScenario && !checkMode.StartsWith("titan-collection",StringComparison.Ordinal) &&
                checkMode != "feature-windows" && !checkMode.StartsWith("bag-dose",StringComparison.Ordinal) &&
                !checkMode.StartsWith("bag-runes",StringComparison.Ordinal) && !checkMode.StartsWith("bag-fragments",StringComparison.Ordinal) &&
                !checkMode.StartsWith("bag-quantum",StringComparison.Ordinal) &&
                !checkMode.StartsWith("bag-relics-",StringComparison.Ordinal) &&
                !checkMode.StartsWith("dungeon-",StringComparison.Ordinal) &&
                checkMode!="combat-accuracy" && checkMode!="combat-critical" && checkMode!="combat-lifesteal" &&
                checkMode!="combat-healing" && checkMode!="combat-faction" && checkMode!="combat-alliance" &&
                checkMode!="pet-screamer" &&
                !checkMode.StartsWith("city-market",StringComparison.Ordinal) &&
                !checkMode.StartsWith("audio-settings",StringComparison.Ordinal))
            {
                if (!FindFirstObjectByType<Presentation.CampaignCanvas>()) yield return null;
                if (ButtonNamed("CityBuilding1"))
                {
                    Click("CityBuilding1");
                    yield return AwaitButton("WorldChapter1");
                    Click("WorldChapter1");
                }
                else if (ButtonNamed("WorldChapter1")) Click("WorldChapter1");
            }
            var scenario = SelectedScenario();
            for (;;)
            {
                bool next;
                try
                {
                    Require(error == null, error);
                    next = scenario.MoveNext();
                }
                catch (Exception failure)
                {
                    Debug.Log("ARENA_CHECK_FAIL " + failure);
                    Application.Quit(2);
                    yield break;
                }
                if (!next) break;
                yield return scenario.Current;
            }
            Debug.Log("ARENA_CHECK_OK " + checkMode + " " + folder);
            Application.Quit(0);
        }

        internal void CollectErrors(string text, string _, LogType kind)
        {
            if (error != null || (kind != LogType.Error && kind != LogType.Exception && kind != LogType.Assert)) return;
            error = text;
            // Unity can stop a nested coroutine before the parent gets another MoveNext.
            Debug.Log("ARENA_CHECK_FAIL " + checkMode + " " + text);
            Application.Quit(2);
        }

        internal static void Require(bool condition, string reason)
        {
            if (!condition) throw new InvalidOperationException(reason);
        }

        internal static Button ButtonNamed(string name) => FindObjectsByType<Button>(FindObjectsSortMode.None)
            .FirstOrDefault(b => b.isActiveAndEnabled && b.IsInteractable() &&
                (b.name == name || (b.name == "Face" && b.transform.parent.name == name)));

        internal static void Click(string name)
        {
            var button = ButtonNamed(name);
            Require(button != null, "Missing interactive button " + name);
            var input = new PointerEventData(EventSystem.current) { button = PointerEventData.InputButton.Left };
            if (button is Presentation.EpisodeDialogueButton)
            {
                ExecuteEvents.Execute(button.gameObject,input,ExecuteEvents.pointerDownHandler);
                if (button) ExecuteEvents.Execute(button.gameObject,input,ExecuteEvents.pointerUpHandler);
                return;
            }
            ExecuteEvents.Execute(button.gameObject,input,ExecuteEvents.pointerClickHandler);
            if(name=="StartBattle" && ButtonNamed("AcceptShortSquad")) Click("AcceptShortSquad");
        }

        internal PlayerJourney Saved() => JsonUtility.FromJson<PlayerJourney>(
            File.ReadAllText(Path.Combine(folder, "campaign-v1.json")));

        internal void Capture(string name, int width=0, int height=0)
        {
            if(width<=0) width=UnityEngine.Screen.width;
            if(height<=0) height=UnityEngine.Screen.height;
            // A background Windows player may have no readable swap chain. Render the
            // existing canvas into a dedicated texture without changing the interaction path.
            var canvas = FindObjectsByType<Canvas>(FindObjectsSortMode.None).First(x => x.isRootCanvas);
            var camera = Camera.main;
            var oldMode = canvas.renderMode;
            var oldCamera = canvas.worldCamera;
            var oldTarget = camera.targetTexture;
            var oldActive = RenderTexture.active;
            var target = RenderTexture.GetTemporary(width, height, 24, RenderTextureFormat.ARGB32);
            var image = new Texture2D(width, height, TextureFormat.RGB24, false);
            try
            {
                camera.targetTexture = target;
                canvas.renderMode = RenderMode.ScreenSpaceCamera;
                canvas.worldCamera = camera;
                canvas.planeDistance = 10;
                Canvas.ForceUpdateCanvases();
                var request = new UnityEngine.Rendering.Universal.UniversalRenderPipeline.SingleCameraRequest
                    { destination = target };
                UnityEngine.Rendering.RenderPipeline.SubmitRenderRequest(camera, request);
                RenderTexture.active = target;
                image.ReadPixels(new Rect(0, 0, image.width, image.height), 0, 0, false);
                image.Apply(false);
                File.WriteAllBytes(Path.Combine(folder, name), image.EncodeToPNG());
            }
            finally
            {
                RenderTexture.active = oldActive;
                camera.targetTexture = oldTarget;
                canvas.renderMode = oldMode;
                canvas.worldCamera = oldCamera;
                RenderTexture.ReleaseTemporary(target);
                Destroy(image);
            }
        }

        internal static void EnterText(string name, string value)
        {
            var control = FindObjectsByType<InputField>(FindObjectsSortMode.None).First(f => f.name == name);
            control.text = value;
        }

        internal static CustomYieldInstruction AwaitButton(string name)
        {
            float until = Time.realtimeSinceStartup + 15;
            return new WaitUntil(() => ButtonNamed(name) || Time.realtimeSinceStartup >= until);
        }

        internal IEnumerator GuildScenario()
        {
            yield return AwaitButton("CityBuilding6"); Click("CityBuilding6");
            if(guildMode.StartsWith("guild-shop-",StringComparison.Ordinal))
            {
                yield return CampaignGuildExpeditionShopCheck.GuildExpeditionShopScenario();
                yield break;
            }
            if(guildMode=="guild-locked")
            {
                yield return CampaignGuildMercenaryCheck.GuildLockedScenario();
                yield break;
            }
            if(guildMode=="guild-leave")
            {
                yield return CampaignFeatureWindowCheck.PressVisibleWindowButton("Leave");
                yield return CampaignFeatureWindowCheck.PressVisibleWindowButton("ConfirmGuildLeave");
                yield return AwaitButton("GuildSearchTab");
                Require(ButtonNamed("GuildSearchTab") && !ButtonNamed("Leave"),"Confirmed departure did not close the member roster");
                yield break;
            }
            if(guildMode=="guild-request-mode")
            {
                yield return CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildEdit");
                yield return CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildTypeNext");
                yield return CampaignFeatureWindowCheck.PressVisibleWindowButton("SaveGuildSettings");
                yield return AwaitButton("Leave");
                Require(CampaignGuildEntryCheck.EntryText("AdmissionType").text=="По заявке","Request-only admission was not saved");
                yield break;
            }
            if(guildMode=="guild-apply")
            {
                yield return CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildSearchTab");
                EnterText("GuildQuery",guildName); Click("Search");
                yield return CampaignFeatureWindowCheck.PressVisibleWindowButton("Join0");
                yield return CampaignArenaCheck.ArenaWait(()=>FindObjectsByType<Text>(FindObjectsSortMode.None).Any(t=>t.text=="Заявка подана"),12);
                Require(!ButtonNamed("Leave") && FindObjectsByType<Text>(FindObjectsSortMode.None).Any(t=>t.text=="Заявка подана"),
                    "Applicant did not receive the pending state");
                yield break;
            }
            if(guildMode=="guild-review")
            {
                yield return CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildChatTab");
                yield return CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildChatFilter");
                Button Pending()=>FindObjectsByType<Button>(FindObjectsSortMode.None).FirstOrDefault(b=>b.name.StartsWith("AcceptApplication",StringComparison.Ordinal) && b.IsInteractable());
                yield return CampaignArenaCheck.ArenaWait(()=>Pending(),12);
                Require(Pending(),"No join request in the leader's chat");
                yield return new WaitForEndOfFrame(); Capture("guild-admission-request.png");
                yield return CampaignFeatureWindowCheck.PressVisibleWindowButton(Pending().name);
                yield return CampaignArenaCheck.ArenaWait(()=>GameObject.Find("EmptyChat"),12);
                Require(!Pending(),"Approved request remains active");
                yield return CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildMemberTab");
                Require(FindObjectsByType<Text>(FindObjectsSortMode.None).Any(t=>t.text=="Соратник"),"Admission did not refresh roster");
                yield break;
            }
            if(guildMode=="guild-admitted")
            {
                yield return AwaitButton("Leave");
                Require(ButtonNamed("Leave") && !ButtonNamed("GuildEdit"),"Cold applicant did not restore ordinary membership");
                yield break;
            }
            string description="Описание "+guildName;
            string message="На связи "+guildName;
            if (guildMode == "guild-create" || guildMode == "guild-join")
            {
                yield return AwaitButton("GuestLogin");
                EnterText("GuestName", guildMode == "guild-create" ? "Основатель" : "Соратник");
                Click("GuestLogin");
                if (guildMode == "guild-create")
                {
                    yield return CampaignGuildEntryCheck.GuildCreateEntryScenario(description);
                }
                else
                {
                    yield return CampaignGuildEntryCheck.GuildFindEntryScenario(description);
                    Click("GuildRecruitTab");
                    yield return AwaitButton("RecruitmentInfo0"); Click("RecruitmentInfo0");
                    Require(!ButtonNamed("RecruitmentCreate") && GameObject.Find("GuildDescription").GetComponent<Text>().text==description,
                        "A guest must see the published guild details without a publish action");
                    yield return new WaitForEndOfFrame(); Capture("guild-recruitment-reader.png");
                    Click("RecruitmentJoin");
                }
            }
            yield return AwaitButton("Leave");
            Require(ButtonNamed("Leave"), "Failed to open the guild membership screen.");
            var texts = FindObjectsByType<Text>(FindObjectsSortMode.None).Select(t => t.text).ToArray();
            Require(texts.Contains(guildName) && texts.Contains(description) && texts.Contains("Основатель") && texts.Contains("Глава альянса"),
                "Leader or expected guild missing.");
            if (guildMode != "guild-create")
                Require(texts.Contains("Соратник"), "Second member missing from the roster.");
            yield return new WaitForEndOfFrame();
            Capture(guildMode + ".png");
            yield return CampaignFeatureWindowCheck.PressVisibleWindowButton("MemberInfo0");
            yield return CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            yield return CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildOrderActivity");
            Require(CampaignGuildEntryCheck.EntryText("ActivityPoints").text=="-" && CampaignGuildEntryCheck.EntryText("Member0"),"Activity list must keep members with unpublished scores");
            yield return new WaitForEndOfFrame(); Capture("guild-activity.png");
            yield return CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildOrderRating");
            yield return CampaignFeatureWindowCheck.PressVisibleWindowButton("Leave");
            Require(ButtonNamed("ConfirmGuildLeave"),"Leave requires a separate confirmation");
            CampaignGuildMercenaryCheck.RequireGuildPromptHasNoCross("GuildLeavePrompt");
            yield return new WaitForSecondsRealtime(.35f);
            yield return new WaitForEndOfFrame(); Capture("guild-leave-confirmation.png");
            yield return CampaignFeatureWindowCheck.PressVisibleWindowButton("CancelGuildLeave");
            yield return AwaitButton("Leave");
            if(guildMode=="guild-create") yield return CampaignGuildEntryCheck.GuildOwnerEditScenario(description);
            yield return CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildEventsTab");
            yield return CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildRecruitTab");
            if(guildMode=="guild-create")
            {
                yield return AwaitButton("RecruitmentCreate"); Click("RecruitmentCreate");
                Require(!ButtonNamed("PublishRecruitment"),"Publishing requires three labels");
                Click("Activity-active"); Click("Activity-rating"); Click("Activity-newbies");
                Require(!ButtonNamed("Activity-international"),"A fourth label must not be selectable");
                yield return new WaitForEndOfFrame(); Capture("guild-recruitment-editor.png");
                long before=Saved().gems;
                Click("PublishRecruitment");
                yield return AwaitButton("RecruitmentInfo0");
                Require(Saved().gems==before-Online.GuildRecruitmentRules.Price &&
                    string.IsNullOrEmpty(Saved().guildRecruitmentOrder?.requestId),"Publication did not settle once");
                Click("RecruitmentCreate");
                Click("Activity-active"); Click("Activity-rating"); Click("Activity-newbies");
                Require(!ButtonNamed("PublishRecruitment") && GameObject.Find("Status").GetComponent<Text>().text.Contains("через"),
                    "The sender can publish again during cooldown");
                Click("Back");
            }
            else
            {
                yield return AwaitButton("RecruitmentInfo0");
                Require(guildMode!="guild-join" || !ButtonNamed("RecruitmentCreate"),"An ordinary member can publish");
                Require(Saved().gems==(guildMode=="guild-join"?230:230-Online.GuildRecruitmentRules.Price),
                    "Reading or re-opening changed the wallet");
            }
            yield return AwaitButton("RecruitmentInfo0");
            Require(!ButtonNamed("RecruitmentInfo1"),"Unexpected duplicate publication");
            yield return new WaitForEndOfFrame(); Capture("guild-recruitment-"+guildMode+".png");
            Click("Back"); yield return AwaitButton("GuildChatTab");
            Require(ButtonNamed("GuildRecruitTab"),"Returning from member recruitment did not restore Events");
            yield return CampaignGuildMercenaryCheck.GuildMercenaryScenario();
            Click("GuildChatTab"); yield return AwaitButton("GuildChatPost");
            if(guildMode=="guild-create") { Click("GuildChatPost"); yield return AwaitButton("GuildSend"); EnterText("GuildChatInput",message); Click("GuildSend"); }
            bool HasMessage() => FindObjectsByType<Text>(FindObjectsSortMode.None).Any(t=>t.name.StartsWith("Message") && t.text==message);
            yield return CampaignArenaCheck.ArenaWait(HasMessage,15); Require(HasMessage(),"Shared alliance message did not load");
            yield return CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildChatFilter");
            Require(!HasMessage(),"Requests filter still displays ordinary messages");
            yield return CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildChatFilter");
            Require(HasMessage(),"Message missing after restoring chat");
            yield return new WaitForEndOfFrame(); Capture(guildMode+"-chat.png");
            Click("Back"); yield return AwaitButton("CityBuilding6");
            Require(ButtonNamed("CityBuilding6") && !ButtonNamed("GuildChatTab"),"Guild did not return to the city");
        }

        internal IEnumerator OpenOpeningSkills()
        {
            // The opening map's bag returns to the owner's equipment, which has the Skills tab.
            Click("Inventory"); yield return AwaitButton("Back"); Click("Back");
            yield return AwaitButton("Skills"); Click("Skills"); yield return null;
        }

        internal IEnumerator FinishOpeningBattle()
        {
            float limit=Time.realtimeSinceStartup+150;
            int casts=0;
            Time.timeScale=5;
            try
            {
                while(!ButtonNamed("Next") && Time.realtimeSinceStartup<limit)
                {
                    if(ButtonNamed("EpisodeDialogNext")) Click("EpisodeDialogNext");
                    else foreach(int hero in new[]{2,45,1})
                    {
                        string key="Ultimate"+hero;
                        if(!ButtonNamed(key)) continue;
                        if(casts==0)
                        {
                            yield return new WaitForSeconds(.30f);
                            Capture("portrait-ready-"+(Saved().introductoryBattleWon?"replay":"intro")+".png",1366,736);
                            if(!ButtonNamed(key)) continue;
                        }
                        Click(key);
                        casts++;
                    }
                    yield return null;
                }
            }
            finally {Time.timeScale=1;}
            Require(ButtonNamed("Next") && casts>0,"Episode 1 did not settle after a manual cast.");
        }

        internal IEnumerator Scenario()
        {
            float limit = Time.realtimeSinceStartup + 30;
            while (ButtonNamed("Stage1") == null && Time.realtimeSinceStartup < limit) yield return null;
            Require(ButtonNamed("Stage1"), "Campaign UI did not open.");
            var start = Saved();
            if (verifyTraining)
            {
                int full=SkillProgressionRules.Load().MaxSkillPoints;
                bool validTimer=start.skillPoints==full-1 && start.nextSkillPointAt>0 ||
                    start.skillPoints==full && start.nextSkillPointAt==0;
                Require(start.coins == 1192 && validTimer && start.Hero(1).SkillLevelOverride(10) == 2,
                    "The trained ability did not persist across player processes.");
                yield return OpenOpeningSkills();
                Require(!ButtonNamed("Train0"), "Level 2 hero can train an already capped level 2 ability.");
                yield break;
            }
            if (reload)
            {
                Require(start.coins == 1292 && start.completedStages.Contains(1)
                    && start.heroes.All(h => h.level == 2 && h.experience == 8) && !CampaignProgress.Pending(start)
                    && start.Hero(1).equipment.Length >= 1 && start.Hero(1).equipment[0] == 102,
                    "The second process did not restore the settled result.");
                Require(ButtonNamed("Stage2"), "Unlocked second stage missing on reload.");
                yield return OpenOpeningSkills();
                Click("Train0");
                yield return null;
                var trained = Saved();
                Require(trained.coins == 1192 && trained.skillPoints == 9 && trained.Hero(1).SkillLevelOverride(10) == 2,
                    "Training did not spend 100 gold and one point in a single commit.");
                yield return new WaitForEndOfFrame();
                Capture("skills.png");
                yield break;
            }
            Require(start.coins == 100 && start.introductoryGoldDue && start.energy == 30 && start.team.SequenceEqual(new[]{1,2,45}),
                "Incorrect new profile.");
            yield return new WaitForEndOfFrame();
            Capture("campaign.png");
            Click("Stage1");
            yield return AwaitButton("EpisodeSelectSquad"); Click("EpisodeSelectSquad");
            yield return AwaitButton("Hero2");
            Require(!ButtonNamed("Hero1") && !ButtonNamed("StartBattle"),"Fresh squad must start with Arrow.");
            Click("Hero2"); yield return AwaitButton("Hero1");
            Require(!ButtonNamed("Hero45"),"Priestess was selectable before Thunder.");
            Click("Hero1"); yield return AwaitButton("Hero45"); Click("Hero45"); yield return AwaitButton("StartBattle");
            yield return new WaitForEndOfFrame();
            Capture("squad.png");
            Click("StartBattle");
            yield return null;
            yield return new WaitForEndOfFrame();
            Capture("battle.png");
            // Render four known fractions on the actual first-episode control in one frame.
            // Only its rendering parameter changes. The fighter keeps the simulation's energy.
            var charge=GameObject.Find("Ultimate2").GetComponentInChildren<Presentation.EpisodeChargeIcon>();
            Require(charge && charge.texture && charge.material.shader.isSupported,"Missing radial skill renderer.");
            float savedCharge=charge.Charge;
            try
            {
                foreach(int value in new[]{0,25,50,100})
                {
                    charge.SetCharge(value/100f);
                    Capture("skill-charge-"+value+".png",1366,736);
                }
            }
            finally { charge.SetCharge(savedCharge); }
            yield return FinishOpeningBattle();
            yield return new WaitForEndOfFrame();
            Capture("victory.png");
            var end = Saved();
            Require(end.coins == start.coins+900 && !end.introductoryGoldDue && end.energy == 30 && end.heroes.All(h => h.level == 2)
                && end.introductoryBattleWon && end.threeStarStages.Contains(1)
                && new[]{101,102,116}.All(id => end.items.Any(i => i.id == id && i.count == 1))
                && end.completedStages.SequenceEqual(new[]{1}), "Incorrect first-clear rewards.");
            Click("Next");
            yield return AwaitButton("EpisodeHeroes"); Click("EpisodeHeroes"); yield return null;
            Require(ButtonNamed("Equip0"), "The tutorial did not lead to the first equipment slot.");
            Click("Equip0");
            yield return null;
            Require(Saved().Hero(1).equipment[0] == 102, "The tutorial Rune of the Conqueror was not equipped in slot 1.");
            yield return new WaitForEndOfFrame();
            Capture("equipment.png");
            Click("Back");
            yield return null;
            yield return AwaitButton("EpisodeDialogNext");
            CampaignFirstEpisodeCaptureCheck.VerifyMapIntroduction(0);
            Click("EpisodeDialogNext"); yield return null;
            CampaignFirstEpisodeCaptureCheck.VerifyMapIntroduction(1);
            Click("EpisodeDialogNext"); yield return AwaitButton("Stage2");
            if (introOnly) yield break;
            Click("Stage1");
            yield return AwaitButton("EpisodeSelectSquad"); Click("EpisodeSelectSquad"); yield return AwaitButton("StartBattle");
            Click("Hero45"); yield return null;
            Require(!GameObject.Find("RemoveHero45"),"Ordinary selection did not remove Priestess.");
            Click("Hero45"); yield return AwaitButton("RemoveHero45");
            yield return new WaitForEndOfFrame(); Capture("repeat-squad.png");
            Click("StartBattle");
            Require(Saved().energy == 27, "The ordinary replay must cost 3 energy.");
            yield return FinishOpeningBattle();
            Require(ButtonNamed("Next"), "Ordinary replay did not end in victory.");
            var replay = Saved();
            Require(replay.coins == 1292 && replay.teamExperience == 3 && replay.energy == 27
                && replay.completedStages.Count == 1 && replay.heroes.All(h => h.level == 2 && h.experience == 8),
                "Incorrect rewards for an ordinary replay.");
            yield return new WaitForEndOfFrame();
            Capture("replay.png");
            Click("Next"); yield return AwaitButton("Stage2");
            Require(!CampaignProgress.Pending(Saved()) && Saved().coins==replay.coins,"Returning to the chapter repeated the reward.");
        }
        [System.NonSerialized] CampaignAlliancePlayerCheck campaignAlliancePlayerCheckComponent;
        internal CampaignAlliancePlayerCheck CampaignAlliancePlayerCheck => campaignAlliancePlayerCheckComponent ??= new CampaignAlliancePlayerCheck(this);
        [System.NonSerialized] CampaignAlliedAuraCheck campaignAlliedAuraCheckComponent;
        internal CampaignAlliedAuraCheck CampaignAlliedAuraCheck => campaignAlliedAuraCheckComponent ??= new CampaignAlliedAuraCheck(this);
        [System.NonSerialized] CampaignArenaCheck campaignArenaCheckComponent;
        internal CampaignArenaCheck CampaignArenaCheck => campaignArenaCheckComponent ??= new CampaignArenaCheck(this);
        [System.NonSerialized] CampaignArenaChestCheck campaignArenaChestCheckComponent;
        internal CampaignArenaChestCheck CampaignArenaChestCheck => campaignArenaChestCheckComponent ??= new CampaignArenaChestCheck(this);
        [System.NonSerialized] CampaignArenaDailyReceiptCheck campaignArenaDailyReceiptCheckComponent;
        internal CampaignArenaDailyReceiptCheck CampaignArenaDailyReceiptCheck => campaignArenaDailyReceiptCheckComponent ??= new CampaignArenaDailyReceiptCheck(this);
        [System.NonSerialized] CampaignArenaEarlyAccessCheck campaignArenaEarlyAccessCheckComponent;
        internal CampaignArenaEarlyAccessCheck CampaignArenaEarlyAccessCheck => campaignArenaEarlyAccessCheckComponent ??= new CampaignArenaEarlyAccessCheck(this);
        [System.NonSerialized] CampaignArenaEconomyCheck campaignArenaEconomyCheckComponent;
        internal CampaignArenaEconomyCheck CampaignArenaEconomyCheck => campaignArenaEconomyCheckComponent ??= new CampaignArenaEconomyCheck(this);
        [System.NonSerialized] CampaignArenaIceReplayCheck campaignArenaIceReplayCheckComponent;
        internal CampaignArenaIceReplayCheck CampaignArenaIceReplayCheck => campaignArenaIceReplayCheckComponent ??= new CampaignArenaIceReplayCheck(this);
        [System.NonSerialized] CampaignArtRosterCheck campaignArtRosterCheckComponent;
        internal CampaignArtRosterCheck CampaignArtRosterCheck => campaignArtRosterCheckComponent ??= new CampaignArtRosterCheck(this);
        [System.NonSerialized] CampaignAudioCheck campaignAudioCheckComponent;
        internal CampaignAudioCheck CampaignAudioCheck => campaignAudioCheckComponent ??= new CampaignAudioCheck(this);
        [System.NonSerialized] CampaignBagFragmentsCheck campaignBagFragmentsCheckComponent;
        internal CampaignBagFragmentsCheck CampaignBagFragmentsCheck => campaignBagFragmentsCheckComponent ??= new CampaignBagFragmentsCheck(this);
        [System.NonSerialized] CampaignBagItemDetailsCheck campaignBagItemDetailsCheckComponent;
        internal CampaignBagItemDetailsCheck CampaignBagItemDetailsCheck => campaignBagItemDetailsCheckComponent ??= new CampaignBagItemDetailsCheck(this);
        [System.NonSerialized] CampaignBagPotionCheck campaignBagPotionCheckComponent;
        internal CampaignBagPotionCheck CampaignBagPotionCheck => campaignBagPotionCheckComponent ??= new CampaignBagPotionCheck(this);
        [System.NonSerialized] CampaignBagQuantumCheck campaignBagQuantumCheckComponent;
        internal CampaignBagQuantumCheck CampaignBagQuantumCheck => campaignBagQuantumCheckComponent ??= new CampaignBagQuantumCheck(this);
        [System.NonSerialized] CampaignBagRelicCheck campaignBagRelicCheckComponent;
        internal CampaignBagRelicCheck CampaignBagRelicCheck => campaignBagRelicCheckComponent ??= new CampaignBagRelicCheck(this);
        [System.NonSerialized] CampaignBagRunesCheck campaignBagRunesCheckComponent;
        internal CampaignBagRunesCheck CampaignBagRunesCheck => campaignBagRunesCheckComponent ??= new CampaignBagRunesCheck(this);
        [System.NonSerialized] CampaignBagSaleCheck campaignBagSaleCheckComponent;
        internal CampaignBagSaleCheck CampaignBagSaleCheck => campaignBagSaleCheckComponent ??= new CampaignBagSaleCheck(this);
        [System.NonSerialized] CampaignBossPlayerCheck campaignBossPlayerCheckComponent;
        internal CampaignBossPlayerCheck CampaignBossPlayerCheck => campaignBossPlayerCheckComponent ??= new CampaignBossPlayerCheck(this);
        [System.NonSerialized] CampaignBossRaidCheck campaignBossRaidCheckComponent;
        internal CampaignBossRaidCheck CampaignBossRaidCheck => campaignBossRaidCheckComponent ??= new CampaignBossRaidCheck(this);
        [System.NonSerialized] CampaignCastRosterCheck campaignCastRosterCheckComponent;
        internal CampaignCastRosterCheck CampaignCastRosterCheck => campaignCastRosterCheckComponent ??= new CampaignCastRosterCheck(this);
        [System.NonSerialized] CampaignChapterCheck campaignChapterCheckComponent;
        internal CampaignChapterCheck CampaignChapterCheck => campaignChapterCheckComponent ??= new CampaignChapterCheck(this);
        [System.NonSerialized] CampaignChapterNoticeCheck campaignChapterNoticeCheckComponent;
        internal CampaignChapterNoticeCheck CampaignChapterNoticeCheck => campaignChapterNoticeCheckComponent ??= new CampaignChapterNoticeCheck(this);
        [System.NonSerialized] CampaignCityMarketCheck campaignCityMarketCheckComponent;
        internal CampaignCityMarketCheck CampaignCityMarketCheck => campaignCityMarketCheckComponent ??= new CampaignCityMarketCheck(this);
        [System.NonSerialized] CampaignCollectionSkillCheck campaignCollectionSkillCheckComponent;
        internal CampaignCollectionSkillCheck CampaignCollectionSkillCheck => campaignCollectionSkillCheckComponent ??= new CampaignCollectionSkillCheck(this);
        [System.NonSerialized] CampaignCombatEnergyCheck campaignCombatEnergyCheckComponent;
        internal CampaignCombatEnergyCheck CampaignCombatEnergyCheck => campaignCombatEnergyCheckComponent ??= new CampaignCombatEnergyCheck(this);
        [System.NonSerialized] CampaignCraftingPlayerCheck campaignCraftingPlayerCheckComponent;
        internal CampaignCraftingPlayerCheck CampaignCraftingPlayerCheck => campaignCraftingPlayerCheckComponent ??= new CampaignCraftingPlayerCheck(this);
        [System.NonSerialized] CampaignCriticalAuraPartyCheck campaignCriticalAuraPartyCheckComponent;
        internal CampaignCriticalAuraPartyCheck CampaignCriticalAuraPartyCheck => campaignCriticalAuraPartyCheckComponent ??= new CampaignCriticalAuraPartyCheck(this);
        [System.NonSerialized] CampaignCriticalPlayerCheck campaignCriticalPlayerCheckComponent;
        internal CampaignCriticalPlayerCheck CampaignCriticalPlayerCheck => campaignCriticalPlayerCheckComponent ??= new CampaignCriticalPlayerCheck(this);
        [System.NonSerialized] CampaignCriticalShotsCheck campaignCriticalShotsCheckComponent;
        internal CampaignCriticalShotsCheck CampaignCriticalShotsCheck => campaignCriticalShotsCheckComponent ??= new CampaignCriticalShotsCheck(this);
        [System.NonSerialized] CampaignDailyChestPlayerCheck campaignDailyChestPlayerCheckComponent;
        internal CampaignDailyChestPlayerCheck CampaignDailyChestPlayerCheck => campaignDailyChestPlayerCheckComponent ??= new CampaignDailyChestPlayerCheck(this);
        [System.NonSerialized] CampaignDailyChestRoyalCheck campaignDailyChestRoyalCheckComponent;
        internal CampaignDailyChestRoyalCheck CampaignDailyChestRoyalCheck => campaignDailyChestRoyalCheckComponent ??= new CampaignDailyChestRoyalCheck(this);
        [System.NonSerialized] CampaignDailyQuestCheck campaignDailyQuestCheckComponent;
        internal CampaignDailyQuestCheck CampaignDailyQuestCheck => campaignDailyQuestCheckComponent ??= new CampaignDailyQuestCheck(this);
        [System.NonSerialized] CampaignDeathEffectCheck campaignDeathEffectCheckComponent;
        internal CampaignDeathEffectCheck CampaignDeathEffectCheck => campaignDeathEffectCheckComponent ??= new CampaignDeathEffectCheck(this);
        [System.NonSerialized] CampaignDefeatCheck campaignDefeatCheckComponent;
        internal CampaignDefeatCheck CampaignDefeatCheck => campaignDefeatCheckComponent ??= new CampaignDefeatCheck(this);
        [System.NonSerialized] CampaignDungeonCheck campaignDungeonCheckComponent;
        internal CampaignDungeonCheck CampaignDungeonCheck => campaignDungeonCheckComponent ??= new CampaignDungeonCheck(this);
        [System.NonSerialized] CampaignDungeonExpeditionCheck campaignDungeonExpeditionCheckComponent;
        internal CampaignDungeonExpeditionCheck CampaignDungeonExpeditionCheck => campaignDungeonExpeditionCheckComponent ??= new CampaignDungeonExpeditionCheck(this);
        [System.NonSerialized] CampaignDungeonLeadersCheck campaignDungeonLeadersCheckComponent;
        internal CampaignDungeonLeadersCheck CampaignDungeonLeadersCheck => campaignDungeonLeadersCheckComponent ??= new CampaignDungeonLeadersCheck(this);
        [System.NonSerialized] CampaignEarlyArrowCheck campaignEarlyArrowCheckComponent;
        internal CampaignEarlyArrowCheck CampaignEarlyArrowCheck => campaignEarlyArrowCheckComponent ??= new CampaignEarlyArrowCheck(this);
        [System.NonSerialized] CampaignEnchantPlayerCheck campaignEnchantPlayerCheckComponent;
        internal CampaignEnchantPlayerCheck CampaignEnchantPlayerCheck => campaignEnchantPlayerCheckComponent ??= new CampaignEnchantPlayerCheck(this);
        [System.NonSerialized] CampaignEnergyPurchaseCheck campaignEnergyPurchaseCheckComponent;
        internal CampaignEnergyPurchaseCheck CampaignEnergyPurchaseCheck => campaignEnergyPurchaseCheckComponent ??= new CampaignEnergyPurchaseCheck(this);
        [System.NonSerialized] CampaignEquipmentSourcesCheck campaignEquipmentSourcesCheckComponent;
        internal CampaignEquipmentSourcesCheck CampaignEquipmentSourcesCheck => campaignEquipmentSourcesCheckComponent ??= new CampaignEquipmentSourcesCheck(this);
        [System.NonSerialized] CampaignEvolutionCheck campaignEvolutionCheckComponent;
        internal CampaignEvolutionCheck CampaignEvolutionCheck => campaignEvolutionCheckComponent ??= new CampaignEvolutionCheck(this);
        [System.NonSerialized] CampaignExpertRaidCheck campaignExpertRaidCheckComponent;
        internal CampaignExpertRaidCheck CampaignExpertRaidCheck => campaignExpertRaidCheckComponent ??= new CampaignExpertRaidCheck(this);
        [System.NonSerialized] CampaignFactionPlayerCheck campaignFactionPlayerCheckComponent;
        internal CampaignFactionPlayerCheck CampaignFactionPlayerCheck => campaignFactionPlayerCheckComponent ??= new CampaignFactionPlayerCheck(this);
        [System.NonSerialized] CampaignFeatureWindowCheck campaignFeatureWindowCheckComponent;
        internal CampaignFeatureWindowCheck CampaignFeatureWindowCheck => campaignFeatureWindowCheckComponent ??= new CampaignFeatureWindowCheck(this);
        [System.NonSerialized] CampaignFirstEpisodeCaptureCheck campaignFirstEpisodeCaptureCheckComponent;
        internal CampaignFirstEpisodeCaptureCheck CampaignFirstEpisodeCaptureCheck => campaignFirstEpisodeCaptureCheckComponent ??= new CampaignFirstEpisodeCaptureCheck(this);
        [System.NonSerialized] CampaignFirstEpisodePoseTrace campaignFirstEpisodePoseTraceComponent;
        internal CampaignFirstEpisodePoseTrace CampaignFirstEpisodePoseTrace => campaignFirstEpisodePoseTraceComponent ??= new CampaignFirstEpisodePoseTrace(this);
        [System.NonSerialized] CampaignGuardianIslandCheck campaignGuardianIslandCheckComponent;
        internal CampaignGuardianIslandCheck CampaignGuardianIslandCheck => campaignGuardianIslandCheckComponent ??= new CampaignGuardianIslandCheck(this);
        [System.NonSerialized] CampaignGuildEntryCheck campaignGuildEntryCheckComponent;
        internal CampaignGuildEntryCheck CampaignGuildEntryCheck => campaignGuildEntryCheckComponent ??= new CampaignGuildEntryCheck(this);
        [System.NonSerialized] CampaignGuildEventsCheck campaignGuildEventsCheckComponent;
        internal CampaignGuildEventsCheck CampaignGuildEventsCheck => campaignGuildEventsCheckComponent ??= new CampaignGuildEventsCheck(this);
        [System.NonSerialized] CampaignGuildExpeditionShopCheck campaignGuildExpeditionShopCheckComponent;
        internal CampaignGuildExpeditionShopCheck CampaignGuildExpeditionShopCheck => campaignGuildExpeditionShopCheckComponent ??= new CampaignGuildExpeditionShopCheck(this);
        [System.NonSerialized] CampaignGuildMercenaryCheck campaignGuildMercenaryCheckComponent;
        internal CampaignGuildMercenaryCheck CampaignGuildMercenaryCheck => campaignGuildMercenaryCheckComponent ??= new CampaignGuildMercenaryCheck(this);
        [System.NonSerialized] CampaignHealingPlayerCheck campaignHealingPlayerCheckComponent;
        internal CampaignHealingPlayerCheck CampaignHealingPlayerCheck => campaignHealingPlayerCheckComponent ??= new CampaignHealingPlayerCheck(this);
        [System.NonSerialized] CampaignHeroAppearancesCheck campaignHeroAppearancesCheckComponent;
        internal CampaignHeroAppearancesCheck CampaignHeroAppearancesCheck => campaignHeroAppearancesCheckComponent ??= new CampaignHeroAppearancesCheck(this);
        [System.NonSerialized] CampaignHeroCardInteractionsCheck campaignHeroCardInteractionsCheckComponent;
        internal CampaignHeroCardInteractionsCheck CampaignHeroCardInteractionsCheck => campaignHeroCardInteractionsCheckComponent ??= new CampaignHeroCardInteractionsCheck(this);
        [System.NonSerialized] CampaignHeroEquipmentDialogsCheck campaignHeroEquipmentDialogsCheckComponent;
        internal CampaignHeroEquipmentDialogsCheck CampaignHeroEquipmentDialogsCheck => campaignHeroEquipmentDialogsCheckComponent ??= new CampaignHeroEquipmentDialogsCheck(this);
        [System.NonSerialized] CampaignHeroOverviewCheck campaignHeroOverviewCheckComponent;
        internal CampaignHeroOverviewCheck CampaignHeroOverviewCheck => campaignHeroOverviewCheckComponent ??= new CampaignHeroOverviewCheck(this);
        [System.NonSerialized] CampaignHeroRosterCheck campaignHeroRosterCheckComponent;
        internal CampaignHeroRosterCheck CampaignHeroRosterCheck => campaignHeroRosterCheckComponent ??= new CampaignHeroRosterCheck(this);
        [System.NonSerialized] CampaignHeroSheetWindowsCheck campaignHeroSheetWindowsCheckComponent;
        internal CampaignHeroSheetWindowsCheck CampaignHeroSheetWindowsCheck => campaignHeroSheetWindowsCheckComponent ??= new CampaignHeroSheetWindowsCheck(this);
        [System.NonSerialized] CampaignHireUiCheck campaignHireUiCheckComponent;
        internal CampaignHireUiCheck CampaignHireUiCheck => campaignHireUiCheckComponent ??= new CampaignHireUiCheck(this);
        [System.NonSerialized] CampaignHostileAuraCheck campaignHostileAuraCheckComponent;
        internal CampaignHostileAuraCheck CampaignHostileAuraCheck => campaignHostileAuraCheckComponent ??= new CampaignHostileAuraCheck(this);
        [System.NonSerialized] CampaignHydraCheck campaignHydraCheckComponent;
        internal CampaignHydraCheck CampaignHydraCheck => campaignHydraCheckComponent ??= new CampaignHydraCheck(this);
        [System.NonSerialized] CampaignHydraRankingCheck campaignHydraRankingCheckComponent;
        internal CampaignHydraRankingCheck CampaignHydraRankingCheck => campaignHydraRankingCheckComponent ??= new CampaignHydraRankingCheck(this);
        [System.NonSerialized] CampaignIceSummonCheck campaignIceSummonCheckComponent;
        internal CampaignIceSummonCheck CampaignIceSummonCheck => campaignIceSummonCheckComponent ??= new CampaignIceSummonCheck(this);
        [System.NonSerialized] CampaignInterruptPartyCheck campaignInterruptPartyCheckComponent;
        internal CampaignInterruptPartyCheck CampaignInterruptPartyCheck => campaignInterruptPartyCheckComponent ??= new CampaignInterruptPartyCheck(this);
        [System.NonSerialized] CampaignIntroQuestCheck campaignIntroQuestCheckComponent;
        internal CampaignIntroQuestCheck CampaignIntroQuestCheck => campaignIntroQuestCheckComponent ??= new CampaignIntroQuestCheck(this);
        [System.NonSerialized] CampaignIslandUpgradeCheck campaignIslandUpgradeCheckComponent;
        internal CampaignIslandUpgradeCheck CampaignIslandUpgradeCheck => campaignIslandUpgradeCheckComponent ??= new CampaignIslandUpgradeCheck(this);
        [System.NonSerialized] CampaignJokerPlayerCheck campaignJokerPlayerCheckComponent;
        internal CampaignJokerPlayerCheck CampaignJokerPlayerCheck => campaignJokerPlayerCheckComponent ??= new CampaignJokerPlayerCheck(this);
        [System.NonSerialized] CampaignKnockbackCheck campaignKnockbackCheckComponent;
        internal CampaignKnockbackCheck CampaignKnockbackCheck => campaignKnockbackCheckComponent ??= new CampaignKnockbackCheck(this);
        [System.NonSerialized] CampaignLifeStealPlayerCheck campaignLifeStealPlayerCheckComponent;
        internal CampaignLifeStealPlayerCheck CampaignLifeStealPlayerCheck => campaignLifeStealPlayerCheckComponent ??= new CampaignLifeStealPlayerCheck(this);
        [System.NonSerialized] CampaignLoanCheck campaignLoanCheckComponent;
        internal CampaignLoanCheck CampaignLoanCheck => campaignLoanCheckComponent ??= new CampaignLoanCheck(this);
        [System.NonSerialized] CampaignLoginCalendarCheck campaignLoginCalendarCheckComponent;
        internal CampaignLoginCalendarCheck CampaignLoginCalendarCheck => campaignLoginCalendarCheckComponent ??= new CampaignLoginCalendarCheck(this);
        [System.NonSerialized] CampaignMerlinBeamCheck campaignMerlinBeamCheckComponent;
        internal CampaignMerlinBeamCheck CampaignMerlinBeamCheck => campaignMerlinBeamCheckComponent ??= new CampaignMerlinBeamCheck(this);
        [System.NonSerialized] CampaignNavigationCheck campaignNavigationCheckComponent;
        internal CampaignNavigationCheck CampaignNavigationCheck => campaignNavigationCheckComponent ??= new CampaignNavigationCheck(this);
        [System.NonSerialized] CampaignNosferatuPlayerCheck campaignNosferatuPlayerCheckComponent;
        internal CampaignNosferatuPlayerCheck CampaignNosferatuPlayerCheck => campaignNosferatuPlayerCheckComponent ??= new CampaignNosferatuPlayerCheck(this);
        [System.NonSerialized] CampaignOwnedHeroTabsCheck campaignOwnedHeroTabsCheckComponent;
        internal CampaignOwnedHeroTabsCheck CampaignOwnedHeroTabsCheck => campaignOwnedHeroTabsCheckComponent ??= new CampaignOwnedHeroTabsCheck(this);
        [System.NonSerialized] CampaignPeriodicCheck campaignPeriodicCheckComponent;
        internal CampaignPeriodicCheck CampaignPeriodicCheck => campaignPeriodicCheckComponent ??= new CampaignPeriodicCheck(this);
        [System.NonSerialized] CampaignPetMagneticCheck campaignPetMagneticCheckComponent;
        internal CampaignPetMagneticCheck CampaignPetMagneticCheck => campaignPetMagneticCheckComponent ??= new CampaignPetMagneticCheck(this);
        [System.NonSerialized] CampaignPetMineCheck campaignPetMineCheckComponent;
        internal CampaignPetMineCheck CampaignPetMineCheck => campaignPetMineCheckComponent ??= new CampaignPetMineCheck(this);
        [System.NonSerialized] CampaignPetOctopusCheck campaignPetOctopusCheckComponent;
        internal CampaignPetOctopusCheck CampaignPetOctopusCheck => campaignPetOctopusCheckComponent ??= new CampaignPetOctopusCheck(this);
        [System.NonSerialized] CampaignPetOwnerCheck campaignPetOwnerCheckComponent;
        internal CampaignPetOwnerCheck CampaignPetOwnerCheck => campaignPetOwnerCheckComponent ??= new CampaignPetOwnerCheck(this);
        [System.NonSerialized] CampaignPhysicalAccuracyCheck campaignPhysicalAccuracyCheckComponent;
        internal CampaignPhysicalAccuracyCheck CampaignPhysicalAccuracyCheck => campaignPhysicalAccuracyCheckComponent ??= new CampaignPhysicalAccuracyCheck(this);
        [System.NonSerialized] CampaignPhysicalAuraCheck campaignPhysicalAuraCheckComponent;
        internal CampaignPhysicalAuraCheck CampaignPhysicalAuraCheck => campaignPhysicalAuraCheckComponent ??= new CampaignPhysicalAuraCheck(this);
        [System.NonSerialized] CampaignPiercingCheck campaignPiercingCheckComponent;
        internal CampaignPiercingCheck CampaignPiercingCheck => campaignPiercingCheckComponent ??= new CampaignPiercingCheck(this);
        [System.NonSerialized] CampaignProjectileArtCheckComponent campaignProjectileArtCheckComponentComponent;
        internal CampaignProjectileArtCheckComponent CampaignProjectileArtCheckComponent => campaignProjectileArtCheckComponentComponent ??= new CampaignProjectileArtCheckComponent(this);
        [System.NonSerialized] CampaignProjectileCheck campaignProjectileCheckComponent;
        internal CampaignProjectileCheck CampaignProjectileCheck => campaignProjectileCheckComponent ??= new CampaignProjectileCheck(this);
        [System.NonSerialized] CampaignQuestBattleDialogueCheck campaignQuestBattleDialogueCheckComponent;
        internal CampaignQuestBattleDialogueCheck CampaignQuestBattleDialogueCheck => campaignQuestBattleDialogueCheckComponent ??= new CampaignQuestBattleDialogueCheck(this);
        [System.NonSerialized] CampaignQuestPlayerCheck campaignQuestPlayerCheckComponent;
        internal CampaignQuestPlayerCheck CampaignQuestPlayerCheck => campaignQuestPlayerCheckComponent ??= new CampaignQuestPlayerCheck(this);
        [System.NonSerialized] CampaignRavenCheck campaignRavenCheckComponent;
        internal CampaignRavenCheck CampaignRavenCheck => campaignRavenCheckComponent ??= new CampaignRavenCheck(this);
        [System.NonSerialized] CampaignRavenWoundsPlayerCheck campaignRavenWoundsPlayerCheckComponent;
        internal CampaignRavenWoundsPlayerCheck CampaignRavenWoundsPlayerCheck => campaignRavenWoundsPlayerCheckComponent ??= new CampaignRavenWoundsPlayerCheck(this);
        [System.NonSerialized] CampaignRecoveryPlayerCheck campaignRecoveryPlayerCheckComponent;
        internal CampaignRecoveryPlayerCheck CampaignRecoveryPlayerCheck => campaignRecoveryPlayerCheckComponent ??= new CampaignRecoveryPlayerCheck(this);
        [System.NonSerialized] CampaignRegionAtlasCheck campaignRegionAtlasCheckComponent;
        internal CampaignRegionAtlasCheck CampaignRegionAtlasCheck => campaignRegionAtlasCheckComponent ??= new CampaignRegionAtlasCheck(this);
        [System.NonSerialized] CampaignRoleStrikeCheck campaignRoleStrikeCheckComponent;
        internal CampaignRoleStrikeCheck CampaignRoleStrikeCheck => campaignRoleStrikeCheckComponent ??= new CampaignRoleStrikeCheck(this);
        [System.NonSerialized] CampaignScreamerPlayerCheck campaignScreamerPlayerCheckComponent;
        internal CampaignScreamerPlayerCheck CampaignScreamerPlayerCheck => campaignScreamerPlayerCheckComponent ??= new CampaignScreamerPlayerCheck(this);
        [System.NonSerialized] CampaignSecretMissionCheck campaignSecretMissionCheckComponent;
        internal CampaignSecretMissionCheck CampaignSecretMissionCheck => campaignSecretMissionCheckComponent ??= new CampaignSecretMissionCheck(this);
        [System.NonSerialized] CampaignShortSquadCheck campaignShortSquadCheckComponent;
        internal CampaignShortSquadCheck CampaignShortSquadCheck => campaignShortSquadCheckComponent ??= new CampaignShortSquadCheck(this);
        [System.NonSerialized] CampaignSkillFigureCheck campaignSkillFigureCheckComponent;
        internal CampaignSkillFigureCheck CampaignSkillFigureCheck => campaignSkillFigureCheckComponent ??= new CampaignSkillFigureCheck(this);
        [System.NonSerialized] CampaignStageAutoBattleCheck campaignStageAutoBattleCheckComponent;
        internal CampaignStageAutoBattleCheck CampaignStageAutoBattleCheck => campaignStageAutoBattleCheckComponent ??= new CampaignStageAutoBattleCheck(this);
        [System.NonSerialized] CampaignStageListCheck campaignStageListCheckComponent;
        internal CampaignStageListCheck CampaignStageListCheck => campaignStageListCheckComponent ??= new CampaignStageListCheck(this);
        [System.NonSerialized] CampaignStunningStrikesCheck campaignStunningStrikesCheckComponent;
        internal CampaignStunningStrikesCheck CampaignStunningStrikesCheck => campaignStunningStrikesCheckComponent ??= new CampaignStunningStrikesCheck(this);
        [System.NonSerialized] CampaignTaggedPetAuraCheck campaignTaggedPetAuraCheckComponent;
        internal CampaignTaggedPetAuraCheck CampaignTaggedPetAuraCheck => campaignTaggedPetAuraCheckComponent ??= new CampaignTaggedPetAuraCheck(this);
        [System.NonSerialized] CampaignTeamSpiritQuestCheck campaignTeamSpiritQuestCheckComponent;
        internal CampaignTeamSpiritQuestCheck CampaignTeamSpiritQuestCheck => campaignTeamSpiritQuestCheckComponent ??= new CampaignTeamSpiritQuestCheck(this);
        [System.NonSerialized] CampaignTimePortalCheck campaignTimePortalCheckComponent;
        internal CampaignTimePortalCheck CampaignTimePortalCheck => campaignTimePortalCheckComponent ??= new CampaignTimePortalCheck(this);
        [System.NonSerialized] CampaignTitanCollectionCheck campaignTitanCollectionCheckComponent;
        internal CampaignTitanCollectionCheck CampaignTitanCollectionCheck => campaignTitanCollectionCheckComponent ??= new CampaignTitanCollectionCheck(this);
        [System.NonSerialized] CampaignToArenaCheck campaignToArenaCheckComponent;
        internal CampaignToArenaCheck CampaignToArenaCheck => campaignToArenaCheckComponent ??= new CampaignToArenaCheck(this);
        [System.NonSerialized] CampaignTournamentCheck campaignTournamentCheckComponent;
        internal CampaignTournamentCheck CampaignTournamentCheck => campaignTournamentCheckComponent ??= new CampaignTournamentCheck(this);
        [System.NonSerialized] CampaignTournamentHistoryCheck campaignTournamentHistoryCheckComponent;
        internal CampaignTournamentHistoryCheck CampaignTournamentHistoryCheck => campaignTournamentHistoryCheckComponent ??= new CampaignTournamentHistoryCheck(this);
        [System.NonSerialized] CampaignTrialPortalCheck campaignTrialPortalCheckComponent;
        internal CampaignTrialPortalCheck CampaignTrialPortalCheck => campaignTrialPortalCheckComponent ??= new CampaignTrialPortalCheck(this);
        [System.NonSerialized] CampaignTrophyRoadCheck campaignTrophyRoadCheckComponent;
        internal CampaignTrophyRoadCheck CampaignTrophyRoadCheck => campaignTrophyRoadCheckComponent ??= new CampaignTrophyRoadCheck(this);
        [System.NonSerialized] CampaignUltimateBypassCheck campaignUltimateBypassCheckComponent;
        internal CampaignUltimateBypassCheck CampaignUltimateBypassCheck => campaignUltimateBypassCheckComponent ??= new CampaignUltimateBypassCheck(this);
        [System.NonSerialized] CampaignUltimateInjuryCheck campaignUltimateInjuryCheckComponent;
        internal CampaignUltimateInjuryCheck CampaignUltimateInjuryCheck => campaignUltimateInjuryCheckComponent ??= new CampaignUltimateInjuryCheck(this);
        [System.NonSerialized] CampaignUnownedHeroCheck campaignUnownedHeroCheckComponent;
        internal CampaignUnownedHeroCheck CampaignUnownedHeroCheck => campaignUnownedHeroCheckComponent ??= new CampaignUnownedHeroCheck(this);
        [System.NonSerialized] CampaignUtilityPetCheck campaignUtilityPetCheckComponent;
        internal CampaignUtilityPetCheck CampaignUtilityPetCheck => campaignUtilityPetCheckComponent ??= new CampaignUtilityPetCheck(this);
        [System.NonSerialized] CampaignVampireTouchCheck campaignVampireTouchCheckComponent;
        internal CampaignVampireTouchCheck CampaignVampireTouchCheck => campaignVampireTouchCheckComponent ??= new CampaignVampireTouchCheck(this);
        [System.NonSerialized] CampaignWorkshopCheck campaignWorkshopCheckComponent;
        internal CampaignWorkshopCheck CampaignWorkshopCheck => campaignWorkshopCheckComponent ??= new CampaignWorkshopCheck(this);
        [System.NonSerialized] CityEventPlayerCheck cityEventPlayerCheckComponent;
        internal CityEventPlayerCheck CityEventPlayerCheck => cityEventPlayerCheckComponent ??= new CityEventPlayerCheck(this);
        [System.NonSerialized] CombatTargetCheckComponent combatTargetCheckComponentComponent;
        internal CombatTargetCheckComponent CombatTargetCheckComponent => combatTargetCheckComponentComponent ??= new CombatTargetCheckComponent(this);
        [System.NonSerialized] NetworkPortPlayerCheck networkPortPlayerCheckComponent;
        internal NetworkPortPlayerCheck NetworkPortPlayerCheck => networkPortPlayerCheckComponent ??= new NetworkPortPlayerCheck(this);
        [System.NonSerialized] PetBuildingCheck petBuildingCheckComponent;
        internal PetBuildingCheck PetBuildingCheck => petBuildingCheckComponent ??= new PetBuildingCheck(this);
    }
}
#endif
