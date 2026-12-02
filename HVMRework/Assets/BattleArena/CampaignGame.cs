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
    public sealed partial class CampaignGame : MonoBehaviour
    {
        enum Screen { City, World, Campaign, Squad, Battle, Result, CampaignRaidReceipt, Equipment, Skills, Guilds, Collection, CollectionHero, HeroSheet, StoneSources, Quests, TeamReward, EquipAll, Potions, RankResult, Arena, ArenaSquad, ArenaTraining, ArenaOnline, ArenaResult, Crafting, Bag, ItemSale, RelicWindow, SkillDetails, TournamentReplay, EnergyPurchase, TournamentHistory, Activities, TimePortal, PortalSquad, PortalResult, BossRaid, BossRaidSquad, BossRaidResult, HydraHub, HydraSquad, HydraResult, HydraRanking, TrophyRoad, IntroQuests, ItemSources, AudioSettings, GuardianIsland, GuardianSquad, GuardianResult, CityMarket, TrialPortal, TrialSquad, TrialResult, ArenaMarket, ArenaLadder, ArenaChests, Pets, BossRaidChest, DailyChestLoot, Enchanting, Workshop, WorkshopLoot, LoginCalendar, BagPotion, Dungeon, DungeonGate, DungeonSquad, DungeonResult, DungeonChests, DungeonMarket, DungeonLeaders, TitanCollection, TitanCard, MapStory, SecretMission, SecretBook, CityMail, CityValor, Spaceport, ChapterNotice, SpaceportSquad, SpaceportResult, BagFragments, QuantumHeroes, QuantumExchange, HeroOverviewWindow }
        Screen current;
        CampaignView view;
        FighterCatalog fighters;
        CampaignCatalog campaign;
        CampaignProgress progress;
        GuildScreenFlow guilds;
        CampaignStage stage;
        BattleSession battle;
        readonly List<BattleEvent> waveGains = new List<BattleEvent>();
        string attemptToken;
        string message;
        float nextPaint;
        float nextEnergyCheck;
        readonly Dictionary<int, Texture2D> portraits = new Dictionary<int, Texture2D>();
        bool settling;
        int inspectingHero = 1;
        readonly Dictionary<string, Texture2D> itemIcons = new Dictionary<string, Texture2D>();
        readonly Dictionary<string, Texture2D> skillIcons = new Dictionary<string, Texture2D>(StringComparer.Ordinal);
        AudioSource sound;
        AudioClip rewardSound;
        IDocumentStorageFactory storageFactory;
        IProfileLocation profileLocation;

        // Called by the scene's Zenject SceneContext before Start; the bindings come from the ProjectContext.
        [Inject]
        void Construct(IDocumentStorageFactory storageFactory, IProfileLocation profileLocation)
        {
            this.storageFactory = storageFactory;
            this.profileLocation = profileLocation;
        }

        void Start()
        {
            view = gameObject.AddComponent<CampaignView>();
            sound = gameObject.AddComponent<AudioSource>();
            sound.playOnAwake = false;
            rewardSound = GameAssets.Load<AudioClip>("BattleArena/Audio/level_up");
            BindAudio();
            BindEpisodeBattle();
            BindNavigation();
            view.StageSelected += ShowSquad;
            view.CampaignAutoBattle.StageAutoBattleRequested += RunAutoBattle;
            view.CampaignActivities.ActivitiesRequested += ShowActivities;
            view.TimePortalView.TimePortalRequested += ShowTimePortal;
            view.TimePortalView.PortalIslandSelected += ShowPortalSquad;
            BindBossRaid();
            BindGuardians();
            BindTrialPortal();
            BindDungeon();
            view.FighterToggled += Toggle;
            view.FightRequested += StartBattle;
            view.UltimateRequested += UseUltimate;
            view.BackRequested += Back;
            view.ContinueRequested += Continue;
            view.RetryRequested += Retry;
            view.EquipmentView.InventoryRequested += () => ShowEquipment(inspectingHero);
            view.EquipmentView.InspectEnchantRequested += slot => OpenEnchanting(Screen.Equipment,slot);
            BindBag();
            view.EquipmentView.EquipmentHeroSelected += ShowEquipment;
            view.EquipmentView.EquipSlotRequested += Equip;
            BindCrafting();
            view.EquipmentSourcesView.EquipmentSourceRequested += OpenItemSources;
            view.EquipmentView.RankPromotionRequested += PromoteRank;
            view.EquipmentView.RankResultClosed += Back;
            view.EquipmentView.EquipAllRequested += ShowEquipAll;
            view.EquipmentView.EquipAllConfirmed += ConfirmEquipAll;
            view.HeroExperienceView.HeroExperienceRequested += OpenHeroExperience;
            view.HeroExperienceView.PotionRequested += UsePotion;
            view.CollectionView.CollectionRequested += OpenCollection;
            view.CollectionView.CollectionSelected += SelectRosterHero;
            view.CollectionView.CollectionPurchase += PurchaseHero;
            view.HeroDetailsView.HeroSheetRequested += () => ShowHeroSheet(HeroSheetMode.Details);
            view.HeroDetailsView.HeroSheetClosed += ReturnToCollection;
            view.HeroDetailsView.StoneSourcesRequested += ShowStoneSources;
            view.EnergyPurchaseView.EnergyWindowRequested += () => ShowEnergyPurchase("");
            view.EnergyPurchaseView.EnergyPurchaseRequested += BuyCampaignEnergy;
            view.IndividualSkillView.InspectSkillRequested += InspectHeroSkill;
            view.HeroDetailsView.StoneQuestClaim += ClaimStoneQuest;
            view.HeroDetailsView.StoneStageRequested += VisitStoneStage;
            view.CollectionView.QuestsRequested += () =>
            {
                if (current==Screen.Arena) RememberWindowOrigin(Screen.Quests, OpenArena);
                ShowQuests();
            };
            view.QuestView.ClaimQuestRequested += ClaimQuest;
            view.QuestView.ClaimDailyQuestRequested += ClaimDailyReward;
            view.QuestView.DailyChestSelected += OpenDailyChest;
            view.QuestView.DailyObjectiveRequested += VisitDailyObjective;
            view.QuestView.QuestTabSelected += SelectQuestTab;
            BindCampaignTrophyRoad();
            BindIntroQuests();
            view.QuestView.TeamRewardAccepted += AcceptTeamReward;
            view.HeroSkillsView.SkillsRequested += () => ShowSkills(inspectingHero);
            view.HeroSkillsView.SkillHeroSelected += ShowSkills;
            view.HeroSkillsView.TrainSkillRequested += TrainSkill;
            view.GuildView.GuildsRequested += ShowGuilds;
            BindHydra();
            BindArena();
            fighters = FighterCatalog.Load();
            campaign = CampaignCatalog.Load();
            try
            {
                progress = new CampaignProgress(campaign, profileLocation.Directory, storageFactory, new JourneyFormat());
                progress.RecordLoginVisit();
                if (progress.Profile.Hero(inspectingHero) == null && progress.Profile.heroes.Count > 0)
                    inspectingHero = progress.Profile.heroes[0].unitId;
                RestoreAudio();
                if (CampaignProgress.Pending(progress.Profile) && progress.Profile.attempt.IsBossRaid)
                    ResumeBossRaid();
                else if (CampaignProgress.Pending(progress.Profile) && progress.Profile.attempt.Kind == StageAttemptKind.Dungeon)
                    ResumeDungeon();
                else if (CampaignProgress.Pending(progress.Profile) && progress.Profile.attempt.Kind == StageAttemptKind.GuardianIsland)
                    ResumeGuardian();
                else if (CampaignProgress.Pending(progress.Profile) && progress.Profile.attempt.Kind == StageAttemptKind.TrialPortal)
                    ResumeTrial();
                else if (CampaignProgress.Pending(progress.Profile) && progress.Profile.attempt.Kind == StageAttemptKind.TimePortal)
                    ResumeTimePortal();
                else if (CampaignProgress.Pending(progress.Profile) && progress.Profile.attempt.Kind == StageAttemptKind.SpaceportPractice)
                    StartPortDuel(progress.Profile.attempt.portSector);
                else if (CampaignProgress.Pending(progress.Profile) && progress.Profile.attempt.Kind == StageAttemptKind.SpaceportNetwork)
                    ResumeNetworkPort();
                else if (CampaignProgress.Pending(progress.Profile) && progress.Profile.attempt.stageId < 0)
                    StartTraining();
                else if (CampaignProgress.Pending(progress.Profile)
                    && campaign.TryGetStage(progress.Profile.attempt.stageId, out stage))
                    StartBattle();
                else if (progress.Profile.PendingHydra != null) OpenHydra();
                else if (NeedsTutorialEquipment()) FirstEpisodeEquipmentMap();
                else if (progress.HasBookIntroduction) ShowCampaign();
                else if (progress.HasOpenBookWindow) ReturnToMap();
                else if (OpenEarnedReward()) return;
                else ReturnToMap();
            }
            catch (Exception failure) { ShowError(failure); }
        }

        void ShowError(Exception error)
        {
            if (error is IOException || error is InvalidOperationException)
                Debug.LogWarning(error.Message);
            else Debug.LogException(error);
            current = Screen.Result;
            view.CampaignMenuView.ShowResult(new ResultPage { StageName = stage?.DisplayName ?? "Кампания",
                Summary = error.Message, Reward = "", CanContinue = false });
        }

        string ProfileText() => $"Отряд · ур. {progress.Profile.teamLevel}    Золото {progress.Profile.coins}    Энергия {progress.Profile.energy}";

        void ShowCampaign()
        {
            sourceBattleStage = 0;
            stageFromStoneSources=0;
            guilds?.Close();
            current = Screen.Campaign;
            progress.RememberMap(LandingMap.Chapter,SavedChapter,SavedDifficulty);
            DrawChapterMap();
            NoticeOnCampaignMap();
            ShowBookOnMap();
        }

        void DrawChapterMap()
        {
            view.CampaignMenuView.FocusCampaignStage(SavedChapter,SavedDifficulty);
            if (OpeningChapterProfile()) OpeningArchipelago(true);
            else
            {
                var p=progress.Profile;
                campaign.TryGetTeamLevel(p.teamLevel,out var level);
                view.CampaignMenuView.ShowCampaign(new CampaignPage
                {
                    Stages=CampaignStages(), Energy=p.energy+"/"+level.MaxEnergy, Gold=p.coins,
                    Muted=episodeMuted, ToggleSound=ToggleCampaignSound, Drops=CampaignPreviewDrops,
                    OpenSecretMission=p.forbiddenBookIntroduction>=5 ? () => OpenSecretMission(true) : null,
                    SecretMissionTimeLeft=()=>progress.SecretMissionSecondsLeft
                });
            }
        }

        void OnDestroy() { dungeonLeaderboardGeneration++; hydraGeneration++; arenaGeneration++; guilds?.Dispose(); onlineClient?.Dispose(); }

        Texture2D Portrait(int id)
        {
            if (!portraits.TryGetValue(id, out var portrait))
            {
                portrait = fighters.TryGetFighter(id, out var unit) ? unit.LoadPortrait() : null;
                portraits[id] = portrait;
            }
            return portrait;
        }

        Texture2D ItemIcon(ItemDefinition item)
        {
            if (item == null || string.IsNullOrEmpty(item.Icon)) return null;
            if (item.Category == 4 && BattleArena.Collection.HeroCollectionRules.Load().TryGetBySoulStone(item.Id, out var owner))
                return Portrait(owner.UnitId);
            string path = (item.Category is 14 or 16 ? "BattleArena/Portraits/" : "BattleArena/ItemIcons/") + item.Icon;
            if (!itemIcons.TryGetValue(path, out var icon))
            {
                icon = GameAssets.Load<Texture2D>(path);
                itemIcons.Add(path, icon);
            }
            return icon;
        }

        FighterCard[] RosterCards(int heroId)
        {
            return progress.Profile.heroes.Select(h =>
            {
                fighters.TryGetFighter(h.unitId, out var fighter);
                return new FighterCard { Id = h.unitId, Name = fighter.DisplayName, Portrait = OwnedHeroPortrait(h.unitId),StarterCostume=UsesStarterAppearance(h.unitId),
                    Detail = $"Ур. {h.level}  ·  Ранг {h.rank}", Selected = h.unitId == heroId };
            }).ToArray();
        }

        void ShowSkills(int heroId)
        {
            var p = progress.Profile;
            var hero = p.Hero(heroId);
            if (hero == null || !fighters.TryGetFighter(heroId, out var fighter)) return;
            inspectingHero = heroId;
            current = Screen.Skills;
            var cards = new List<HeroSkillCard>();
            for (int index = 0; index < fighter.AssignedSkills.Count; index++)
            {
                var assigned = fighter.AssignedSkills[index];
                if (assigned.SkillId == fighter.BasicSkillId || !fighters.TryGetSkill(assigned.SkillId, out var skill))
                    continue;
                if (!progress.SkillRules.TryGetUpgrade(heroId, index, hero.level, hero.rank,
                        hero.SkillLevelOverride(skill.Id), out var quote)) continue;
                bool affordable = p.coins >= quote.GoldCost && p.skillPoints >= quote.SkillPointCost;
                string reason = !quote.IsUnlocked ? $"Откроется на ранге {quote.UnlockedAtRank}"
                    : !quote.CanIncrease ? $"Предел уровня: {quote.MaximumLevel}"
                    : !affordable ? $"Требуется: {quote.GoldCost} золота, очки ×{quote.SkillPointCost}"
                    : $"Улучшить · {quote.GoldCost}";
                cards.Add(new HeroSkillCard { Slot = index, SkillId = skill.Id, Name = skill.DisplayName,
                    Description = Collection.HeroSkillDetails.ReadDescription(skill),
                    Icon = AssignedSkillIcon(assigned), Level = quote.IsUnlocked ? quote.CurrentLevel : 0, Requirement = reason,
                    Available = quote.CanIncrease && affordable });
            }
            view.HeroSkillsView.ShowHeroSkills(ProfileText(), RosterCards(heroId), cards.ToArray(), p.skillPoints,
                progress.SkillRules.MaxSkillPoints);
        }

        void TrainSkill(int index)
        {
            if (current != Screen.Skills) return;
            try { progress.Train(inspectingHero, index); ShowSkills(inspectingHero); }
            catch (Exception e) { ShowError(e); }
        }

        void ShowEquipment(int heroId) => ShowEquipment(heroId,null);

        void ShowEquipment(int heroId,string notice)
        {
            var player = progress.Profile;
            var hero = player.Hero(heroId);
            if (hero == null) return;
            inspectingHero = heroId;
            current = Screen.Equipment;
            var heroes = RosterCards(heroId);
            var gear = ReadEquipment(hero);
            var promotion = progress.GetRankPromotion(heroId);
            string promotionText=promotion.CanPromote ? $"Слияние даст ранг {promotion.NextRank} и израсходует надетый комплект." : promotion.Reason;
            if(promotion.CanPromote && hero.wornEnchantments?.Count>0)
                promotionText=$"Ранг {promotion.NextRank} · Снаряжение сгорит. Возврат пыльцой: {hero.PromotionDustPoints()} очк.";
            view.EquipmentView.ShowEquipment(heroes, gear,
                hero.rank, notice ?? promotionText, promotion.CanPromote);
        }

        void PromoteRank(int expectedRank)
        {
            if(current is not (Screen.Equipment or Screen.CollectionHero)) return;
            int id=current==Screen.CollectionHero ? collectionHero : inspectingHero;
            try
            {
                int beforePower=(int)Math.Floor(CampaignProgress.PortHeroPower(progress.Profile,progress.Profile.Hero(id)));
                progress.Promote(id,expectedRank);
                RememberWindowOrigin(Screen.RankResult,current==Screen.CollectionHero ? ()=>ShowCollectionHero(id) : ()=>ShowEquipment(id));
                inspectingHero=id;
                ShowRankResult(expectedRank,beforePower);
            }
            catch (Exception failure) { ShowError(failure); }
        }

        void Equip(int slot)
        {
            if (current != Screen.Equipment) return;
            try { progress.Equip(inspectingHero, slot); ShowEquipment(inspectingHero); }
            catch (Exception failure) { ShowError(failure); }
        }

        void ShowSquad(int id)
        {
            if (!campaign.TryGetStage(id, out var chosen) || !progress.IsUnlocked(chosen)) return;
            stage = chosen;
            progress.RememberMap(LandingMap.Chapter,stage.ChapterId,stage.Level);
            view.CampaignMenuView.FocusCampaignStage(stage.ChapterId,stage.Level);
            current = Screen.Squad;
            ShowEpisodeCard();
        }

        FighterCard[] SquadCards(PlayerJourney p) => p.heroes.Select(h =>
        {
            if (!fighters.TryGetFighter(h.unitId, out var unit))
                throw new InvalidDataException($"Не найден герой {h.unitId}.");
            return new FighterCard { Id = h.unitId, Name = unit.DisplayName, Portrait = OwnedHeroPortrait(h.unitId),StarterCostume=UsesStarterAppearance(h.unitId),
                Detail = $"Ур. {h.level}  ·  Ранг {h.rank}", Selected = p.team.Contains(h.unitId) };
        }).ToArray();

        void Toggle(int id)
        {
            if (current == Screen.DungeonSquad) { ToggleDungeonHero(id); return; }
            if (current == Screen.HydraSquad) { ToggleHydraHero(id); return; }
            if (current != Screen.Squad && current != Screen.ArenaSquad && current != Screen.PortalSquad && current != Screen.BossRaidSquad && current != Screen.GuardianSquad && current != Screen.TrialSquad && current != Screen.SpaceportSquad) return;
            bool tournamentTeam = current == Screen.ArenaSquad && tournamentOpen;
            var team = (tournamentTeam ? progress.GetTournamentTeam() : progress.Profile.team).ToList();
            if (!team.Remove(id))
            {
                if (team.Count >= 5) return;
                team.Add(id);
            }
            try
            {
                if (tournamentTeam) progress.SelectTournamentTeam(team.ToArray());
                else progress.Select(team);
                if (current == Screen.ArenaSquad) ShowArenaSquad();
                else if (current == Screen.SpaceportSquad) DrawPortSquad();
                else if (current == Screen.BossRaidSquad) ShowBossRaidSquad(stage.Id);
                else if (current == Screen.TrialSquad) ShowTrialSquad(stage.Id);
                else if (current == Screen.GuardianSquad) ShowGuardianSquad(stage.Id);
                else if (current == Screen.PortalSquad) ShowPortalSquad(stage.Id);
                else ShowSquad(stage.Id);
            }
            catch (Exception e) { ShowError(e); }
        }

        void StartBattle()
        {
            if (current == Screen.HydraSquad) { BeginHydraFight(); return; }
            if (current == Screen.ArenaSquad) { OpenArena(); return; }
            if (current == Screen.Battle || stage == null) return;
            try
            {
                var ticket = current switch {
                    Screen.DungeonSquad => progress.EnterDungeon(progress.Profile.DungeonFloorNumber),
                    Screen.PortalSquad => progress.EnterTimePortal(stage.Id),
                    Screen.BossRaidSquad => progress.EnterBossRaid(stage.Id),
                    Screen.TrialSquad => progress.EnterTrial(stage.Id),
                    Screen.GuardianSquad => progress.EnterGuardian(stage.Id),
                    _ => progress.Enter(stage, SourceForAttempt(stage.Id))
                };
                if (ticket.Kind == StageAttemptKind.Campaign) RestoreSourceRoute(ticket);
                if ((ticket.Kind == StageAttemptKind.TrialPortal || ticket.Kind == StageAttemptKind.TimePortal) && ticket.islandRulesVersion==0)
                    stage=Portals.IslandBattleCatalog.GetLegacyStage(ticket.stageId);
                stageFromStoneSources=0;
                attemptToken = ticket.token;
                battle = LoadBattleParty(ticket);
                if (ticket.Kind == StageAttemptKind.Dungeon)
                    RestoreDungeonFighters();
                battle.EventRaised += OnBattleEvent;
                settling = false;
                message = "";
                current = Screen.Battle;
                ResetEpisodePresentation();
                DrawBattle();
            }
            catch (Exception e) { ShowError(e); }
        }

        void RestoreDungeonFighters()
        {
            var profile = progress.Profile;
            var enemyHealth = profile.dungeon?.enemyHealth;
            if (enemyHealth != null && enemyHealth.Length > 0)
            {
                if (enemyHealth.Length != battle.Enemies.Count)
                    throw new InvalidDataException("Состав защитников этажа отличается от сохранённого.");
                for (int i = 0; i < enemyHealth.Length; i++)
                {
                    var enemy = battle.Enemies[i];
                    enemy.Health = Mathf.Clamp(enemyHealth[i], 0, enemy.MaxHealth);
                }
            }
            foreach (var hero in battle.Heroes)
            {
                hero.Health = hero.MaxHealth * Mathf.Clamp01(profile.DungeonHeroHealthFraction(hero.UnitId));
                hero.Energy = Mathf.Clamp(profile.DungeonHeroEnergy(hero.UnitId), 0, hero.MaxEnergy);
            }
        }

        void Update()
        {
            if (progress!=null) UpdateCityEventWindows();
            if (progress!=null) UpdateLoginCalendarDay();
            if (progress!=null) UpdateSecretMissionClock();
            if (current == Screen.Workshop) UpdateWorkshopClock();
            if (current == Screen.Pets) UpdatePetTimers();
            if (current == Screen.TrialPortal && displayedTrialDay != CampaignProgress.TrialDay) ShowTrialPortal();
            if (current == Screen.TimePortal && displayedPortalDay != CampaignProgress.PortalDay) ShowTimePortal();
            if (current == Screen.Quests && dailyQuestTab && Progression.CampaignProgress.CurrentQuestDay != dailyJournalDay)
                ShowDailyQuests("");
            if (current == Screen.EnergyPurchase) UpdateEnergyPurchaseClock();
            if (progress != null && current != Screen.Battle && Time.unscaledTime >= nextEnergyCheck)
            {
                nextEnergyCheck = Time.unscaledTime + 5f;
                if (progress.RefreshEnergy())
                {
                    if (current == Screen.City) ShowCity();
                    else if (current == Screen.World) ShowWorldMap();
                    else if (current == Screen.Campaign) ShowCampaign();
                    else if (current == Screen.Squad && episodeTeamVisible) DrawEpisodeSquad();
                    else if (current == Screen.Squad) ShowSquad(stage.Id);
                    else if (current == Screen.BossRaid) ShowBossRaid();
                    else if (current == Screen.BossRaidSquad) ShowBossRaidSquad(stage.Id);
                    else if (current == Screen.TrialSquad) ShowTrialSquad(stage.Id);
                    else if (current == Screen.GuardianSquad) ShowGuardianSquad(stage.Id);
                    else if (current == Screen.Equipment) ShowEquipment(inspectingHero);
                    else if (current == Screen.Skills) ShowSkills(inspectingHero);
                }
            }
            if (IsArenaScreen()) { UpdateArena(); return; }
            if (current != Screen.Battle || battle == null) return;
            if(IsCampaignBattle && view.EpisodeBattlePart.EpisodeFrozen)
            {
                view.EpisodeModalPart.UpdateQuestStoryClock();
                return;
            }
            if (IsCampaignBattle && UpdateEpisodePresentation()) return;
            if (HasPendingQuestDialogue) TickUntilQuestDialogue(Time.deltaTime*episodeSpeed);
            else if (IsCampaignBattle) TickEpisodeBattle(Time.deltaTime*episodeSpeed);
            else battle.Tick(Time.deltaTime);
            if (IsCampaignBattle && (view.EpisodeBattlePart.EpisodeFrozen || travelSeconds > 0 || WaitForEpisodeResult())) return;
            if (battle.Status != BattleStatus.Running) { Conclude(); return; }
            if (Time.unscaledTime >= nextPaint) DrawBattle();
            else if (IsCampaignBattle) PositionBattleActors();
        }

        void UseUltimate(int id)
        {
            if (current == Screen.ArenaOnline || current == Screen.ArenaTraining) { ArenaUltimate(id); return; }
            if (current != Screen.Battle || battle == null) return;
            if (HasPendingQuestDialogue && battle.WaveNumber==3) return;
            if (IsCampaignBattle && (view.EpisodeBattlePart.EpisodeFrozen || travelSeconds > 0 || episodeVictorySeconds > 0)) return;
            battle.TryUseUltimate(id);
            if (battle.Status == BattleStatus.Running) DrawBattle();
            else if (!IsCampaignBattle || !WaitForEpisodeResult()) Conclude();
        }

        void OnBattleEvent(BattleEvent e)
        {
            audioPlayer.Observe(battle,e);
            if (IsCampaignBattle) ObserveEpisode(e);
            ShowTrialImpact(e);
            if (e.IsRecovery || e.IsLifeSteal)
            {
                if (e.IsWaveRecovery) waveGains.Add(e);
                else view.CampaignBattleView.ShowResourceGain(IsAlly(e.Target),SideIndex(e.Target),e.Amount,e.Kind==BattleEventKind.Energy,e.IsLifeSteal);
                return;
            }
            if (e.Kind==BattleEventKind.Miss)
            {
                view.CampaignBattleView.ShowPhysicalMiss(IsAlly(e.Target),SideIndex(e.Target));
                return;
            }
            if (e.IsPeriodic && e.Kind == BattleEventKind.Damage && e.Target != null)
            {
                view.CampaignBattleView.ShowPeriodicDamage(IsAlly(e.Target), SideIndex(e.Target), e.Amount);
                return;
            }
            if (battle.IsCampaignPet(e.Actor))
            {
                string name=Pets.PetCatalog.Load().Get(e.Actor.UnitId).Name;
                if (e.Kind==BattleEventKind.PetMineArmed) { message=name+" · мина на цели «"+e.Target.Name+"»"; nextPaint=0; }
                else if (e.Kind==BattleEventKind.PetMineExploded)
                {
                    message=name+" · взрыв мины";
                    view.CampaignBattleView.ShowPetMineBlast(IsAlly(e.Target),SideIndex(e.Target));
                    nextPaint=0;
                }
                else if (e.Kind==BattleEventKind.PetVolleyLaunched)
                {
                    message=name+" · залп";
                    view.PetEffectsPart.ShowPetProjectile(e.Projectile,IsAlly(e.Actor),IsAlly(e.Target),SideIndex(e.Target));
                    nextPaint=0;
                }
                else if (e.Kind==BattleEventKind.PetVolleyImpact)
                {
                    view.PetEffectsPart.ShowPetVolleyImpact(IsAlly(e.Target),SideIndex(e.Target));
                    nextPaint=0;
                }
                else if (e.Kind==BattleEventKind.PetPulse)
                {
                    message=name+" · кольцо замедления";
                    view.PetEffectsPart.ShowOctopusPulse(IsAlly(e.Target),SideIndex(e.Target));
                    nextPaint=0;
                }
                else if (e.Kind==BattleEventKind.Damage) view.ProjectilesPart.ShowProjectileDamage(IsAlly(e.Target),SideIndex(e.Target),e.Amount,e.IsCritical);
                return;
            }
            if (e.Kind == BattleEventKind.ProjectileLaunched)
            {
                view.ProjectilesPart.ShowProjectile(e.Projectile, IsAlly(e.Actor), SideIndex(e.Actor), IsAlly(e.Target), SideIndex(e.Target));
                return;
            }
            if (e.Kind == BattleEventKind.Ultimate && fighters.TryGetSkill(e.SkillId, out var skill))
                message = e.Actor.Name + " · " + skill.DisplayName;
            else if (e.Kind == BattleEventKind.WaveStarted && !battle.IsArena)
            {
                message = fightingHydra == null ? "Волна " + battle.WaveNumber :
                    battle.WaveNumber > 1 ? "Гильдия заработала душу" : "";
                if (current == Screen.Battle && travelSeconds <= 0) DrawBattle();
                foreach (var gain in waveGains)
                    view.CampaignBattleView.ShowResourceGain(IsAlly(gain.Target),SideIndex(gain.Target),gain.Amount,gain.Kind==BattleEventKind.Energy,false);
                waveGains.Clear();
            }
            if (e.Actor == null) return;
            if (e.Kind == BattleEventKind.SingleLinkContact)
            {
                view.MerlinBeamPart.ShowSingleLinkBeam(e.SkillId, IsAlly(e.Actor), SideIndex(e.Actor), IsAlly(e.Target), SideIndex(e.Target));
                return;
            }
            if (e.Kind == BattleEventKind.BatContact)
            {
                view.RavenPart.ShowNosferatuBats(IsAlly(e.Target), SideIndex(e.Target));
                return;
            }
            if (e.Kind == BattleEventKind.Attack || e.Kind == BattleEventKind.Ultimate)
                view.CampaignBattleView.ShowAttackStarted(IsAlly(e.Actor), SideIndex(e.Actor), e.SkillId, e.Actor.CastTime, e.Actor.AudioAction);
            if (IsCampaignBattle && e.Kind == BattleEventKind.Ultimate)
                view.ActorMotionPart.PlayEpisodeUltimate(IsAlly(e.Actor), SideIndex(e.Actor), e.SkillId);
            if (e.Kind == BattleEventKind.Stun && e.Target != null)
                view.CampaignBattleView.ShowCastInterrupted(IsAlly(e.Target), SideIndex(e.Target));
            if (e.Kind == BattleEventKind.Energy && e.Target != null)
            {
                view.CampaignBattleView.ShowEnergyChange(IsAlly(e.Target),SideIndex(e.Target),e.Amount);
                return;
            }
            bool heal = e.Kind == BattleEventKind.Heal;
            bool ultimate = e.Kind == BattleEventKind.Ultimate;
            if (!heal && !ultimate && e.Kind != BattleEventKind.Damage) return;
            var target = e.Target ?? e.Actor;
            int actorIndex = SideIndex(e.Actor);
            int targetIndex = SideIndex(target);
            if (e.Kind == BattleEventKind.Damage && (e.SkillId == 42 || e.SkillId == 43))
                view.RavenPart.ShowRavenImpact(e.SkillId, IsAlly(target), targetIndex);
            if (e.BeamOrigin != null)
                view.MerlinBeamPart.ShowMerlinBeam(IsAlly(e.BeamOrigin), SideIndex(e.BeamOrigin), IsAlly(target), targetIndex, e.Amount, e.IsCritical);
            else if (!ultimate && battle.UsesSingleLinkSpells && BattleSession.IsSingleLinkSpell(e.SkillId) && view.MerlinBeamPart.HasSingleLinkBeam(e.SkillId))
                view.MerlinBeamPart.ShowSingleLinkAmount(IsAlly(target), targetIndex, e.Amount, heal, e.IsCritical);
            else if (e.Kind == BattleEventKind.Damage && (e.Projectile != null || e.SkillId == 5472 || e.SkillId == 102 ||
                e.SkillId == 7002 && battle.UsesNosferatuBats))
                view.ProjectilesPart.ShowProjectileDamage(IsAlly(target), targetIndex, e.Amount, e.IsCritical);
            else if (actorIndex >= 0 && targetIndex >= 0)
                view.CampaignBattleView.ShowCombatAction(IsAlly(e.Actor), actorIndex, IsAlly(target), targetIndex,
                    e.Amount, heal, ultimate, e.IsCritical);
        }

        int SideIndex(BattleFighter unit)
        {
            var side = unit.IsEnemy ? battle.Enemies : battle.Heroes;
            for (int i = 0; i < side.Count; i++) if (side[i] == unit) return i;
            return -1;
        }

        CombatCard Card(BattleFighter f)
        {
            string ultimate = "";
            if (IsAlly(f) && fighters.TryGetSkill(f.UltimateSkillId, out var ability)) ultimate = ability.DisplayName;
            var manual=IsCampaignBattle && !f.IsEnemy
                ? f.Definition.AssignedSkills.FirstOrDefault(a=>a.SkillId==f.UltimateSkillId) : null;
            bool hired=!f.IsEnemy && !f.IsSummon && progress.Profile.attempt?.HasHiredHero==true &&
                progress.Profile.attempt.campaignHire.hero.unitId==f.UnitId;
            bool own=!f.IsEnemy && !f.IsSummon && !hired;
            return new CombatCard { Id = f.UnitId, Name = f.Name, Portrait=own?OwnedHeroPortrait(f.UnitId):Portrait(f.UnitId),
                StarterCostume=own && UsesStarterAppearance(f.UnitId),Hired=hired,
                Level=f.Level, Stars=f.Stars, FormationOrder=IsFirstEpisodeBattle ? f.UnitId switch
                {2=>0,45=>1,1=>2,_=>3+(int)f.Definition.UnitFields.Number("position")}
                    : (int)f.Definition.UnitFields.Number("position"),
                SkillIcon=manual!=null ? AssignedSkillIcon(manual) : null,
                Stunned = f.IsAlive && f.StunRemaining > 0,
                MovementStatus = !f.IsAlive ? null : f.PetRootUntil>battle.CurrentTick ? "Обездвижен" :
                    f.OctopusMovementFactor<1 ? "Замедлен" : null,
                VisualScale = f.VisualScale, FigureForm = f.FigureForm, SummonInstance = f.IsSummon ? f.Slot : 0,
                SummonerIndex = f.IsSummon ? SideIndex(f.Summoner) : -1,
                Health = (float)f.Health, MaxHealth = (float)f.MaxHealth, Energy = (float)f.Energy,
                MaxEnergy = (float)f.MaxEnergy, CanUltimate = current != Screen.TournamentReplay && f.CanUseUltimate, UltimateName = ultimate };
        }

        CombatPetCard BattlePetCard(bool rightSide)
        {
            var actor=battle.PetActor(rightSide);
            if (actor==null) return null;
            var target=battle.PetTarget(rightSide);
            var definition=Pets.PetCatalog.Load().Get(actor.UnitId);
            string status;
            if (CampaignPetLoadout.SupportsTaggedAura(actor.UnitId))
            {
                int skillId=battle.PetAuraSkillId(rightSide);
                status=skillId>0 && fighters.TryGetSkill(skillId,out var aura)
                    ? Collection.HeroSkillDetails.PetAuraStatus(aura,battle.PetAuraStrength(rightSide))
                    : "Аура с ранга "+definition.SkillUnlockRanks[3];
            }
            else
            {
                string countdown=actor.UnitId==5104 ? "До залпа " : actor.UnitId==5105 ? "До кольца " :
                    target==null ? "До выстрела " : "До взрыва ";
                status=countdown+battle.PetRemainingSeconds(rightSide)+" с";
            }
            return new CombatPetCard {Id=actor.UnitId,Tick=battle.CurrentTick,LastCastTick=battle.PetLastCastTick(rightSide),
                Name=definition.Name,Portrait=Portrait(actor.UnitId),Clock=status,
                TargetIndex=target==null ? -1 : SideIndex(target),TargetAllied=target!=null && IsAlly(target)};
        }

        void DrawBattle()
        {
            nextPaint = Time.unscaledTime + 0.10f;
            view.CampaignBattleView.ShowBattle(new BattlePage { StageName = stage.DisplayName, Wave = battle.WaveNumber,
                CampaignHud = IsCampaignBattle, FirstEpisode = IsFirstEpisodeBattle,
                Introductory = IsFirstEpisodeBattle && !progress.Profile.introductoryBattleWon,
                EarnedGold = episodeGold, EarnedLoot = episodeLoot,
                AllyPet=BattlePetCard(false),
                WaveCount = battle.WaveCount, TimeRemaining = (float)(battle.RemainingSeconds ?? -1),
                WaveCaption = fightingHydra == null ? battle.TrialWaveCaption : "Гидра · уровень " + battle.WaveNumber,
                Score = fightingHydra == null ? null : "Души: " + (battle.WaveNumber - 1),
                BossHealth = fightingHydra == null ? null : $"{Math.Ceiling(battle.Enemies[0].Health):N0} / {battle.Enemies[0].MaxHealth:N0} HP",
                BackgroundKey = stage.Waves[battle.WaveNumber - 1].Background, Message = message,
                Allies = battle.Heroes.Select(Card).ToArray(), Enemies = battle.Enemies.Select(Card).ToArray() });
            if (IsCampaignBattle) view.EpisodeBattlePart.EpisodeSettings(episodeSpeed,battle.AutoPartyUltimates,episodeMuted);
            PositionBattleActors();
        }

        void PositionBattleActors()
        {
            for (int i = 0; i < battle.Heroes.Count; i++)
                view.CampaignBattleView.SetCombatPosition(true, i, battle.Heroes[i].PositionX, battle.Heroes[i].PositionY,battle.Heroes[i].KnockbackLift);
            for (int i = 0; i < battle.Enemies.Count; i++)
                view.CampaignBattleView.SetCombatPosition(false, i, battle.Enemies[i].PositionX, battle.Enemies[i].PositionY,battle.Enemies[i].KnockbackLift);
        }

        void Conclude()
        {
            if (settling) return;
            settling = true;
            battle.EventRaised -= OnBattleEvent;
            bool won = battle.Status == BattleStatus.Victory;
            try
            {
                if (fightingHydra != null) { ConcludeHydraFight(); return; }
                if (progress.Profile.attempt?.Kind == StageAttemptKind.Dungeon) { ConcludeDungeon(won); return; }
                if (progress.Profile.attempt?.Kind == StageAttemptKind.TimePortal) { ConcludeTimePortal(won); return; }
                if (progress.Profile.attempt?.IsBossRaid == true) { ConcludeBossRaid(won); return; }
                if (progress.Profile.attempt?.Kind == StageAttemptKind.TrialPortal) { ConcludeTrial(won); return; }
                if (progress.Profile.attempt?.Kind == StageAttemptKind.GuardianIsland) { ConcludeGuardian(won); return; }
                int surviving = battle.Heroes.Count(f => !f.IsSummon && f.IsAlive);
                var award = progress.Finish(stage, attemptToken, won, surviving);
                if (won && rewardSound) sound.PlayOneShot(rewardSound, .5f);
                current = Screen.Result;
                ShowCampaignStageResult(award,won);
            }
            catch (Exception e) { ShowError(e); }
        }

        void Back()
        {
            if(view.MissionHintsPart.CloseMissionHint()) return;
            if(current==Screen.CollectionHero && view.CollectionHeroTabs.CloseHeroRuneSummary()) return;
            if(current==Screen.CollectionHero && view.HeroAppearancesPart.CloseHeroAppearances()) return;
            if (ReturnFromHireChild()) return;
            if(current==Screen.Squad && view.CampaignSquadPetsView.CloseSquadPets()) return;
            if (current == Screen.Bag && choosingRelic != null) { ShowBagRelics(choosingRelic); return; }
            if(current == Screen.CampaignRaidReceipt) { CollectRaidReceipt(); return; }
            if(current is Screen.World or Screen.Campaign && view.RegionAtlasPart.CloseRegionLock()) return;
            if(current==Screen.ChapterNotice) { dismissChapterNotice?.Invoke(); return; }
            if(current==Screen.Guilds && view.GuildView.BackFromGuildChild()) return;
            if (BackFromCityEvent()) return;
            if (current is Screen.MapStory or Screen.SecretMission or Screen.SecretBook) return;
            if(current==Screen.Squad && episodeTeamVisible){ ShowEpisodeCard(); return; }
            if (BackFromTitans()) return;
            if (current == Screen.DungeonMarket) { LeaveDungeonMarket(); return; }
            if (BackFromDungeon()) return;
            if (current==Screen.LoginCalendar) { BackFromLoginCalendar(); return; }
            if (current == Screen.WorkshopLoot) { DrawWorkshop(""); return; }
            if (current == Screen.Workshop)
            {
                if (workshopFromDaily) ShowDailyQuests("",view.QuestView.LastQuestPosition); else ShowCity();
                return;
            }
            if (current == Screen.DailyChestLoot) { ShowDailyQuests("",view.QuestView.LastQuestPosition); return; }
            if (guardianFromDailyQuest && (current == Screen.GuardianIsland || current == Screen.GuardianResult))
            {
                guardianFromDailyQuest=false;
                ShowDailyQuests("",view.QuestView.LastQuestPosition);
                return;
            }
            if (current == Screen.Pets) { BackFromPets(); return; }
            if (current==Screen.AudioSettings) { SaveAudio(); ShowCity(); return; }
            if (current==Screen.CityMarket || current==Screen.ArenaMarket) { LeaveCityMarket(); return; }
            if (current==Screen.ArenaChests) { LeaveArenaChests(); return; }
            if (ReturnToTrialQuestJournal()) return;
            if (current==Screen.ArenaLadder) { OpenArena(); return; }
            if (current==Screen.TrialSquad || current==Screen.TrialResult) { ShowTrialPortal(); return; }
            if (current==Screen.TrialPortal) { if (trialFromCity) ShowCity(); else ShowActivities(); return; }
            if (current==Screen.GuardianSquad || current==Screen.GuardianResult) { ShowGuardianIsland(); return; }
            if (current==Screen.GuardianIsland) { if (guardianFromCity) ShowCity(); else ShowActivities(); return; }
            if (LeaveEquipmentSourceRoute()) return;
            if (current == Screen.City) return;
            if (current == Screen.World) { ShowCity(); return; }
            if (current == Screen.Campaign) { ShowWorldMap(); return; }
            if (current == Screen.TimePortal && portalFromCity) { ShowCity(); return; }
            if (TryReturnFromWindow()) return;
            if (current == Screen.TrophyRoad || current == Screen.IntroQuests) { ReturnFromCampaignTrophyRoad(); return; }
            if (current == Screen.HydraHub) { ShowGuilds(); return; }
            if (current == Screen.HydraSquad || current == Screen.HydraResult || current == Screen.HydraRanking) { OpenHydra(); return; }
            if (current == Screen.PortalSquad || current == Screen.PortalResult) { ShowTimePortal(); return; }
            if (current == Screen.BossRaidSquad || current == Screen.BossRaidResult || current == Screen.BossRaidChest) { ShowBossRaid(); return; }
            if (current == Screen.TimePortal || current == Screen.BossRaid) { ShowActivities(); return; }
            if (current == Screen.QuantumExchange) { ShowQuantumHeroes(selectedBagItem); return; }
            if (current == Screen.ItemSale && runeSaleFromTools) { ShowRuneTools(2); return; }
            if (current == Screen.QuantumHeroes || current == Screen.ItemSale || current == Screen.BagPotion || current == Screen.BagFragments) { ShowBag(selectedBagItem); return; }
            if (current == Screen.Enchanting) { LeaveEnchanting(); return; }
            if (IsArenaScreen()) { LeaveArenaScreen(); return; }
            if (current==Screen.HeroSheet || current==Screen.StoneSources) { ReturnToCollection(); return; }
            if (current==Screen.Squad && stageFromStoneSources==stage?.Id)
            {
                stageFromStoneSources=0;
                ShowStoneSources();
                return;
            }
            if (progress == null || current == Screen.Battle || current == Screen.Campaign) return;
            if (current==Screen.RankResult) { ShowEquipment(inspectingHero); return; }
            if (current==Screen.Crafting) { LeaveCrafting(); return; }
            if (current==Screen.Potions)
            {
                if (potionsFromSkills) ShowSkills(inspectingHero); else ShowEquipment(inspectingHero);
                return;
            }
            if (current == Screen.EquipAll) { ShowEquipment(inspectingHero); return; }
            if (current == Screen.Result && !progress.HasBookIntroduction && OpenEarnedReward()) return;
            ReturnToMap();
        }
        void Continue()
        {
            if (current != Screen.Result || progress == null) return;
            if (progress.PendingChapterAnnouncement>0 && ShowChapterAnnouncement(() => { current=Screen.Result; Continue(); })) return;
            if (LeaveEquipmentSourceRoute()) return;
            if (progress.HasBookIntroduction) ShowCampaign();
            else if (NeedsTutorialEquipment()) ShowEquipment(1);
            else if (OpenEarnedReward()) return;
            else if (stage != null && campaign.TryGetNextStage(stage.Id, out var next) && progress.IsUnlocked(next))
                ShowSquad(next.Id);
            else ShowCampaign();
        }

        bool NeedsTutorialEquipment()
        {
            var p = progress.Profile;
            return p.introductoryBattleWon && p.Hero(1) != null && p.Hero(1).rank == 1 && !p.Hero(1).equipment.Contains(102)
                && p.items.Any(i => i.id == 102 && i.count > 0);
        }
        void Retry()
        {
            if (current == Screen.PortalResult) { ShowPortalSquad(stage.Id); return; }
            if (current == Screen.BossRaidResult) { ShowBossRaidSquad(stage.Id); return; }
            if (current == Screen.TrialResult) { ShowTrialSquad(stage.Id); return; }
            if (current == Screen.GuardianResult) { ShowGuardianSquad(stage.Id); return; }
            if (current == Screen.Result && progress != null && stage != null) ShowSquad(stage.Id);
        }
    }
}
