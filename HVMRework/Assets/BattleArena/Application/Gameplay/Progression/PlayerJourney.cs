using System;
using BattleArena.Ports;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using BattleArena.Campaign;
using UnityEngine;
using BattleArena.Arena.Training;
using BattleArena.Progression;
using BattleArena.BossRaids;
using BattleArena.Items;
using BattleArena.Tables;
using BattleArena.Online;
using BattleArena.CityEvents;
using BattleArena.Combat;
using BattleArena.Collection;
using BattleArena.Dungeon;
using BattleArena.Market;
using BattleArena.Guardians;
using BattleArena.Items.Crafting;
using BattleArena.Pets;
using BattleArena.Portals;
using BattleArena.Tournaments;
using BattleArena.Quests;
using BattleArena.Trials;
namespace BattleArena.Progression
{
    [Serializable]
    public sealed class HeroProgress
    {
        // The original hero records use both fields. An existing Unity save starts at zero.
        public int potential,paragon;
        public string selectedAppearance;
        public List<WornEnchantment> wornEnchantments;
        // The source has two sockets. An absent or zero quality means the socket has no core.
        public int[] relicSocketQualities;
        public int unitId;
        public int level = 2;
        public long experience;
        public int stars = 1;
        public int rank = 1;
        public int[] equipment = Array.Empty<int>();
        public List<LearnedSkill> trainedSkills = new List<LearnedSkill>();

        // An absent override leaves the level in the assigned slot's original definition.
        public int SkillLevelOverride(int skillId) =>
            trainedSkills?.Find(s => s.skillId == skillId)?.level ?? -1;

        public void GainExperience(int amount, int[] thresholds, int levelCap)
        {
            experience = checked(experience + amount);
            while (level < levelCap && level < thresholds.Length && thresholds[level - 1] > 0
                   && experience >= thresholds[level - 1])
            {
                experience -= thresholds[level - 1];
                level++;
            }
        }
internal HeroAdvancement HeroAdvancement => new HeroAdvancement(this);
internal HeroProgressHeroAppearanceProgress HeroProgressHeroAppearanceProgress => new HeroProgressHeroAppearanceProgress(this);
internal EquipmentEnchantingComponent EquipmentEnchantingComponent => new EquipmentEnchantingComponent(this);
internal HeroProgressHeroRelicProgress HeroProgressHeroRelicProgress => new HeroProgressHeroRelicProgress(this);
    }

    [Serializable]
    public sealed class StageAttempt
    {
        public string token;
        public int stageId;
        public EquipmentSourceReturn equipmentSource;
        public CampaignHiredHero campaignHire;
        public bool HasHiredHero => !string.IsNullOrEmpty(campaignHire?.requestId) && campaignHire.hero?.unitId>0;
        // First portal build saved only this flag; retain interrupted attempts on update.
        [SerializeField] bool timePortal = false;
        public StageAttemptKind kind;
        public StageAttemptKind Kind => timePortal ? StageAttemptKind.TimePortal : kind;
        public bool IsBossRaid => Kind == StageAttemptKind.BossRaid;
        public long portalDay, trialDay;
        public int islandRulesVersion;
        public int energyPaid;
        public int questDialogueLinesRead;
        public int portFlight, portSector, portOpponent;
        public int[] team;
    }

    [Serializable]
    public sealed class PlayerJourney
    {
        public List<ArenaTrainingReceipt> arenaTrainingWins = new List<ArenaTrainingReceipt>();
        public ArenaTrainingReceipt lastArenaTrainingResult;
        public List<BossRaidChestReceipt> bossRaidChestReceipts;
        public List<BossRaidWin> bossRaidWins;
        public List<BossRaidChest> bossRaidChests;
        public int chapterAnnouncementsThrough, openChapterAnnouncement;
        public Campaign.LandingMap landingMap;
        public int mapChapter, mapDifficulty;
        public List<int> claimedCampaignTrophies;
        public List<ItemQuantity> signs;
        public bool audioConfigured;
        public int musicVolume, effectsVolume;
        // The two pages of the conversation after the starter rune use separate checkpoints.
        public int sideIntroductionLinesRead;
        public long forbiddenBookStartedAt;
        public int forbiddenBookIntroduction;
        public int forbiddenBookOpenWindow;
        public int forbiddenBookChapter;
        public bool forbiddenBookFirstRewardClaimed;
        public bool forbiddenBookGoldClaimed;
        public List<int> forbiddenBookClaimedMilestones;
        public List<BookChestReceipt> forbiddenBookChests;
        public string pendingHireRoyaltyRequestId;
        public List<CampaignMercenaryReward> campaignHireMail;
        public List<MailReceipt> cityMailReceipts;
        public List<EventCurrency> eventCurrencies;
        public ValorJournal valorJourney;
        public int spaceportExpedition, spaceportMaxLevel;
        public long spaceportLaunchedAt;
        public int spaceportMapOffset,spaceportSeed;
        public PortNetworkJournal portNetwork;
        public List<int> spaceportPracticeWins;
        public SpaceportPracticeReceipt lastSpaceportPractice;
        public bool skinsUnlocked;
public MarketStock dungeonMarket;         public long dungeonCoins;
        public DungeonLedger dungeon;
        public List<GuardianWin> guardianWins;
        public long bagSaleRevision;
        public long equipmentCraftRevision;
        public int lastCraftedEquipmentId;
        public int lastCraftedEquipmentCount;
        public List<HeroRuneStack> heroRunes;
        public long runeBagRevision;
        public List<ValorPassPurchase> valorPassPurchases;
        public long quantumExchangeRevision;
        public List<string> arenaChestReceipts;
        public ArenaChestPayment arenaChestPayment;
public LoginCalendarLedger loginCalendar;         public long arenaCoins;
        public List<string> arenaEconomyReceipts;
        public MarketStock cityMarket, arenaMarket;
        public long expeditionCoins;
        public GuildExpeditionStock guildExpeditionShop;
        public CampaignHireOrder campaignHireOrder;
        public CampaignHiredHero campaignMercenary;
        public List<string> collectedHireRoyalties;
        public GuildRecruitmentOrder guildRecruitmentOrder;
        public PetAssignmentJournal petAssignments;
        public PetLedger pets;
        public List<IslandVisitRecord> islandVisits;
        public List<CampaignStageGrade> stageGrades;
        public long autoBattleSequence;
        public long lastEnergyPurchaseUtcDay;
        public List<HeroRelicStack> heroRelics;
        public long heroRelicRevision, relicSocketCoins;
        public HydraPending hydraPending;
        public bool hydraAutoUltimates;
        public List<HydraPrize> hydraChests = new List<HydraPrize>();
        public const int CurrentVersion = 3;
        public int version = CurrentVersion;
        public long coins;
        public long gems;
        public long teamExperience;
        public int teamLevel = 1;
        public int energy;
        public long energyUpdatedAt;
        public int skillPoints;
        public long nextSkillPointAt;
        public List<HeroProgress> heroes = new List<HeroProgress>();
        public int[] team = Array.Empty<int>();
        public List<int> completedStages = new List<int>();
        public bool introductoryBattleWon;
        // Saves written before this flag received the tutorial gold in advance.
        // Default false deliberately leaves their wallet and any in-flight battle intact.
        public bool introductoryGoldDue;
        public List<int> threeStarStages = new List<int>();
        public List<ItemQuantity> items = new List<ItemQuantity>();
        public StageAttempt attempt;
        // New team levels are consecutive. Together these cursors persist the FIFO queue without
        // allocating a list or copying reward definitions to each player's save.
        public int teamRewardEarnedThrough = 1;
        public int teamRewardClaimedThrough = 1;
        public long relicCoins;
        // Pair chests have their own ID space in extra_reward_type, separate from inventory items.
        public List<ItemQuantity> teamRewardPairChests = new List<ItemQuantity>();
        public List<PortalIslandProgress> portalIslands;
        public long tournamentTickets, tournamentCoins;
        public int[] tournamentTeam;
        public bool hasTournamentTeam;
        public List<string> enteredTournamentCups = new List<string>();
        public List<string> rewardedTournamentCups = new List<string>();
        public List<int> claimedCampaignQuests = new List<int>();
        public DailyChestLedger dailyChests;
        public DailyQuestLedger dailyQuests;
        public int questSkillPurchases;
        public bool questSkillPurchasesInitialized;
        public IntroQuestLedger introQuests;
        public List<TrialIslandProgress> trialIslands;
        public List<WorkshopStock> workshopStock;
        public List<WorkshopReceipt> workshopReceipts;
        public int workshopLeague;
        public long workshopLastOpened, workshopCreatedAt, workshopLeagueCheckedAt;

        public static PlayerJourney Create(CampaignCatalog source, int startingEnergy, long now)
        {
            return new PlayerJourney
            {
                landingMap = LandingMap.World, mapChapter = 1, mapDifficulty = 1,
                energy = startingEnergy,
                energyUpdatedAt = now,
                workshopCreatedAt = now,
                skillPoints = SkillProgressionRules.Load().MaxSkillPoints,
                coins = checked(source.StartingGold - CampaignProgress.IntroductoryGold),
                introductoryGoldDue = true,
                gems = source.StartingGems,
                heroes = source.StartingHeroes.Select(h => new HeroProgress
                {
                    unitId = h.UnitId, level = h.Level, stars = h.Stars, rank = h.Rank,
                    // The guest tutorial shows empty gear slots. It awards the first rune
                    // to the bag and asks the player to equip it after the introductory fight.
                    equipment = Array.Empty<int>()
                }).ToList(),
                team = source.StartingHeroes.Select(h => h.UnitId).Take(5).ToArray()
            };
        }

        public HeroProgress Hero(int unitId) => heroes.Find(h => h.unitId == unitId);

        public void SetTeam(IReadOnlyList<int> selection)
        {
            if (selection.Count > 5 || selection.Distinct().Count() != selection.Count
                || selection.Any(id => Hero(id) == null))
                throw new InvalidOperationException("Недоступный состав отряда.");
            team = selection.ToArray();
        }

        public void AddItem(int itemId, int count) => AddItem(itemId, (long)count);

        public void AddItem(int itemId, long count)
        {
            if (count <= 0) return;
            // Historic saves may split a single item's balance over several stacks.
            if (GetItemCount(itemId) > long.MaxValue - count) throw new OverflowException("Переполнен запас предмета.");
            IntroQuestProgressComponent.RecordIntroItem(itemId,(int)Math.Min(count,int.MaxValue));
            var entry = items.Find(x => x.id == itemId && x.count >= 0);
            if (entry == null)
            {
                entry = new ItemQuantity { id = itemId };
                items.Add(entry);
            }
            entry.count = checked(entry.count + count);
        }

        public long GetItemCount(int itemId) =>
            items.Where(stack => stack.id == itemId && stack.count > 0).Sum(stack => stack.count);

        public bool TrySpendItem(int itemId, long count)
        {
            if (count < 0 || GetItemCount(itemId) < count) return false;
            if (count == 0) return true;
            // Preserve the known opening balance when a pre-introduction profile spends its first stones.
            if (introQuests?.initialized != true && BattleArena.Items.ItemCatalog.Load().TryGetItem(itemId, out var item) && item.Category == 4)
                IntroQuestProgressComponent.IntroLedger();
            long remaining = count;
            foreach (var stack in items)
            {
                if (stack.id != itemId || stack.count <= 0) continue;
                long take = Math.Min(remaining, stack.count);
                stack.count -= take;
                remaining -= take;
                if (remaining == 0) break;
            }
            items.RemoveAll(stack => stack.id == itemId && stack.count == 0);
            return true;
        }
internal ArenaTrainingProgressComponent ArenaTrainingProgressComponent => new ArenaTrainingProgressComponent(this);
internal BossRaidChestOpeningComponent BossRaidChestOpeningComponent => new BossRaidChestOpeningComponent(this);
internal BossRaidProgressComponent BossRaidProgressComponent => new BossRaidProgressComponent(this);
internal PlayerJourneyCampaignAudio PlayerJourneyCampaignAudio => new PlayerJourneyCampaignAudio(this);
internal PlayerJourneyCampaignMapStory PlayerJourneyCampaignMapStory => new PlayerJourneyCampaignMapStory(this);
internal PlayerJourneyCampaignChapterNotices PlayerJourneyCampaignChapterNotices => new PlayerJourneyCampaignChapterNotices(this);
internal PlayerJourneyNavigationMaps PlayerJourneyNavigationMaps => new PlayerJourneyNavigationMaps(this);
internal CampaignTrophyRoadProgressComponent CampaignTrophyRoadProgressComponent => new CampaignTrophyRoadProgressComponent(this);
internal PlayerJourneyCampaignHireMailbox PlayerJourneyCampaignHireMailbox => new PlayerJourneyCampaignHireMailbox(this);
internal CityEventProgressComponent CityEventProgressComponent => new CityEventProgressComponent(this);
internal SpaceportNetworkProgressComponent SpaceportNetworkProgressComponent => new SpaceportNetworkProgressComponent(this);
internal SpaceportPracticeComponent SpaceportPracticeComponent => new SpaceportPracticeComponent(this);
internal HeroAppearanceProgressComponent HeroAppearanceProgressComponent => new HeroAppearanceProgressComponent(this);
internal DungeonMarketProgressComponent DungeonMarketProgressComponent => new DungeonMarketProgressComponent(this);
internal DungeonProgressComponent DungeonProgressComponent => new DungeonProgressComponent(this);
internal GuardianIslandProgressComponent GuardianIslandProgressComponent => new GuardianIslandProgressComponent(this);
internal BagSalesComponent BagSalesComponent => new BagSalesComponent(this);
internal EquipmentCraftingProgressComponent EquipmentCraftingProgressComponent => new EquipmentCraftingProgressComponent(this);
internal HeroRunesComponent HeroRunesComponent => new HeroRunesComponent(this);
internal QuantumExchangeComponent QuantumExchangeComponent => new QuantumExchangeComponent(this);
internal ArenaChestProgressComponent ArenaChestProgressComponent => new ArenaChestProgressComponent(this);
internal LoginCalendarProgressComponent LoginCalendarProgressComponent => new LoginCalendarProgressComponent(this);
internal ArenaEconomyProgressComponent ArenaEconomyProgressComponent => new ArenaEconomyProgressComponent(this);
internal CityMarketProgressComponent CityMarketProgressComponent => new CityMarketProgressComponent(this);
internal PlayerJourneyGuildExpeditionStock PlayerJourneyGuildExpeditionStock => new PlayerJourneyGuildExpeditionStock(this);
internal CampaignMercenaryProgressComponent CampaignMercenaryProgressComponent => new CampaignMercenaryProgressComponent(this);
internal GuildRecruitmentWalletComponent GuildRecruitmentWalletComponent => new GuildRecruitmentWalletComponent(this);
internal AssignmentsState AssignmentsState => new AssignmentsState(this);
internal PlayerJourneyPetProgress PlayerJourneyPetProgress => new PlayerJourneyPetProgress(this);
internal IslandJourneyComponent IslandJourneyComponent => new IslandJourneyComponent(this);
internal CampaignStageStars CampaignStageStars => new CampaignStageStars(this);
internal StageAutoBattleComponent StageAutoBattleComponent => new StageAutoBattleComponent(this);
internal EnergyPurchaseComponent EnergyPurchaseComponent => new EnergyPurchaseComponent(this);
internal HeroRelicProgressComponent HeroRelicProgressComponent => new HeroRelicProgressComponent(this);
internal HydraProgressComponent HydraProgressComponent => new HydraProgressComponent(this);
internal TeamLevelRewardsComponent TeamLevelRewardsComponent => new TeamLevelRewardsComponent(this);
internal TimePortalProgressComponent TimePortalProgressComponent => new TimePortalProgressComponent(this);
internal TournamentProgressComponent TournamentProgressComponent => new TournamentProgressComponent(this);
internal CampaignQuestProgressComponent CampaignQuestProgressComponent => new CampaignQuestProgressComponent(this);
internal DailyChestProgressComponent DailyChestProgressComponent => new DailyChestProgressComponent(this);
internal DailyQuestProgressComponent DailyQuestProgressComponent => new DailyQuestProgressComponent(this);
internal HeroQuestProgress HeroQuestProgress => new HeroQuestProgress(this);
internal IntroQuestProgressComponent IntroQuestProgressComponent => new IntroQuestProgressComponent(this);
internal TrialPortalProgressComponent TrialPortalProgressComponent => new TrialPortalProgressComponent(this);
internal WorkshopProgressComponent WorkshopProgressComponent => new WorkshopProgressComponent(this);
    }

    // Each mutation reloads the last committed profile under a lock. Spending energy,
    // recording an attempt and redeeming its rewards can therefore be committed atomically.
    // Loads, migrates and saves the player profile (campaign-v1.json). The file itself is kept by the storage port
    // (GreenT Saves in the game): atomic replace, a .bak copy and a cross-process lock.
    public sealed class JourneyStore
    {
        public const string FileName = "campaign-v1.json";
        const string UnreadableMessage = "Не удалось прочитать сохранение кампании и его резервную копию.";

        readonly IDocumentStorage<PlayerJourney> storage;
        readonly Func<PlayerJourney> create;

        public JourneyStore(string directory, Func<PlayerJourney> create, IDocumentStorageFactory storageFactory,
            IDocumentFormat<PlayerJourney> format)
        {
            storage = storageFactory.Create(directory, FileName, format, UnreadableMessage);
            this.create = create;
        }

        public PlayerJourney Load() => Change(null);

        public PlayerJourney Change(Action<PlayerJourney> mutation) => storage.Transact(transaction =>
        {
            var profile = transaction.Read(IsUsable, out var recovered);
            bool fresh = profile == null;
            if (fresh) profile = create();
            bool migrated = profile.version < PlayerJourney.CurrentVersion;
            if (profile.version == 1)
            {
                profile.version = 2;
                profile.skillPoints = SkillProgressionRules.Load().MaxSkillPoints;
                foreach (var hero in profile.heroes) hero.trainedSkills = new List<LearnedSkill>();
            }
            if (profile.version == 2)
            {
                profile.claimedCampaignQuests ??= new List<int>();
                // The first Windows collection build charged the catalogue price for tutorial Raven.
                if (profile.Hero(4) != null && profile.claimedCampaignQuests.Contains(40001))
                    profile.coins = checked(profile.coins + 600);
                global::BattleArena.Progression.TeamLevelRewards.RestoreTeamLevelRewards(profile);
                profile.version = PlayerJourney.CurrentVersion;
            }
            mutation?.Invoke(profile);
            if (fresh || recovered || migrated || mutation != null) transaction.Commit(profile, keepBackup: !recovered);
            return profile;
        });

        static bool IsUsable(PlayerJourney profile)
        {
            if (profile.version == 0) return false;
            if (profile.version < 1 || profile.version > PlayerJourney.CurrentVersion) throw new NotSupportedException("Эта версия сохранения требует обновления игры.");
            return profile.teamLevel > 0 && profile.heroes != null && profile.heroes.Count > 0
                && profile.heroes.All(h => h != null && h.unitId > 0 && h.level > 0)
                && profile.team != null && profile.items != null && profile.completedStages != null;
        }
    }
}
