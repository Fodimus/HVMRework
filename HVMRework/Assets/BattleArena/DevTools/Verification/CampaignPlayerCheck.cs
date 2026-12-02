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

namespace BattleArena.Verification
{
    // Drives the actual standalone uGUI controls. A second player process verifies recovery.
    public sealed partial class CampaignPlayerCheck : MonoBehaviour
    {
        string folder;
        bool reload;
        bool verifyTraining;
        bool introOnly;
        string guildMode, guildName;
        string collectionCheck;
        string checkMode;
        string error;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Install()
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
            if(runner.checkMode.StartsWith("arena-chest-",StringComparison.Ordinal) || runner.checkMode.StartsWith("arena-unrated-",StringComparison.Ordinal)) runner.PrepareArenaChestCheck();
            if(runner.checkMode.StartsWith("hero-overview") && runner.checkMode!="hero-overview-cold") runner.PrepareHeroOverview();
            if(runner.checkMode.StartsWith("campaign-short-squad",StringComparison.Ordinal)) runner.PrepareShortCampaignSquad();
            if(runner.checkMode.StartsWith("campaign-defeat-")) runner.PrepareCampaignDefeat();
            if(runner.checkMode.StartsWith("hydra-ranking",StringComparison.Ordinal)) runner.PrepareHydraRankingCheck();
            if(runner.checkMode=="hero-sheet-windows") runner.PrepareHeroSheetWindows();
            if(runner.checkMode=="unowned-heroes") runner.PrepareUnownedHeroes();
            if(runner.checkMode=="hero-card-interactions") runner.PrepareHeroCardInteractions();
            if(runner.checkMode=="hero-equipment-dialogs") runner.PrepareHeroEquipmentDialogs();
            if(runner.checkMode.StartsWith("campaign-stage-list-",StringComparison.Ordinal)) runner.PrepareCampaignStageList();
            if(runner.checkMode=="campaign-atlas-tour") runner.PrepareRegionAtlas();
            if(runner.checkMode.StartsWith("chapter-notice-",StringComparison.Ordinal)) runner.PrepareChapterNotice();
            if (runner.checkMode.StartsWith("episode-first-map-cityevents",StringComparison.Ordinal))
                runner.PrepareCityEvents();
            if (runner.QuestStoryCheck && (runner.checkMode.EndsWith("-auto",StringComparison.Ordinal) || runner.checkMode.EndsWith("-click",StringComparison.Ordinal)))
                runner.PrepareQuestBattleStory();
            if (runner.checkMode=="episode-first-map-book-expired") runner.PrepareExpiredBook();
            if (runner.checkMode=="episode-first-map-book-complete") runner.PrepareBookBoundary(240);
            if (runner.checkMode=="episode-first-map-book-track") runner.PrepareBookBoundary(240);
            const string partialBook="episode-first-map-book-partial";
            if (runner.checkMode.StartsWith(partialBook,StringComparison.Ordinal) &&
                int.TryParse(runner.checkMode.Substring(partialBook.Length),out int bookStars)) runner.PrepareBookBoundary(bookStars);
            if (runner.checkMode=="episode-first-map-book-boundary12" || runner.checkMode=="episode-first-map-book-boundary15")
                runner.PrepareBookBoundary(runner.checkMode.EndsWith("12",StringComparison.Ordinal)?12:15);
            runner.SetIslandVerificationCalendar();
            if (runner.checkMode.StartsWith("titan-collection",StringComparison.Ordinal)) runner.PrepareTitanCollection();
            if (runner.checkMode is "pet-building-owner" or "pet-building-locked") runner.PreparePetOwnerCheck();
            if (runner.checkMode == "pet-building-open") runner.PreparePetBuildingCheck();
            if (runner.checkMode == "pet-bombardier") runner.PreparePetMineCheck();
            if (runner.checkMode == "pet-octopus") runner.PreparePetOctopusCheck();
            if (runner.checkMode == "pet-magnetic") runner.PrepareMagneticCheck();
            if (runner.checkMode=="bag-sale") runner.PrepareBagSale();
            if (runner.checkMode.StartsWith("bag-runes",StringComparison.Ordinal)) runner.PrepareBagRunes();
            if (runner.checkMode=="bag-fragments") runner.PrepareFragmentStacks();
            if (runner.checkMode=="bag-quantum") runner.PrepareQuantumStacks();
            if (runner.checkMode.StartsWith("bag-relics-",StringComparison.Ordinal)) runner.PrepareRelicBag();
            if (runner.checkMode.StartsWith("bag-item-",StringComparison.Ordinal)) runner.PrepareBagItemDetails();
            if (runner.checkMode.StartsWith("hero-owned-tabs-",StringComparison.Ordinal)) runner.PrepareOwnedHeroTabs();
            if (runner.checkMode == "hero-appearances") runner.PrepareUnlockedWardrobe();
            if (runner.checkMode.StartsWith("hero-roster-",StringComparison.Ordinal)) runner.PrepareHeroRosterCheck();
            if (runner.checkMode is "bag-dose" or "bag-dose-pet" or "feature-windows") runner.PrepareBagDose();
            if (runner.checkMode=="dungeon-expedition") runner.PrepareDungeonExpedition();
            else if (runner.checkMode!="dungeon-expedition-restore" && runner.checkMode.StartsWith("dungeon-",StringComparison.Ordinal))
                runner.PrepareDungeonCheck();
            if (runner.checkMode is "pet-cat-aura" or "pet-fly-aura" or "pet-pixie-aura" or "pet-bowie-aura") runner.PrepareTaggedPetCampaign();
            if (runner.UtilityPetScenario) runner.PrepareUtilityPetCampaign();
            if (runner.checkMode is "login-calendar" or "login-calendar-restore") runner.PrepareLoginCalendar();
            if (runner.checkMode == "combat-joker") runner.PrepareJokerPlayerCheck();
            if (runner.checkMode == "combat-accuracy") runner.PrepareAccuracyPlayerCheck();
            if (runner.checkMode == "combat-critical") runner.PrepareCriticalPlayerCheck();
            if (runner.checkMode == "combat-raven-wounds") runner.PrepareRavenWoundsPlayer();
            if (runner.checkMode is "combat-flipper" or "combat-jetti") runner.PrepareCriticalAuraParty();
            if (runner.checkMode == "combat-critical-shots") runner.PrepareCriticalShotsCheck();
            if (runner.checkMode == "combat-lifesteal") runner.PrepareLifeStealPlayerCheck();
            if (runner.checkMode == "combat-faction") runner.PrepareFactionPlayerCheck();
            if (runner.checkMode == "combat-alliance") runner.PrepareAlliancePlayerCheck();
            if (runner.checkMode == "combat-recovery") runner.PrepareRecoveryCheck();
            if (runner.checkMode == "combat-healing") runner.PrepareHealingPlayerCheck();
            if (runner.checkMode == "combat-nosferatu") runner.PrepareNosferatuPlayerCheck();
            if (runner.checkMode == "pet-screamer") runner.PrepareScreamerPlayerCheck();
            if (runner.checkMode == "arena-early-access" || runner.checkMode == "arena-below-access")
                runner.PrepareArenaEarlyAccess();
            if (runner.checkMode.StartsWith("campaign-hire-",StringComparison.Ordinal)) runner.PrepareCampaignHireUi();
            if (runner.checkMode.StartsWith("campaign-loan-",StringComparison.Ordinal)) runner.PrepareCampaignLoan();
            if (runner.checkMode == "expert-raid") runner.PrepareExpertRaid();
            if (runner.checkMode == "stage-autobattle-series") runner.PrepareStageAutoBattleSeries();
            if (runner.checkMode == "campaign-trophy-road") runner.PrepareCampaignTrophyRoadCheck();
            if (runner.checkMode == "equipment-sources") runner.PrepareEquipmentSources();
            if (runner.checkMode == "world-navigation-late") runner.PrepareLateWorldMap();
            if (runner.checkMode == "intro-quests") runner.PrepareIntroQuestCheck();
            if (runner.checkMode == "combat-physical-aura") runner.PreparePhysicalAuraCheck();
            if (runner.checkMode == "combat-allied-auras") runner.PrepareAlliedAuraCheck();
            if (runner.checkMode == "combat-raven") runner.PrepareRavenCheck();
            if (runner.checkMode == "combat-role-strikes") runner.PrepareRoleStrikeCheck();
            if (runner.checkMode == "combat-projectiles") runner.PrepareProjectileCheck();
            if (runner.checkMode == "campaign-early-arrows" || runner.checkMode == "campaign-cold-arrow")
                runner.PrepareEarlyArrowCheck();
            if (runner.checkMode == "combat-death-effects") runner.PrepareDeathEffectCheck();
            if (runner.checkMode == "combat-periodic") runner.PreparePeriodicCampaign();
            if (runner.checkMode == "daily-trials") runner.PrepareTrialCheck();
            if (runner.checkMode == "island-catalog") runner.PrepareTrialCheck();
            if (runner.checkMode == "combat-hostile-aura") runner.PrepareHostileAuraCheck();
            if (runner.checkMode is "trial-portal" or "trial-portal-locked" or "trial-portal-enter" or "trial-portal-city") runner.PrepareTrialCheck();
            if (runner.checkMode == "combat-knockback") runner.PrepareKnockbackCheck();
            if (runner.checkMode == "city-market") runner.PrepareCityMarketCheck();
            if (runner.checkMode is "guardian-island" or "guardian-island-locked" or "guardian-island-enter") runner.PrepareGuardianCheck();
            if (runner.checkMode == "boss-raid-win" || runner.checkMode == "boss-raid-loss" ||
                runner.checkMode == "boss-raid-locked" || runner.checkMode == "boss-raid-enter" ||
                runner.checkMode == "boss-chest-open") runner.PrepareBossRaidCheck();
            if (runner.checkMode == "daily-quests") runner.PrepareDailyQuestCheck();
            if (runner.checkMode == "workshop-open") runner.PrepareWorkshop();
            if (runner.checkMode == "enchant-equipment") runner.PrepareEnchantPlayerCheck();
            if (runner.checkMode is "daily-chest-open" or "daily-chest-restore" or "daily-chest-royal" or "daily-chest-royal-restore")
            {
                BattleArena.Portals.IslandRules.UseVerificationDay(20786);
                if (runner.checkMode == "daily-chest-open") runner.PrepareDailyChestPlayerCheck();
                if (runner.checkMode == "daily-chest-royal") runner.PrepareDailyChestRoyal();
            }
            if (runner.checkMode == "ice-summon") runner.PrepareIceSummonCheck();
            if (runner.checkMode == "portal-enter" || runner.checkMode == "portal-loss")
                runner.PrepareTimePortalCheck();
            if (runner.checkMode is "skill-figures" or "skill-figure-detail") runner.PrepareSkillFigureCheck();
            if (runner.checkMode == "combat-stunning-strikes") runner.PrepareStunningStrikesCheck();
            if (runner.checkMode is "campaign-interrupt-magic" or "campaign-interrupt-physical")
                runner.PrepareInterruptParty();
            if (runner.checkMode == "combat-piercing") runner.PreparePiercingCheck();
            if (runner.checkMode == "combat-ultimate-injury") runner.PrepareUltimateInjury();
            if (runner.checkMode == "combat-ultimate-bypass") runner.PrepareUltimateBypass();
            if (runner.checkMode == "combat-enchantress-volley") runner.PrepareUltimateBypass(697);
            if (runner.checkMode == "combat-vampire-touch") runner.PrepareVampireTouchCheck();
            if(runner.checkMode=="equipment-craft") runner.PrepareEquipmentCraftingCheck();
            if(runner.checkMode=="team-spirit") runner.PrepareTeamSpiritQuestCheck();
            if(runner.checkMode=="combat-energy") runner.PrepareCombatEnergyCheck();
            if(runner.checkMode=="merlin-beam") runner.PrepareMerlinBeamCheck();
            if(runner.checkMode=="energy-purchase") runner.PrepareEnergyPurchaseCheck();
            if(runner.checkMode == "tournament-left" || runner.checkMode == "tournament-right" || runner.checkMode == "tournament-locked")
                runner.PrepareTournamentCheck();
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
                runner.PrepareGuildExpeditionShopCheck();
            }
        }

        IEnumerator SelectedScenario()
        {
            if(checkMode.StartsWith("campaign-stage-list-",StringComparison.Ordinal)) return CampaignStageListScenario();
            if(checkMode.StartsWith("hydra-ranking-events-",StringComparison.Ordinal)) return RunGuildEventsCheck();
            if(checkMode.StartsWith("bag-relics-sockets",StringComparison.Ordinal)) return RelicSocketScenario();
            if(checkMode.StartsWith("hero-sheet-windows",StringComparison.Ordinal)) return HeroSheetWindowsScenario();
            if(checkMode is "unowned-heroes" or "unowned-heroes-restore") return UnownedHeroesScenario();
            if(checkMode.StartsWith("hero-card-interactions",StringComparison.Ordinal)) return HeroCardInteractions();
            if(checkMode.StartsWith("hero-equipment-dialogs",StringComparison.Ordinal)) return HeroEquipmentDialogsScenario();
            if(checkMode.StartsWith("campaign-hire-",StringComparison.Ordinal)) return CampaignHireUiScenario();
            if(checkMode.StartsWith("campaign-loan-",StringComparison.Ordinal)) return CampaignLoanScenario();
            if(checkMode is "campaign-atlas-tour" or "campaign-atlas-restore") return RegionAtlasScenario();
            if (checkMode.StartsWith("episode-first-map-book-partial",StringComparison.Ordinal) ||
                checkMode.StartsWith("episode-first-map-book-track",StringComparison.Ordinal)) return FirstEpisodeCaptureScenario();
            if(checkMode.StartsWith("chapter-notice-",StringComparison.Ordinal)) return ChapterNoticeScenario();
            if(QuestStoryCheck || checkMode.StartsWith("episode-first-map-cityevents",StringComparison.Ordinal)) return FirstEpisodeCaptureScenario();
            switch(checkMode)
            {
                case "hydra-ranking": case "hydra-ranking-reopen": return RunHydraRankingCheck();
                case "hero-overview": case "hero-overview-cold": case "hero-overview-paragon-locked": case "hero-overview-paragon-open":
                case "hero-overview-rating-1": case "hero-overview-rating-2": return HeroOverviewScenario();
                case "campaign-short-squad": case "campaign-short-squad-full": return RunShortCampaignSquad();
                case "campaign-defeat-next": case "campaign-defeat-skills": case "campaign-defeat-cold": return RunCampaignDefeat();
                case "arena-chest-rush": case "arena-chest-rush-restore": return ArenaChestScenario();
                case "pet-building-locked": case "pet-building-owner": case "pet-building-owner-restore": return PetOwnerScenario();
                case "pet-building-open": case "pet-building-resume": case "pet-building-restore": return PetBuildingScenario();
                case "pet-bombardier": case "pet-bombardier-resume": case "pet-bombardier-restore": return PetMineScenario();
                case "pet-octopus": return PetOctopusScenario();
                case "pet-magnetic": return MagneticScenario();
                case "pet-cat-aura": case "pet-fly-aura": case "pet-pixie-aura": case "pet-bowie-aura": return TaggedPetCampaign();
                case "login-calendar": case "login-calendar-restore": return LoginCalendarScenario();
                case "combat-joker": return JokerPlayerScenario();
                case "combat-accuracy": return AccuracyPlayerScenario();
                case "combat-critical": return CriticalPlayerScenario();
                case "combat-critical-shots": return CriticalShotsScenario();
                case "combat-lifesteal": return LifeStealPlayerScenario();
                case "combat-faction": return FactionPlayerScenario();
                case "combat-alliance": return AlliancePlayerScenario();
                case "combat-recovery": return RecoveryScenario();
                case "combat-healing": return HealingPlayerScenario();
                case "combat-nosferatu": return NosferatuPlayerScenario();
                case "pet-screamer": return ScreamerPlayerScenario();
                case "arena-early-access": case "arena-below-access": return ArenaEarlyAccessScenario();
                case "expert-raid": case "expert-raid-cold": return ExpertRaidScenario();
                case "stage-autobattle-series": return StageAutoBattleSeriesScenario();
                case "campaign-trophy-road": case "campaign-trophy-road-restore": return RunCampaignTrophyRoadCheck();
                case "equipment-sources": case "equipment-sources-restore": return EquipmentSourcesScenario();
                case "world-navigation": case "world-navigation-late": case "world-navigation-resume": return RunWorldNavigation();
                case "intro-quests": case "intro-quests-restore": return RunIntroQuestCheck();
                case "combat-physical-aura": return RunPhysicalAuraCheck();
                case "combat-allied-auras": return RunAlliedAuraCheck();
                case "combat-raven": return RunRavenCheck();
                case "combat-raven-wounds": case "combat-raven-wounds-restore": return RavenWoundsPlayerScenario();
                case "pet-lucky-penetration": case "pet-kotsume-penetration": return UtilityPetCampaign();
                case "titan-collection": case "titan-collection-locked": return TitanCollectionScenario();
                case "combat-flipper": case "combat-jetti": case "combat-flipper-restore": return CriticalAuraPartyScenario();
                case "combat-role-strikes": return RunRoleStrikeCheck();
                case "combat-projectiles": return RunProjectileCheck();
                case "campaign-early-arrows": case "campaign-cold-arrow": return EarlyArrowScenario();
                case "projectile-art-v27": return ProjectileArtScenario();
                case "episode-first-capture": case "episode-first-restore": return FirstEpisodeCaptureScenario();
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
                    return FirstEpisodeCaptureScenario();
                case "combat-death-effects": return RunDeathEffectCheck();
                case "combat-periodic": case "combat-periodic-restore": return PeriodicCampaignScenario();
                case "arena-chest-start": case "arena-chest-peer": case "arena-chest-claim": case "arena-chest-restore": return ArenaChestScenario();
                case "arena-souls": case "arena-souls-cold": case "arena-souls-progress": return ArenaSoulScenario();
                case "daily-trials": case "daily-trials-restore": return DailyTrialQuestScenario();
                case "island-catalog": case "island-catalog-restore": return IslandCatalogScenario();
                case "island-legacy-time": case "island-legacy-trial": return IslandUpgradeScenario();
                case "island-final-tiers": return RunIslandFinalTiers();
                case "combat-hostile-aura": return RunHostileAuraCheck();
                case "arena-economy-store": case "arena-economy-restore": case "arena-economy-peer": return ArenaEconomyScenario();
                case "trial-portal": case "trial-portal-enter": case "trial-portal-locked":
                case "trial-portal-resume": case "trial-portal-restore": case "trial-portal-city": return TrialPortalScenario();
                case "combat-knockback": return RunKnockbackCheck();
                case "city-market": case "city-market-restore": return CityMarketScenario();
                case "audio-settings": case "audio-settings-restore": return AudioScenario();
                case "guardian-island": case "guardian-island-locked": case "guardian-island-enter":
                case "guardian-island-restore": case "guardian-island-resume": return GuardianScenario();
                case "hydra-start": case "hydra-enter": case "hydra-finish": case "hydra-claim": case "hydra-restore":
                    return RunHydraCheck();
                case "boss-raid-win": case "boss-raid-loss": case "boss-raid-locked": case "boss-raid-enter":
                case "boss-raid-resume": case "boss-raid-restore": case "boss-chest-open": case "boss-chest-restore":
                    return BossRaidScenario();
                case "daily-quests": case "daily-restore": return RunDailyQuestCheck();
                case "enchant-equipment": case "enchant-equipment-restore": return EnchantPlayerScenario();
                case "daily-chest-open": case "daily-chest-restore": return RunDailyChestPlayerCheck();
                case "daily-chest-royal": case "daily-chest-royal-restore": return DailyChestRoyalScenario(checkMode);
                case "workshop-open": case "workshop-restore": return WorkshopScenario();
                case "daily-arena-receipt": return DailyArenaReceiptScenario();
                case "ice-summon": return IceSummonScenario();
                case "arena-ice-replay": return ArenaIceReplayScenario();
                case "stage-autobattle": case "stage-autobattle-restore": return StageAutoBattleScenario();
                case "portal-locked": case "portal-enter": case "portal-resume": case "portal-restore":
                case "portal-loss": return TimePortalScenario();
                case "tournament-left": case "tournament-right": case "tournament-restore": case "tournament-locked":
                    return RunTournamentCheck();
                case "tournament-history-restore": return TournamentHistoryRestoreScenario();
                case "tournament-next-left": case "tournament-next-right": return StartSecondTournamentCheck();
                case "merlin-beam": return MerlinBeamScenario();
                case "energy-purchase": case "energy-purchase-restore": return EnergyPurchaseScenario();
                case "evolution-path":
                case "evolution-restore": return EvolutionScenario(checkMode);
                case "art-roster": return ArtRosterScenario();
                case "skill-figures": case "skill-figure-detail": return SkillFigureScenario();
                case "combat-stunning-strikes": return StunningStrikesScenario();
                case "campaign-interrupt-magic": case "campaign-interrupt-physical": return InterruptPartyScenario();
                case "combat-piercing": return PiercingScenario();
                case "combat-ultimate-injury": return UltimateInjuryScenario();
                case "combat-ultimate-injury-restore": return UltimateInjuryRestoreScenario();
                case "combat-ultimate-bypass": return UltimateBypassScenario();
                case "combat-ultimate-bypass-restore": return UltimateBypassRestoreScenario();
                case "combat-enchantress-volley": return EnchantressVolleyScenario();
                case "combat-vampire-touch": return VampireTouchScenario();
                case "cast-roster": return CastRosterScenario();
                case "team-spirit":
                case "team-spirit-restore": return RunTeamSpiritQuestCheck();
                case "combat-targets": return CombatTargetsScenario();
                case "combat-energy": return CombatEnergyScenario();
                case "collection-skills": return CollectionSkillScenario();
                case "bag-item-claw":
                case "bag-item-selection": return BagItemDetailsScenario();
                case "hero-owned-tabs-14":
                case "hero-owned-tabs-15":
                case "hero-owned-tabs-unlocked": return OwnedHeroTabsScenario();
                case "hero-roster-low":
                case "hero-roster-empty":
                case "hero-roster-filters": return HeroRosterScenario();
                case "hero-appearances": return HeroAppearancesScenario();
                case "collection-injury": return CollectionInjuryScenario();
                case "collection-bypass": return CollectionBypassScenario();
                case "equipment-craft": return EquipmentCraftingScenario();
                case "feature-windows": return FeatureWindowScenario();
                case "bag-dose": case "bag-dose-restore": case "bag-dose-pet": return BagDoseScenario();
                case "bag-runes": case "bag-runes-cold": return BagRunesScenario();
                case "bag-fragments": case "bag-fragments-restore": return BagFragmentsScenario();
                case "bag-quantum": case "bag-quantum-cold": return BagQuantumScenario();
                case "bag-relics-locked": case "bag-relics-empty": case "bag-relics-owned": case "bag-relics-cold": return RelicBagScenario();
                case "dungeon-locked": case "dungeon-enter": case "dungeon-reopen": case "dungeon-loot":
                case "dungeon-retry": case "dungeon-restore": case "dungeon-upper":
                case "dungeon-visits": case "dungeon-journal": case "dungeon-reset": case "dungeon-reset-restore": return DungeonScenario();
                case "dungeon-expedition": case "dungeon-expedition-restore": return DungeonExpeditionScenario();
                case "dungeon-leaders-first": case "dungeon-leaders-new": case "dungeon-leaders-compare":
                case "dungeon-leaders-second": return DungeonLeadersScenario();
                case "bag-sale":
                case "bag-sale-restore": return BagSaleScenario(checkMode);
                case "chapter-clear": return ChapterClearScenario();
                case "chapter-restore": return ChapterRestoreScenario();
                case "campaign-boss": return CampaignBossScenario();
                case "arena-campaign-entry": return CampaignToArena();
            }
            if(arenaCheck!=null) return ArenaScenario();
            if(guildMode!=null) return GuildScenario();
            return collectionCheck!=null ? QuestPath() : Scenario();
        }

        static IEnumerator RunIslandFinalTiers()
        {
            Debug.Log("ISLAND_FINAL_TIERS " + IslandFinalTierCheck.Run());
            yield break;
        }

        IEnumerator Start()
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
                !UtilityPetScenario && !checkMode.StartsWith("titan-collection",StringComparison.Ordinal) &&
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
                if (!FindFirstObjectByType<Presentation.CampaignView>()) yield return null;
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

        void CollectErrors(string text, string _, LogType kind)
        {
            if (error != null || (kind != LogType.Error && kind != LogType.Exception && kind != LogType.Assert)) return;
            error = text;
            // Unity can stop a nested coroutine before the parent gets another MoveNext.
            Debug.Log("ARENA_CHECK_FAIL " + checkMode + " " + text);
            Application.Quit(2);
        }

        static void Require(bool condition, string reason)
        {
            if (!condition) throw new InvalidOperationException(reason);
        }

        static Button ButtonNamed(string name) => FindObjectsByType<Button>(FindObjectsSortMode.None)
            .FirstOrDefault(b => b.isActiveAndEnabled && b.IsInteractable() &&
                (b.name == name || (b.name == "Face" && b.transform.parent.name == name)));

        static void Click(string name)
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

        PlayerJourney Saved() => JsonUtility.FromJson<PlayerJourney>(
            File.ReadAllText(Path.Combine(folder, "campaign-v1.json")));

        void Capture(string name, int width=0, int height=0)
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

        static void EnterText(string name, string value)
        {
            var control = FindObjectsByType<InputField>(FindObjectsSortMode.None).First(f => f.name == name);
            control.text = value;
        }

        static CustomYieldInstruction AwaitButton(string name)
        {
            float until = Time.realtimeSinceStartup + 15;
            return new WaitUntil(() => ButtonNamed(name) || Time.realtimeSinceStartup >= until);
        }

        IEnumerator GuildScenario()
        {
            yield return AwaitButton("CityBuilding6"); Click("CityBuilding6");
            if(guildMode.StartsWith("guild-shop-",StringComparison.Ordinal))
            {
                yield return GuildExpeditionShopScenario();
                yield break;
            }
            if(guildMode=="guild-locked")
            {
                yield return GuildLockedScenario();
                yield break;
            }
            if(guildMode=="guild-leave")
            {
                yield return PressVisibleWindowButton("Leave");
                yield return PressVisibleWindowButton("ConfirmGuildLeave");
                yield return AwaitButton("GuildSearchTab");
                Require(ButtonNamed("GuildSearchTab") && !ButtonNamed("Leave"),"Confirmed departure did not close the member roster");
                yield break;
            }
            if(guildMode=="guild-request-mode")
            {
                yield return PressVisibleWindowButton("GuildEdit");
                yield return PressVisibleWindowButton("GuildTypeNext");
                yield return PressVisibleWindowButton("SaveGuildSettings");
                yield return AwaitButton("Leave");
                Require(EntryText("AdmissionType").text=="По заявке","Request-only admission was not saved");
                yield break;
            }
            if(guildMode=="guild-apply")
            {
                yield return PressVisibleWindowButton("GuildSearchTab");
                EnterText("GuildQuery",guildName); Click("Search");
                yield return PressVisibleWindowButton("Join0");
                yield return ArenaWait(()=>FindObjectsByType<Text>(FindObjectsSortMode.None).Any(t=>t.text=="Заявка подана"),12);
                Require(!ButtonNamed("Leave") && FindObjectsByType<Text>(FindObjectsSortMode.None).Any(t=>t.text=="Заявка подана"),
                    "Applicant did not receive the pending state");
                yield break;
            }
            if(guildMode=="guild-review")
            {
                yield return PressVisibleWindowButton("GuildChatTab");
                yield return PressVisibleWindowButton("GuildChatFilter");
                Button Pending()=>FindObjectsByType<Button>(FindObjectsSortMode.None).FirstOrDefault(b=>b.name.StartsWith("AcceptApplication",StringComparison.Ordinal) && b.IsInteractable());
                yield return ArenaWait(()=>Pending(),12);
                Require(Pending(),"No join request in the leader's chat");
                yield return new WaitForEndOfFrame(); Capture("guild-admission-request.png");
                yield return PressVisibleWindowButton(Pending().name);
                yield return ArenaWait(()=>GameObject.Find("EmptyChat"),12);
                Require(!Pending(),"Approved request remains active");
                yield return PressVisibleWindowButton("GuildMemberTab");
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
                    yield return GuildCreateEntryScenario(description);
                }
                else
                {
                    yield return GuildFindEntryScenario(description);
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
            yield return PressVisibleWindowButton("MemberInfo0");
            yield return PressVisibleWindowButton("Back");
            yield return PressVisibleWindowButton("GuildOrderActivity");
            Require(EntryText("ActivityPoints").text=="-" && EntryText("Member0"),"Activity list must keep members with unpublished scores");
            yield return new WaitForEndOfFrame(); Capture("guild-activity.png");
            yield return PressVisibleWindowButton("GuildOrderRating");
            yield return PressVisibleWindowButton("Leave");
            Require(ButtonNamed("ConfirmGuildLeave"),"Leave requires a separate confirmation");
            RequireGuildPromptHasNoCross("GuildLeavePrompt");
            yield return new WaitForSecondsRealtime(.35f);
            yield return new WaitForEndOfFrame(); Capture("guild-leave-confirmation.png");
            yield return PressVisibleWindowButton("CancelGuildLeave");
            yield return AwaitButton("Leave");
            if(guildMode=="guild-create") yield return GuildOwnerEditScenario(description);
            yield return PressVisibleWindowButton("GuildEventsTab");
            yield return PressVisibleWindowButton("GuildRecruitTab");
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
            yield return GuildMercenaryScenario();
            Click("GuildChatTab"); yield return AwaitButton("GuildChatPost");
            if(guildMode=="guild-create") { Click("GuildChatPost"); yield return AwaitButton("GuildSend"); EnterText("GuildChatInput",message); Click("GuildSend"); }
            bool HasMessage() => FindObjectsByType<Text>(FindObjectsSortMode.None).Any(t=>t.name.StartsWith("Message") && t.text==message);
            yield return ArenaWait(HasMessage,15); Require(HasMessage(),"Shared alliance message did not load");
            yield return PressVisibleWindowButton("GuildChatFilter");
            Require(!HasMessage(),"Requests filter still displays ordinary messages");
            yield return PressVisibleWindowButton("GuildChatFilter");
            Require(HasMessage(),"Message missing after restoring chat");
            yield return new WaitForEndOfFrame(); Capture(guildMode+"-chat.png");
            Click("Back"); yield return AwaitButton("CityBuilding6");
            Require(ButtonNamed("CityBuilding6") && !ButtonNamed("GuildChatTab"),"Guild did not return to the city");
        }

        IEnumerator OpenOpeningSkills()
        {
            // The opening map's bag returns to the owner's equipment, which has the Skills tab.
            Click("Inventory"); yield return AwaitButton("Back"); Click("Back");
            yield return AwaitButton("Skills"); Click("Skills"); yield return null;
        }

        IEnumerator FinishOpeningBattle()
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

        IEnumerator Scenario()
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
            VerifyMapIntroduction(0);
            Click("EpisodeDialogNext"); yield return null;
            VerifyMapIntroduction(1);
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
    }
}
#endif
