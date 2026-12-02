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
    public sealed class CampaignGame : MonoBehaviour
    {
        internal CampaignGameScreen current;
        internal CampaignView view;
        internal FighterCatalog fighters;
        internal CampaignCatalog campaign;
        internal CampaignProgress progress;
        internal GuildScreenFlow guilds;
        internal CampaignStage stage;
        internal BattleSession battle;
        internal         readonly List<BattleEvent> waveGains = new List<BattleEvent>();
        internal string attemptToken;
        internal string message;
        internal float nextPaint;
        internal float nextEnergyCheck;
        internal         readonly Dictionary<int, Texture2D> portraits = new Dictionary<int, Texture2D>();
        internal bool settling;
        internal int inspectingHero = 1;
        internal         readonly Dictionary<string, Texture2D> itemIcons = new Dictionary<string, Texture2D>();
        internal         readonly Dictionary<string, Texture2D> skillIcons = new Dictionary<string, Texture2D>(StringComparer.Ordinal);
        internal AudioSource sound;
        internal AudioClip rewardSound;
        internal IDocumentStorageFactory storageFactory;
        internal IProfileLocation profileLocation;
        internal IDocumentFormat<PlayerJourney> journeyFormat;
        internal IClock clock;
        internal IGameServiceConnection serviceConnection;

        // Called by the scene's Zenject SceneContext before Start; the bindings come from the ProjectContext.
        [Inject]
        internal void Construct(IDocumentStorageFactory storageFactory, IProfileLocation profileLocation, IDocumentFormat<PlayerJourney> journeyFormat, IClock clock,
            IGameServiceConnection serviceConnection)
        {
            this.storageFactory = storageFactory;
            this.profileLocation = profileLocation;
            this.journeyFormat = journeyFormat;
            this.clock = clock;
            this.serviceConnection = serviceConnection;
        }

        internal void Start()
        {
            view = gameObject.AddComponent<CampaignView>();
            view.clock = clock;
            sound = gameObject.AddComponent<AudioSource>();
            sound.playOnAwake = false;
            rewardSound = GameAssets.Load<AudioClip>("BattleArena/Audio/level_up");
            CampaignAudio.BindAudio();
            CampaignFirstEpisodeBattle.BindEpisodeBattle();
            CampaignNavigation.BindNavigation();
            view.StageSelected += ShowSquad;
            view.CampaignAutoBattle.StageAutoBattleRequested += CampaignAutoBattleComponent.RunAutoBattle;
            view.CampaignActivities.ActivitiesRequested += CampaignActivitiesComponent.ShowActivities;
            view.TimePortalView.TimePortalRequested += CampaignTimePortal.ShowTimePortal;
            view.TimePortalView.PortalIslandSelected += CampaignTimePortal.ShowPortalSquad;
            CampaignBossRaid.BindBossRaid();
            CampaignGuardians.BindGuardians();
            CampaignTrials.BindTrialPortal();
            CampaignDungeon.BindDungeon();
            view.FighterToggled += Toggle;
            view.FightRequested += StartBattle;
            view.UltimateRequested += UseUltimate;
            view.BackRequested += Back;
            view.ContinueRequested += Continue;
            view.RetryRequested += Retry;
            view.EquipmentView.InventoryRequested += () => ShowEquipment(inspectingHero);
            view.EquipmentView.InspectEnchantRequested += slot => CampaignEnchanting.OpenEnchanting(CampaignGameScreen.Equipment,slot);
            CampaignBag.BindBag();
            view.EquipmentView.EquipmentHeroSelected += ShowEquipment;
            view.EquipmentView.EquipSlotRequested += Equip;
            CampaignCrafting.BindCrafting();
            view.EquipmentSourcesView.EquipmentSourceRequested += CampaignItemSourceScreen.OpenItemSources;
            view.EquipmentView.RankPromotionRequested += PromoteRank;
            view.EquipmentView.RankResultClosed += Back;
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
                if (current==CampaignGameScreen.Arena) CampaignWindowNavigation.RememberWindowOrigin(CampaignGameScreen.Quests, CampaignArena.OpenArena);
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
            view.HeroSkillsView.SkillsRequested += () => ShowSkills(inspectingHero);
            view.HeroSkillsView.SkillHeroSelected += ShowSkills;
            view.HeroSkillsView.TrainSkillRequested += TrainSkill;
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
                    StartBattle();
                else if (progress.Profile.HydraProgressComponent.PendingHydra != null) CampaignGuildHydra.OpenHydra();
                else if (NeedsTutorialEquipment()) CampaignFirstEpisode.FirstEpisodeEquipmentMap();
                else if (progress.CampaignMapStoryComponent.HasBookIntroduction) ShowCampaign();
                else if (progress.CampaignMapStoryComponent.HasOpenBookWindow) CampaignNavigation.ReturnToMap();
                else if (CampaignQuestsScreen.OpenEarnedReward()) return;
                else CampaignNavigation.ReturnToMap();
            }
            catch (Exception failure) { ShowError(failure); }
        }

        internal void ShowError(Exception error)
        {
            if (error is IOException || error is InvalidOperationException)
                Debug.LogWarning(error.Message);
            else Debug.LogException(error);
            current = CampaignGameScreen.Result;
            view.CampaignMenuView.ShowResult(new ResultPage { StageName = stage?.DisplayName ?? "Кампания",
                Summary = error.Message, Reward = "", CanContinue = false });
        }

        internal string ProfileText() => $"Отряд · ур. {progress.Profile.teamLevel}    Золото {progress.Profile.coins}    Энергия {progress.Profile.energy}";

        internal void ShowCampaign()
        {
            CampaignItemSourceScreen.sourceBattleStage = 0;
            CampaignHeroDetails.stageFromStoneSources=0;
            guilds?.Close();
            current = CampaignGameScreen.Campaign;
            progress.NavigationMapsComponent.RememberMap(LandingMap.Chapter,CampaignNavigation.SavedChapter,CampaignNavigation.SavedDifficulty);
            DrawChapterMap();
            CampaignChapterNoticesComponent.NoticeOnCampaignMap();
            CampaignMapStory.ShowBookOnMap();
        }

        internal void DrawChapterMap()
        {
            view.CampaignMenuView.FocusCampaignStage(CampaignNavigation.SavedChapter,CampaignNavigation.SavedDifficulty);
            if (CampaignFirstEpisode.OpeningChapterProfile()) CampaignFirstEpisode.OpeningArchipelago(true);
            else
            {
                var p=progress.Profile;
                campaign.TryGetTeamLevel(p.teamLevel,out var level);
                view.CampaignMenuView.ShowCampaign(new CampaignPage
                {
                    Stages=CampaignNavigation.CampaignStages(), Energy=p.energy+"/"+level.MaxEnergy, Gold=p.coins,
                    Muted=CampaignFirstEpisodeBattle.episodeMuted, ToggleSound=CampaignFirstEpisode.ToggleCampaignSound, Drops=CampaignFirstEpisode.CampaignPreviewDrops,
                    OpenSecretMission=p.forbiddenBookIntroduction>=5 ? () => CampaignMapStory.OpenSecretMission(true) : null,
                    SecretMissionTimeLeft=()=>progress.CampaignMapStoryComponent.SecretMissionSecondsLeft
                });
            }
        }

        internal void OnDestroy() { CampaignDungeonLeaderboard.dungeonLeaderboardGeneration++; CampaignGuildHydra.hydraGeneration++; CampaignArena.arenaGeneration++; guilds?.Dispose(); CampaignArena.onlineClient?.Dispose(); }

        internal Texture2D Portrait(int id)
        {
            if (!portraits.TryGetValue(id, out var portrait))
            {
                portrait = fighters.TryGetFighter(id, out var unit) ? unit.LoadPortrait() : null;
                portraits[id] = portrait;
            }
            return portrait;
        }

        internal Texture2D ItemIcon(ItemDefinition item)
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

        internal FighterCard[] RosterCards(int heroId)
        {
            return progress.Profile.heroes.Select(h =>
            {
                fighters.TryGetFighter(h.unitId, out var fighter);
                return new FighterCard { Id = h.unitId, Name = fighter.DisplayName, Portrait = CampaignCollection.OwnedHeroPortrait(h.unitId),StarterCostume=CampaignCollection.UsesStarterAppearance(h.unitId),
                    Detail = $"Ур. {h.level}  ·  Ранг {h.rank}", Selected = h.unitId == heroId };
            }).ToArray();
        }

        internal void ShowSkills(int heroId)
        {
            var p = progress.Profile;
            var hero = p.Hero(heroId);
            if (hero == null || !fighters.TryGetFighter(heroId, out var fighter)) return;
            inspectingHero = heroId;
            current = CampaignGameScreen.Skills;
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
                    Icon = CampaignSkillDetails.AssignedSkillIcon(assigned), Level = quote.IsUnlocked ? quote.CurrentLevel : 0, Requirement = reason,
                    Available = quote.CanIncrease && affordable });
            }
            view.HeroSkillsView.ShowHeroSkills(ProfileText(), RosterCards(heroId), cards.ToArray(), p.skillPoints,
                progress.SkillRules.MaxSkillPoints);
        }

        internal void TrainSkill(int index)
        {
            if (current != CampaignGameScreen.Skills) return;
            try { progress.Train(inspectingHero, index); ShowSkills(inspectingHero); }
            catch (Exception e) { ShowError(e); }
        }

        internal void ShowEquipment(int heroId) => ShowEquipment(heroId,null);

        internal void ShowEquipment(int heroId,string notice)
        {
            var player = progress.Profile;
            var hero = player.Hero(heroId);
            if (hero == null) return;
            inspectingHero = heroId;
            current = CampaignGameScreen.Equipment;
            var heroes = RosterCards(heroId);
            var gear = CampaignCollection.ReadEquipment(hero);
            var promotion = progress.HeroRankPromotionComponent.GetRankPromotion(heroId);
            string promotionText=promotion.CanPromote ? $"Слияние даст ранг {promotion.NextRank} и израсходует надетый комплект." : promotion.Reason;
            if(promotion.CanPromote && hero.wornEnchantments?.Count>0)
                promotionText=$"Ранг {promotion.NextRank} · Снаряжение сгорит. Возврат пыльцой: {hero.EquipmentEnchantingComponent.PromotionDustPoints()} очк.";
            view.EquipmentView.ShowEquipment(heroes, gear,
                hero.rank, notice ?? promotionText, promotion.CanPromote);
        }

        internal void PromoteRank(int expectedRank)
        {
            if(current is not (CampaignGameScreen.Equipment or CampaignGameScreen.CollectionHero)) return;
            int id=current==CampaignGameScreen.CollectionHero ? CampaignCollection.collectionHero : inspectingHero;
            try
            {
                int beforePower=(int)Math.Floor(global::BattleArena.Progression.SpaceportNetworkProgress.PortHeroPower(progress.Profile,progress.Profile.Hero(id)));
                progress.HeroRankPromotionComponent.Promote(id,expectedRank);
                CampaignWindowNavigation.RememberWindowOrigin(CampaignGameScreen.RankResult,current==CampaignGameScreen.CollectionHero ? ()=>CampaignCollection.ShowCollectionHero(id) : ()=>ShowEquipment(id));
                inspectingHero=id;
                CampaignRankResult.ShowRankResult(expectedRank,beforePower);
            }
            catch (Exception failure) { ShowError(failure); }
        }

        internal void Equip(int slot)
        {
            if (current != CampaignGameScreen.Equipment) return;
            try { progress.Equip(inspectingHero, slot); ShowEquipment(inspectingHero); }
            catch (Exception failure) { ShowError(failure); }
        }

        internal void ShowSquad(int id)
        {
            if (!campaign.TryGetStage(id, out var chosen) || !progress.IsUnlocked(chosen)) return;
            stage = chosen;
            progress.NavigationMapsComponent.RememberMap(LandingMap.Chapter,stage.ChapterId,stage.Level);
            view.CampaignMenuView.FocusCampaignStage(stage.ChapterId,stage.Level);
            current = CampaignGameScreen.Squad;
            CampaignFirstEpisode.ShowEpisodeCard();
        }

        internal FighterCard[] SquadCards(PlayerJourney p) => p.heroes.Select(h =>
        {
            if (!fighters.TryGetFighter(h.unitId, out var unit))
                throw new InvalidDataException($"Не найден герой {h.unitId}.");
            return new FighterCard { Id = h.unitId, Name = unit.DisplayName, Portrait = CampaignCollection.OwnedHeroPortrait(h.unitId),StarterCostume=CampaignCollection.UsesStarterAppearance(h.unitId),
                Detail = $"Ур. {h.level}  ·  Ранг {h.rank}", Selected = p.team.Contains(h.unitId) };
        }).ToArray();

        internal void Toggle(int id)
        {
            if (current == CampaignGameScreen.DungeonSquad) { CampaignDungeon.ToggleDungeonHero(id); return; }
            if (current == CampaignGameScreen.HydraSquad) { CampaignGuildHydra.ToggleHydraHero(id); return; }
            if (current != CampaignGameScreen.Squad && current != CampaignGameScreen.ArenaSquad && current != CampaignGameScreen.PortalSquad && current != CampaignGameScreen.BossRaidSquad && current != CampaignGameScreen.GuardianSquad && current != CampaignGameScreen.TrialSquad && current != CampaignGameScreen.SpaceportSquad) return;
            bool tournamentTeam = current == CampaignGameScreen.ArenaSquad && CampaignTournament.tournamentOpen;
            var team = (tournamentTeam ? progress.TournamentProgress.GetTournamentTeam() : progress.Profile.team).ToList();
            if (!team.Remove(id))
            {
                if (team.Count >= 5) return;
                team.Add(id);
            }
            try
            {
                if (tournamentTeam) progress.TournamentProgress.SelectTournamentTeam(team.ToArray());
                else progress.Select(team);
                if (current == CampaignGameScreen.ArenaSquad) CampaignArena.ShowArenaSquad();
                else if (current == CampaignGameScreen.SpaceportSquad) CampaignEventNavigation.DrawPortSquad();
                else if (current == CampaignGameScreen.BossRaidSquad) CampaignBossRaid.ShowBossRaidSquad(stage.Id);
                else if (current == CampaignGameScreen.TrialSquad) CampaignTrials.ShowTrialSquad(stage.Id);
                else if (current == CampaignGameScreen.GuardianSquad) CampaignGuardians.ShowGuardianSquad(stage.Id);
                else if (current == CampaignGameScreen.PortalSquad) CampaignTimePortal.ShowPortalSquad(stage.Id);
                else ShowSquad(stage.Id);
            }
            catch (Exception e) { ShowError(e); }
        }

        internal void StartBattle()
        {
            if (current == CampaignGameScreen.HydraSquad) { CampaignGuildHydra.BeginHydraFight(); return; }
            if (current == CampaignGameScreen.ArenaSquad) { CampaignArena.OpenArena(); return; }
            if (current == CampaignGameScreen.Battle || stage == null) return;
            try
            {
                var ticket = current switch {
                    CampaignGameScreen.DungeonSquad => progress.DungeonProgress.EnterDungeon(progress.Profile.DungeonProgressComponent.DungeonFloorNumber),
                    CampaignGameScreen.PortalSquad => progress.TimePortalProgress.EnterTimePortal(stage.Id),
                    CampaignGameScreen.BossRaidSquad => progress.BossRaidProgress.EnterBossRaid(stage.Id),
                    CampaignGameScreen.TrialSquad => progress.TrialPortalProgress.EnterTrial(stage.Id),
                    CampaignGameScreen.GuardianSquad => progress.GuardianIslandProgress.EnterGuardian(stage.Id),
                    _ => progress.Enter(stage, CampaignItemSourceScreen.SourceForAttempt(stage.Id))
                };
                if (ticket.Kind == StageAttemptKind.Campaign) CampaignItemSourceScreen.RestoreSourceRoute(ticket);
                if ((ticket.Kind == StageAttemptKind.TrialPortal || ticket.Kind == StageAttemptKind.TimePortal) && ticket.islandRulesVersion==0)
                    stage=Portals.IslandBattleCatalog.GetLegacyStage(ticket.stageId);
                CampaignHeroDetails.stageFromStoneSources=0;
                attemptToken = ticket.token;
                battle = CampaignHiredParty.LoadBattleParty(ticket);
                if (ticket.Kind == StageAttemptKind.Dungeon)
                    RestoreDungeonFighters();
                battle.EventRaised += OnBattleEvent;
                settling = false;
                message = "";
                current = CampaignGameScreen.Battle;
                CampaignFirstEpisodeBattle.ResetEpisodePresentation();
                DrawBattle();
            }
            catch (Exception e) { ShowError(e); }
        }

        internal void RestoreDungeonFighters()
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
                hero.Health = hero.MaxHealth * Mathf.Clamp01(profile.DungeonProgressComponent.DungeonHeroHealthFraction(hero.UnitId));
                hero.Energy = Mathf.Clamp(profile.DungeonProgressComponent.DungeonHeroEnergy(hero.UnitId), 0, hero.MaxEnergy);
            }
        }

        internal void Update()
        {
            if (progress!=null) CampaignEventNavigation.UpdateCityEventWindows();
            if (progress!=null) CampaignLoginCalendar.UpdateLoginCalendarDay();
            if (progress!=null) CampaignMapStory.UpdateSecretMissionClock();
            if (current == CampaignGameScreen.Workshop) CampaignWorkshop.UpdateWorkshopClock();
            if (current == CampaignGameScreen.Pets) CampaignPetBuilding.UpdatePetTimers();
            if (current == CampaignGameScreen.TrialPortal && CampaignTrials.displayedTrialDay != progress.TrialPortalProgress.TrialDay) CampaignTrials.ShowTrialPortal();
            if (current == CampaignGameScreen.TimePortal && CampaignTimePortal.displayedPortalDay != progress.TimePortalProgress.PortalDay) CampaignTimePortal.ShowTimePortal();
            if (current == CampaignGameScreen.Quests && CampaignQuestsScreen.dailyQuestTab && progress.DailyQuestProgress.CurrentQuestDay != CampaignQuestsScreen.dailyJournalDay)
                CampaignQuestsScreen.ShowDailyQuests("");
            if (current == CampaignGameScreen.EnergyPurchase) CampaignEnergyPurchase.UpdateEnergyPurchaseClock();
            if (progress != null && current != CampaignGameScreen.Battle && Time.unscaledTime >= nextEnergyCheck)
            {
                nextEnergyCheck = Time.unscaledTime + 5f;
                if (progress.RefreshEnergy())
                {
                    if (current == CampaignGameScreen.City) CampaignNavigation.ShowCity();
                    else if (current == CampaignGameScreen.World) CampaignNavigation.ShowWorldMap();
                    else if (current == CampaignGameScreen.Campaign) ShowCampaign();
                    else if (current == CampaignGameScreen.Squad && CampaignFirstEpisode.episodeTeamVisible) CampaignFirstEpisode.DrawEpisodeSquad();
                    else if (current == CampaignGameScreen.Squad) ShowSquad(stage.Id);
                    else if (current == CampaignGameScreen.BossRaid) CampaignBossRaid.ShowBossRaid();
                    else if (current == CampaignGameScreen.BossRaidSquad) CampaignBossRaid.ShowBossRaidSquad(stage.Id);
                    else if (current == CampaignGameScreen.TrialSquad) CampaignTrials.ShowTrialSquad(stage.Id);
                    else if (current == CampaignGameScreen.GuardianSquad) CampaignGuardians.ShowGuardianSquad(stage.Id);
                    else if (current == CampaignGameScreen.Equipment) ShowEquipment(inspectingHero);
                    else if (current == CampaignGameScreen.Skills) ShowSkills(inspectingHero);
                }
            }
            if (CampaignArena.IsArenaScreen()) { CampaignArena.UpdateArena(); return; }
            if (current != CampaignGameScreen.Battle || battle == null) return;
            if(CampaignFirstEpisodeBattle.IsCampaignBattle && view.EpisodeBattlePart.EpisodeFrozen)
            {
                view.EpisodeModalPart.UpdateQuestStoryClock();
                return;
            }
            if (CampaignFirstEpisodeBattle.IsCampaignBattle && CampaignFirstEpisodeBattle.UpdateEpisodePresentation()) return;
            if (CampaignQuestBattleDialogue.HasPendingQuestDialogue) CampaignQuestBattleDialogue.TickUntilQuestDialogue(Time.deltaTime*CampaignFirstEpisodeBattle.episodeSpeed);
            else if (CampaignFirstEpisodeBattle.IsCampaignBattle) CampaignFirstEpisodeBattle.TickEpisodeBattle(Time.deltaTime*CampaignFirstEpisodeBattle.episodeSpeed);
            else battle.Tick(Time.deltaTime);
            if (CampaignFirstEpisodeBattle.IsCampaignBattle && (view.EpisodeBattlePart.EpisodeFrozen || CampaignFirstEpisodeBattle.travelSeconds > 0 || CampaignFirstEpisodeBattle.WaitForEpisodeResult())) return;
            if (battle.Status != BattleStatus.Running) { Conclude(); return; }
            if (Time.unscaledTime >= nextPaint) DrawBattle();
            else if (CampaignFirstEpisodeBattle.IsCampaignBattle) PositionBattleActors();
        }

        internal void UseUltimate(int id)
        {
            if (current == CampaignGameScreen.ArenaOnline || current == CampaignGameScreen.ArenaTraining) { CampaignArena.ArenaUltimate(id); return; }
            if (current != CampaignGameScreen.Battle || battle == null) return;
            if (CampaignQuestBattleDialogue.HasPendingQuestDialogue && battle.WaveNumber==3) return;
            if (CampaignFirstEpisodeBattle.IsCampaignBattle && (view.EpisodeBattlePart.EpisodeFrozen || CampaignFirstEpisodeBattle.travelSeconds > 0 || CampaignFirstEpisodeBattle.episodeVictorySeconds > 0)) return;
            battle.TryUseUltimate(id);
            if (battle.Status == BattleStatus.Running) DrawBattle();
            else if (!CampaignFirstEpisodeBattle.IsCampaignBattle || !CampaignFirstEpisodeBattle.WaitForEpisodeResult()) Conclude();
        }

        internal void OnBattleEvent(BattleEvent e)
        {
            CampaignAudio.audioPlayer.Observe(battle,e);
            if (CampaignFirstEpisodeBattle.IsCampaignBattle) CampaignFirstEpisodeBattle.ObserveEpisode(e);
            CampaignTrials.ShowTrialImpact(e);
            if (e.IsRecovery || e.IsLifeSteal)
            {
                if (e.IsWaveRecovery) waveGains.Add(e);
                else view.CampaignBattleView.ShowResourceGain(CampaignArena.IsAlly(e.Target),SideIndex(e.Target),e.Amount,e.Kind==BattleEventKind.Energy,e.IsLifeSteal);
                return;
            }
            if (e.Kind==BattleEventKind.Miss)
            {
                view.CampaignBattleView.ShowPhysicalMiss(CampaignArena.IsAlly(e.Target),SideIndex(e.Target));
                return;
            }
            if (e.IsPeriodic && e.Kind == BattleEventKind.Damage && e.Target != null)
            {
                view.CampaignBattleView.ShowPeriodicDamage(CampaignArena.IsAlly(e.Target), SideIndex(e.Target), e.Amount);
                return;
            }
            if (battle.CompanionPart.IsCampaignPet(e.Actor))
            {
                string name=Pets.PetCatalog.Load().Get(e.Actor.UnitId).Name;
                if (e.Kind==BattleEventKind.PetMineArmed) { message=name+" · мина на цели «"+e.Target.Name+"»"; nextPaint=0; }
                else if (e.Kind==BattleEventKind.PetMineExploded)
                {
                    message=name+" · взрыв мины";
                    view.CampaignBattleView.ShowPetMineBlast(CampaignArena.IsAlly(e.Target),SideIndex(e.Target));
                    nextPaint=0;
                }
                else if (e.Kind==BattleEventKind.PetVolleyLaunched)
                {
                    message=name+" · залп";
                    view.PetEffectsPart.ShowPetProjectile(e.Projectile,CampaignArena.IsAlly(e.Actor),CampaignArena.IsAlly(e.Target),SideIndex(e.Target));
                    nextPaint=0;
                }
                else if (e.Kind==BattleEventKind.PetVolleyImpact)
                {
                    view.PetEffectsPart.ShowPetVolleyImpact(CampaignArena.IsAlly(e.Target),SideIndex(e.Target));
                    nextPaint=0;
                }
                else if (e.Kind==BattleEventKind.PetPulse)
                {
                    message=name+" · кольцо замедления";
                    view.PetEffectsPart.ShowOctopusPulse(CampaignArena.IsAlly(e.Target),SideIndex(e.Target));
                    nextPaint=0;
                }
                else if (e.Kind==BattleEventKind.Damage) view.ProjectilesPart.ShowProjectileDamage(CampaignArena.IsAlly(e.Target),SideIndex(e.Target),e.Amount,e.IsCritical);
                return;
            }
            if (e.Kind == BattleEventKind.ProjectileLaunched)
            {
                view.ProjectilesPart.ShowProjectile(e.Projectile, CampaignArena.IsAlly(e.Actor), SideIndex(e.Actor), CampaignArena.IsAlly(e.Target), SideIndex(e.Target));
                return;
            }
            if (e.Kind == BattleEventKind.Ultimate && fighters.TryGetSkill(e.SkillId, out var skill))
                message = e.Actor.Name + " · " + skill.DisplayName;
            else if (e.Kind == BattleEventKind.WaveStarted && !battle.ArenaBattle.IsArena)
            {
                message = CampaignGuildHydra.fightingHydra == null ? "Волна " + battle.WaveNumber :
                    battle.WaveNumber > 1 ? "Гильдия заработала душу" : "";
                if (current == CampaignGameScreen.Battle && CampaignFirstEpisodeBattle.travelSeconds <= 0) DrawBattle();
                foreach (var gain in waveGains)
                    view.CampaignBattleView.ShowResourceGain(CampaignArena.IsAlly(gain.Target),SideIndex(gain.Target),gain.Amount,gain.Kind==BattleEventKind.Energy,false);
                waveGains.Clear();
            }
            if (e.Actor == null) return;
            if (e.Kind == BattleEventKind.SingleLinkContact)
            {
                view.MerlinBeamPart.ShowSingleLinkBeam(e.SkillId, CampaignArena.IsAlly(e.Actor), SideIndex(e.Actor), CampaignArena.IsAlly(e.Target), SideIndex(e.Target));
                return;
            }
            if (e.Kind == BattleEventKind.BatContact)
            {
                view.RavenPart.ShowNosferatuBats(CampaignArena.IsAlly(e.Target), SideIndex(e.Target));
                return;
            }
            if (e.Kind == BattleEventKind.Attack || e.Kind == BattleEventKind.Ultimate)
                view.CampaignBattleView.ShowAttackStarted(CampaignArena.IsAlly(e.Actor), SideIndex(e.Actor), e.SkillId, e.Actor.CastTime, e.Actor.AudioAction);
            if (CampaignFirstEpisodeBattle.IsCampaignBattle && e.Kind == BattleEventKind.Ultimate)
                view.ActorMotionPart.PlayEpisodeUltimate(CampaignArena.IsAlly(e.Actor), SideIndex(e.Actor), e.SkillId);
            if (e.Kind == BattleEventKind.Stun && e.Target != null)
                view.CampaignBattleView.ShowCastInterrupted(CampaignArena.IsAlly(e.Target), SideIndex(e.Target));
            if (e.Kind == BattleEventKind.Energy && e.Target != null)
            {
                view.CampaignBattleView.ShowEnergyChange(CampaignArena.IsAlly(e.Target),SideIndex(e.Target),e.Amount);
                return;
            }
            bool heal = e.Kind == BattleEventKind.Heal;
            bool ultimate = e.Kind == BattleEventKind.Ultimate;
            if (!heal && !ultimate && e.Kind != BattleEventKind.Damage) return;
            var target = e.Target ?? e.Actor;
            int actorIndex = SideIndex(e.Actor);
            int targetIndex = SideIndex(target);
            if (e.Kind == BattleEventKind.Damage && (e.SkillId == 42 || e.SkillId == 43))
                view.RavenPart.ShowRavenImpact(e.SkillId, CampaignArena.IsAlly(target), targetIndex);
            if (e.BeamOrigin != null)
                view.MerlinBeamPart.ShowMerlinBeam(CampaignArena.IsAlly(e.BeamOrigin), SideIndex(e.BeamOrigin), CampaignArena.IsAlly(target), targetIndex, e.Amount, e.IsCritical);
            else if (!ultimate && battle.SingleLinkSpellsPart.UsesSingleLinkSpells && global::BattleArena.Combat.SingleLinkSpellsPart.IsSingleLinkSpell(e.SkillId) && view.MerlinBeamPart.HasSingleLinkBeam(e.SkillId))
                view.MerlinBeamPart.ShowSingleLinkAmount(CampaignArena.IsAlly(target), targetIndex, e.Amount, heal, e.IsCritical);
            else if (e.Kind == BattleEventKind.Damage && (e.Projectile != null || e.SkillId == 5472 || e.SkillId == 102 ||
                e.SkillId == 7002 && battle.NosferatuPart.UsesNosferatuBats))
                view.ProjectilesPart.ShowProjectileDamage(CampaignArena.IsAlly(target), targetIndex, e.Amount, e.IsCritical);
            else if (actorIndex >= 0 && targetIndex >= 0)
                view.CampaignBattleView.ShowCombatAction(CampaignArena.IsAlly(e.Actor), actorIndex, CampaignArena.IsAlly(target), targetIndex,
                    e.Amount, heal, ultimate, e.IsCritical);
        }

        internal int SideIndex(BattleFighter unit)
        {
            var side = unit.IsEnemy ? battle.Enemies : battle.Heroes;
            for (int i = 0; i < side.Count; i++) if (side[i] == unit) return i;
            return -1;
        }

        internal CombatCard Card(BattleFighter f)
        {
            string ultimate = "";
            if (CampaignArena.IsAlly(f) && fighters.TryGetSkill(f.UltimateSkillId, out var ability)) ultimate = ability.DisplayName;
            var manual=CampaignFirstEpisodeBattle.IsCampaignBattle && !f.IsEnemy
                ? f.Definition.AssignedSkills.FirstOrDefault(a=>a.SkillId==f.UltimateSkillId) : null;
            bool hired=!f.IsEnemy && !f.IsSummon && progress.Profile.attempt?.HasHiredHero==true &&
                progress.Profile.attempt.campaignHire.hero.unitId==f.UnitId;
            bool own=!f.IsEnemy && !f.IsSummon && !hired;
            return new CombatCard { Id = f.UnitId, Name = f.Name, Portrait=own?CampaignCollection.OwnedHeroPortrait(f.UnitId):Portrait(f.UnitId),
                StarterCostume=own && CampaignCollection.UsesStarterAppearance(f.UnitId),Hired=hired,
                Level=f.Level, Stars=f.Stars, FormationOrder=CampaignFirstEpisodeBattle.IsFirstEpisodeBattle ? f.UnitId switch
                {2=>0,45=>1,1=>2,_=>3+(int)f.Definition.UnitFields.Number("position")}
                    : (int)f.Definition.UnitFields.Number("position"),
                SkillIcon=manual!=null ? CampaignSkillDetails.AssignedSkillIcon(manual) : null,
                Stunned = f.IsAlive && f.StunRemaining > 0,
                MovementStatus = !f.IsAlive ? null : f.PetRootUntil>battle.ArenaBattle.CurrentTick ? "Обездвижен" :
                    f.BattleSessionOctopus.OctopusMovementFactor<1 ? "Замедлен" : null,
                VisualScale = f.VisualScale, FigureForm = f.FigureForm, SummonInstance = f.IsSummon ? f.Slot : 0,
                SummonerIndex = f.IsSummon ? SideIndex(f.Summoner) : -1,
                Health = (float)f.Health, MaxHealth = (float)f.MaxHealth, Energy = (float)f.Energy,
                MaxEnergy = (float)f.MaxEnergy, CanUltimate = current != CampaignGameScreen.TournamentReplay && f.CanUseUltimate, UltimateName = ultimate };
        }

        internal CombatPetCard BattlePetCard(bool rightSide)
        {
            var actor=battle.CompanionPart.PetActor(rightSide);
            if (actor==null) return null;
            var target=battle.CompanionPart.PetTarget(rightSide);
            var definition=Pets.PetCatalog.Load().Get(actor.UnitId);
            string status;
            if (CampaignPetLoadout.SupportsTaggedAura(actor.UnitId))
            {
                int skillId=battle.CompanionPart.PetAuraSkillId(rightSide);
                status=skillId>0 && fighters.TryGetSkill(skillId,out var aura)
                    ? Collection.HeroSkillDetails.PetAuraStatus(aura,battle.CompanionPart.PetAuraStrength(rightSide))
                    : "Аура с ранга "+definition.SkillUnlockRanks[3];
            }
            else
            {
                string countdown=actor.UnitId==5104 ? "До залпа " : actor.UnitId==5105 ? "До кольца " :
                    target==null ? "До выстрела " : "До взрыва ";
                status=countdown+battle.CompanionPart.PetRemainingSeconds(rightSide)+" с";
            }
            return new CombatPetCard {Id=actor.UnitId,Tick=battle.ArenaBattle.CurrentTick,LastCastTick=battle.CompanionPart.PetLastCastTick(rightSide),
                Name=definition.Name,Portrait=Portrait(actor.UnitId),Clock=status,
                TargetIndex=target==null ? -1 : SideIndex(target),TargetAllied=target!=null && CampaignArena.IsAlly(target)};
        }

        internal void DrawBattle()
        {
            nextPaint = Time.unscaledTime + 0.10f;
            view.CampaignBattleView.ShowBattle(new BattlePage { StageName = stage.DisplayName, Wave = battle.WaveNumber,
                CampaignHud = CampaignFirstEpisodeBattle.IsCampaignBattle, FirstEpisode = CampaignFirstEpisodeBattle.IsFirstEpisodeBattle,
                Introductory = CampaignFirstEpisodeBattle.IsFirstEpisodeBattle && !progress.Profile.introductoryBattleWon,
                EarnedGold = CampaignFirstEpisodeBattle.episodeGold, EarnedLoot = CampaignFirstEpisodeBattle.episodeLoot,
                AllyPet=BattlePetCard(false),
                WaveCount = battle.WaveCount, TimeRemaining = (float)(battle.RemainingSeconds ?? -1),
                WaveCaption = CampaignGuildHydra.fightingHydra == null ? battle.TrialsPart.TrialWaveCaption : "Гидра · уровень " + battle.WaveNumber,
                Score = CampaignGuildHydra.fightingHydra == null ? null : "Души: " + (battle.WaveNumber - 1),
                BossHealth = CampaignGuildHydra.fightingHydra == null ? null : $"{Math.Ceiling(battle.Enemies[0].Health):N0} / {battle.Enemies[0].MaxHealth:N0} HP",
                BackgroundKey = stage.Waves[battle.WaveNumber - 1].Background, Message = message,
                Allies = battle.Heroes.Select(Card).ToArray(), Enemies = battle.Enemies.Select(Card).ToArray() });
            if (CampaignFirstEpisodeBattle.IsCampaignBattle) view.EpisodeBattlePart.EpisodeSettings(CampaignFirstEpisodeBattle.episodeSpeed,battle.AutoPartyUltimates,CampaignFirstEpisodeBattle.episodeMuted);
            PositionBattleActors();
        }

        internal void PositionBattleActors()
        {
            for (int i = 0; i < battle.Heroes.Count; i++)
                view.CampaignBattleView.SetCombatPosition(true, i, battle.Heroes[i].PositionX, battle.Heroes[i].PositionY,battle.Heroes[i].KnockbackLift);
            for (int i = 0; i < battle.Enemies.Count; i++)
                view.CampaignBattleView.SetCombatPosition(false, i, battle.Enemies[i].PositionX, battle.Enemies[i].PositionY,battle.Enemies[i].KnockbackLift);
        }

        internal void Conclude()
        {
            if (settling) return;
            settling = true;
            battle.EventRaised -= OnBattleEvent;
            bool won = battle.Status == BattleStatus.Victory;
            try
            {
                if (CampaignGuildHydra.fightingHydra != null) { CampaignGuildHydra.ConcludeHydraFight(); return; }
                if (progress.Profile.attempt?.Kind == StageAttemptKind.Dungeon) { CampaignDungeon.ConcludeDungeon(won); return; }
                if (progress.Profile.attempt?.Kind == StageAttemptKind.TimePortal) { CampaignTimePortal.ConcludeTimePortal(won); return; }
                if (progress.Profile.attempt?.IsBossRaid == true) { CampaignBossRaid.ConcludeBossRaid(won); return; }
                if (progress.Profile.attempt?.Kind == StageAttemptKind.TrialPortal) { CampaignTrials.ConcludeTrial(won); return; }
                if (progress.Profile.attempt?.Kind == StageAttemptKind.GuardianIsland) { CampaignGuardians.ConcludeGuardian(won); return; }
                int surviving = battle.Heroes.Count(f => !f.IsSummon && f.IsAlive);
                var award = progress.Finish(stage, attemptToken, won, surviving);
                if (won && rewardSound) sound.PlayOneShot(rewardSound, .5f);
                current = CampaignGameScreen.Result;
                CampaignFirstEpisode.ShowCampaignStageResult(award,won);
            }
            catch (Exception e) { ShowError(e); }
        }

        internal void Back()
        {
            if(view.MissionHintsPart.CloseMissionHint()) return;
            if(current==CampaignGameScreen.CollectionHero && view.CollectionHeroTabs.CloseHeroRuneSummary()) return;
            if(current==CampaignGameScreen.CollectionHero && view.HeroAppearancesPart.CloseHeroAppearances()) return;
            if (CampaignMercenarySelection.ReturnFromHireChild()) return;
            if(current==CampaignGameScreen.Squad && view.CampaignSquadPetsView.CloseSquadPets()) return;
            if (current == CampaignGameScreen.Bag && CampaignBagRelics.choosingRelic != null) { CampaignBagRelics.ShowBagRelics(CampaignBagRelics.choosingRelic); return; }
            if(current == CampaignGameScreen.CampaignRaidReceipt) { CampaignAutoBattleComponent.CollectRaidReceipt(); return; }
            if(current is CampaignGameScreen.World or CampaignGameScreen.Campaign && view.RegionAtlasPart.CloseRegionLock()) return;
            if(current==CampaignGameScreen.ChapterNotice) { CampaignChapterNoticesComponent.dismissChapterNotice?.Invoke(); return; }
            if(current==CampaignGameScreen.Guilds && view.GuildView.BackFromGuildChild()) return;
            if (CampaignEventNavigation.BackFromCityEvent()) return;
            if (current is CampaignGameScreen.MapStory or CampaignGameScreen.SecretMission or CampaignGameScreen.SecretBook) return;
            if(current==CampaignGameScreen.Squad && CampaignFirstEpisode.episodeTeamVisible){ CampaignFirstEpisode.ShowEpisodeCard(); return; }
            if (CampaignTitans.BackFromTitans()) return;
            if (current == CampaignGameScreen.DungeonMarket) { DungeonMarketScreen.LeaveDungeonMarket(); return; }
            if (CampaignDungeon.BackFromDungeon()) return;
            if (current==CampaignGameScreen.LoginCalendar) { CampaignLoginCalendar.BackFromLoginCalendar(); return; }
            if (current == CampaignGameScreen.WorkshopLoot) { CampaignWorkshop.DrawWorkshop(""); return; }
            if (current == CampaignGameScreen.Workshop)
            {
                if (CampaignWorkshop.workshopFromDaily) CampaignQuestsScreen.ShowDailyQuests("",view.QuestView.LastQuestPosition); else CampaignNavigation.ShowCity();
                return;
            }
            if (current == CampaignGameScreen.DailyChestLoot) { CampaignQuestsScreen.ShowDailyQuests("",view.QuestView.LastQuestPosition); return; }
            if (CampaignQuestsScreen.guardianFromDailyQuest && (current == CampaignGameScreen.GuardianIsland || current == CampaignGameScreen.GuardianResult))
            {
                CampaignQuestsScreen.guardianFromDailyQuest=false;
                CampaignQuestsScreen.ShowDailyQuests("",view.QuestView.LastQuestPosition);
                return;
            }
            if (current == CampaignGameScreen.Pets) { CampaignPetBuilding.BackFromPets(); return; }
            if (current==CampaignGameScreen.AudioSettings) { CampaignAudio.SaveAudio(); CampaignNavigation.ShowCity(); return; }
            if (current==CampaignGameScreen.CityMarket || current==CampaignGameScreen.ArenaMarket) { CityMarketScreen.LeaveCityMarket(); return; }
            if (current==CampaignGameScreen.ArenaChests) { CampaignArenaChests.LeaveArenaChests(); return; }
            if (CampaignTrials.ReturnToTrialQuestJournal()) return;
            if (current==CampaignGameScreen.ArenaLadder) { CampaignArena.OpenArena(); return; }
            if (current==CampaignGameScreen.TrialSquad || current==CampaignGameScreen.TrialResult) { CampaignTrials.ShowTrialPortal(); return; }
            if (current==CampaignGameScreen.TrialPortal) { if (CampaignNavigation.trialFromCity) CampaignNavigation.ShowCity(); else CampaignActivitiesComponent.ShowActivities(); return; }
            if (current==CampaignGameScreen.GuardianSquad || current==CampaignGameScreen.GuardianResult) { CampaignGuardians.ShowGuardianIsland(); return; }
            if (current==CampaignGameScreen.GuardianIsland) { if (CampaignNavigation.guardianFromCity) CampaignNavigation.ShowCity(); else CampaignActivitiesComponent.ShowActivities(); return; }
            if (CampaignItemSourceScreen.LeaveEquipmentSourceRoute()) return;
            if (current == CampaignGameScreen.City) return;
            if (current == CampaignGameScreen.World) { CampaignNavigation.ShowCity(); return; }
            if (current == CampaignGameScreen.Campaign) { CampaignNavigation.ShowWorldMap(); return; }
            if (current == CampaignGameScreen.TimePortal && CampaignNavigation.portalFromCity) { CampaignNavigation.ShowCity(); return; }
            if (CampaignWindowNavigation.TryReturnFromWindow()) return;
            if (current == CampaignGameScreen.TrophyRoad || current == CampaignGameScreen.IntroQuests) { CampaignTrophyRoadScreen.ReturnFromCampaignTrophyRoad(); return; }
            if (current == CampaignGameScreen.HydraHub) { CampaignGuildHydra.ShowGuilds(); return; }
            if (current == CampaignGameScreen.HydraSquad || current == CampaignGameScreen.HydraResult || current == CampaignGameScreen.HydraRanking) { CampaignGuildHydra.OpenHydra(); return; }
            if (current == CampaignGameScreen.PortalSquad || current == CampaignGameScreen.PortalResult) { CampaignTimePortal.ShowTimePortal(); return; }
            if (current == CampaignGameScreen.BossRaidSquad || current == CampaignGameScreen.BossRaidResult || current == CampaignGameScreen.BossRaidChest) { CampaignBossRaid.ShowBossRaid(); return; }
            if (current == CampaignGameScreen.TimePortal || current == CampaignGameScreen.BossRaid) { CampaignActivitiesComponent.ShowActivities(); return; }
            if (current == CampaignGameScreen.QuantumExchange) { CampaignBagQuantum.ShowQuantumHeroes(CampaignBag.selectedBagItem); return; }
            if (current == CampaignGameScreen.ItemSale && CampaignBagRunes.runeSaleFromTools) { CampaignBagRunes.ShowRuneTools(2); return; }
            if (current == CampaignGameScreen.QuantumHeroes || current == CampaignGameScreen.ItemSale || current == CampaignGameScreen.BagPotion || current == CampaignGameScreen.BagFragments) { CampaignBag.ShowBag(CampaignBag.selectedBagItem); return; }
            if (current == CampaignGameScreen.Enchanting) { CampaignEnchanting.LeaveEnchanting(); return; }
            if (CampaignArena.IsArenaScreen()) { CampaignArena.LeaveArenaScreen(); return; }
            if (current==CampaignGameScreen.HeroSheet || current==CampaignGameScreen.StoneSources) { CampaignHeroDetails.ReturnToCollection(); return; }
            if (current==CampaignGameScreen.Squad && CampaignHeroDetails.stageFromStoneSources==stage?.Id)
            {
                CampaignHeroDetails.stageFromStoneSources=0;
                CampaignHeroDetails.ShowStoneSources();
                return;
            }
            if (progress == null || current == CampaignGameScreen.Battle || current == CampaignGameScreen.Campaign) return;
            if (current==CampaignGameScreen.RankResult) { ShowEquipment(inspectingHero); return; }
            if (current==CampaignGameScreen.Crafting) { CampaignCrafting.LeaveCrafting(); return; }
            if (current==CampaignGameScreen.Potions)
            {
                if (CampaignPotions.potionsFromSkills) ShowSkills(inspectingHero); else ShowEquipment(inspectingHero);
                return;
            }
            if (current == CampaignGameScreen.EquipAll) { ShowEquipment(inspectingHero); return; }
            if (current == CampaignGameScreen.Result && !progress.CampaignMapStoryComponent.HasBookIntroduction && CampaignQuestsScreen.OpenEarnedReward()) return;
            CampaignNavigation.ReturnToMap();
        }
        internal void Continue()
        {
            if (current != CampaignGameScreen.Result || progress == null) return;
            if (progress.CampaignProgressCampaignChapterNotices.PendingChapterAnnouncement>0 && CampaignChapterNoticesComponent.ShowChapterAnnouncement(() => { current=CampaignGameScreen.Result; Continue(); })) return;
            if (CampaignItemSourceScreen.LeaveEquipmentSourceRoute()) return;
            if (progress.CampaignMapStoryComponent.HasBookIntroduction) ShowCampaign();
            else if (NeedsTutorialEquipment()) ShowEquipment(1);
            else if (CampaignQuestsScreen.OpenEarnedReward()) return;
            else if (stage != null && campaign.TryGetNextStage(stage.Id, out var next) && progress.IsUnlocked(next))
                ShowSquad(next.Id);
            else ShowCampaign();
        }

        internal bool NeedsTutorialEquipment()
        {
            var p = progress.Profile;
            return p.introductoryBattleWon && p.Hero(1) != null && p.Hero(1).rank == 1 && !p.Hero(1).equipment.Contains(102)
                && p.items.Any(i => i.id == 102 && i.count > 0);
        }
        internal void Retry()
        {
            if (current == CampaignGameScreen.PortalResult) { CampaignTimePortal.ShowPortalSquad(stage.Id); return; }
            if (current == CampaignGameScreen.BossRaidResult) { CampaignBossRaid.ShowBossRaidSquad(stage.Id); return; }
            if (current == CampaignGameScreen.TrialResult) { CampaignTrials.ShowTrialSquad(stage.Id); return; }
            if (current == CampaignGameScreen.GuardianResult) { CampaignGuardians.ShowGuardianSquad(stage.Id); return; }
            if (current == CampaignGameScreen.Result && progress != null && stage != null) ShowSquad(stage.Id);
        }
CampaignAudio campaignAudioComponent;
internal CampaignAudio CampaignAudio => campaignAudioComponent ??= new CampaignAudio(this);
CampaignBossRaid campaignBossRaidComponent;
internal CampaignBossRaid CampaignBossRaid => campaignBossRaidComponent ??= new CampaignBossRaid(this);
CampaignBagQuantum campaignBagQuantumComponent;
internal CampaignBagQuantum CampaignBagQuantum => campaignBagQuantumComponent ??= new CampaignBagQuantum(this);
CampaignWorkshop campaignWorkshopComponent;
internal CampaignWorkshop CampaignWorkshop => campaignWorkshopComponent ??= new CampaignWorkshop(this);
CampaignIntroQuests campaignIntroQuestsComponent;
internal CampaignIntroQuests CampaignIntroQuests => campaignIntroQuestsComponent ??= new CampaignIntroQuests(this);
CampaignCollection campaignCollectionComponent;
internal CampaignCollection CampaignCollection => campaignCollectionComponent ??= new CampaignCollection(this);
CampaignHeroDetails campaignHeroDetailsComponent;
internal CampaignHeroDetails CampaignHeroDetails => campaignHeroDetailsComponent ??= new CampaignHeroDetails(this);
CampaignTitans campaignTitansComponent;
internal CampaignTitans CampaignTitans => campaignTitansComponent ??= new CampaignTitans(this);
CampaignFirstEpisode campaignFirstEpisodeComponent;
internal CampaignFirstEpisode CampaignFirstEpisode => campaignFirstEpisodeComponent ??= new CampaignFirstEpisode(this);
CampaignArena campaignArenaComponent;
internal CampaignArena CampaignArena => campaignArenaComponent ??= new CampaignArena(this);
DungeonMarketScreen dungeonMarketScreenComponent;
internal DungeonMarketScreen DungeonMarketScreen => dungeonMarketScreenComponent ??= new DungeonMarketScreen(this);
CampaignTimePortal campaignTimePortalComponent;
internal CampaignTimePortal CampaignTimePortal => campaignTimePortalComponent ??= new CampaignTimePortal(this);
CampaignDungeonLeaderboard campaignDungeonLeaderboardComponent;
internal CampaignDungeonLeaderboard CampaignDungeonLeaderboard => campaignDungeonLeaderboardComponent ??= new CampaignDungeonLeaderboard(this);
CityMarketScreen cityMarketScreenComponent;
internal CityMarketScreen CityMarketScreen => cityMarketScreenComponent ??= new CityMarketScreen(this);
CampaignHiredParty campaignHiredPartyComponent;
internal CampaignHiredParty CampaignHiredParty => campaignHiredPartyComponent ??= new CampaignHiredParty(this);
CampaignItemSourceScreen campaignItemSourceScreenComponent;
internal CampaignItemSourceScreen CampaignItemSourceScreen => campaignItemSourceScreenComponent ??= new CampaignItemSourceScreen(this);
CampaignBagRelics campaignBagRelicsComponent;
internal CampaignBagRelics CampaignBagRelics => campaignBagRelicsComponent ??= new CampaignBagRelics(this);
CampaignRankResult campaignRankResultComponent;
internal CampaignRankResult CampaignRankResult => campaignRankResultComponent ??= new CampaignRankResult(this);
CampaignMercenarySelection campaignMercenarySelectionComponent;
internal CampaignMercenarySelection CampaignMercenarySelection => campaignMercenarySelectionComponent ??= new CampaignMercenarySelection(this);
CampaignTournamentHistory campaignTournamentHistoryComponent;
internal CampaignTournamentHistory CampaignTournamentHistory => campaignTournamentHistoryComponent ??= new CampaignTournamentHistory(this);
CampaignSkillDetails campaignSkillDetailsComponent;
internal CampaignSkillDetails CampaignSkillDetails => campaignSkillDetailsComponent ??= new CampaignSkillDetails(this);
CampaignBag campaignBagComponent;
internal CampaignBag CampaignBag => campaignBagComponent ??= new CampaignBag(this);
CampaignBagRunes campaignBagRunesComponent;
internal CampaignBagRunes CampaignBagRunes => campaignBagRunesComponent ??= new CampaignBagRunes(this);
CampaignActivitiesComponent campaignActivitiesComponentComponent;
internal CampaignActivitiesComponent CampaignActivitiesComponent => campaignActivitiesComponentComponent ??= new CampaignActivitiesComponent(this);
CampaignTrophyRoadScreen campaignTrophyRoadScreenComponent;
internal CampaignTrophyRoadScreen CampaignTrophyRoadScreen => campaignTrophyRoadScreenComponent ??= new CampaignTrophyRoadScreen(this);
CampaignNetworkSpaceport campaignNetworkSpaceportComponent;
internal CampaignNetworkSpaceport CampaignNetworkSpaceport => campaignNetworkSpaceportComponent ??= new CampaignNetworkSpaceport(this);
CampaignChapterNoticesComponent campaignChapterNoticesComponentComponent;
internal CampaignChapterNoticesComponent CampaignChapterNoticesComponent => campaignChapterNoticesComponentComponent ??= new CampaignChapterNoticesComponent(this);
CampaignNavigation campaignNavigationComponent;
internal CampaignNavigation CampaignNavigation => campaignNavigationComponent ??= new CampaignNavigation(this);
CampaignPetBuilding campaignPetBuildingComponent;
internal CampaignPetBuilding CampaignPetBuilding => campaignPetBuildingComponent ??= new CampaignPetBuilding(this);
CampaignHeroOverview campaignHeroOverviewComponent;
internal CampaignHeroOverview CampaignHeroOverview => campaignHeroOverviewComponent ??= new CampaignHeroOverview(this);
CampaignGuildEvents campaignGuildEventsComponent;
internal CampaignGuildEvents CampaignGuildEvents => campaignGuildEventsComponent ??= new CampaignGuildEvents(this);
CampaignQuestBattleDialogue campaignQuestBattleDialogueComponent;
internal CampaignQuestBattleDialogue CampaignQuestBattleDialogue => campaignQuestBattleDialogueComponent ??= new CampaignQuestBattleDialogue(this);
CampaignEnergyPurchase campaignEnergyPurchaseComponent;
internal CampaignEnergyPurchase CampaignEnergyPurchase => campaignEnergyPurchaseComponent ??= new CampaignEnergyPurchase(this);
CampaignArenaChests campaignArenaChestsComponent;
internal CampaignArenaChests CampaignArenaChests => campaignArenaChestsComponent ??= new CampaignArenaChests(this);
CampaignPotions campaignPotionsComponent;
internal CampaignPotions CampaignPotions => campaignPotionsComponent ??= new CampaignPotions(this);
CampaignEnchanting campaignEnchantingComponent;
internal CampaignEnchanting CampaignEnchanting => campaignEnchantingComponent ??= new CampaignEnchanting(this);
CampaignTrials campaignTrialsComponent;
internal CampaignTrials CampaignTrials => campaignTrialsComponent ??= new CampaignTrials(this);
CampaignLoginCalendar campaignLoginCalendarComponent;
internal CampaignLoginCalendar CampaignLoginCalendar => campaignLoginCalendarComponent ??= new CampaignLoginCalendar(this);
CampaignArenaNetwork campaignArenaNetworkComponent;
internal CampaignArenaNetwork CampaignArenaNetwork => campaignArenaNetworkComponent ??= new CampaignArenaNetwork(this);
CampaignQuestsScreen campaignQuestsScreenComponent;
internal CampaignQuestsScreen CampaignQuestsScreen => campaignQuestsScreenComponent ??= new CampaignQuestsScreen(this);
CampaignCrafting campaignCraftingComponent;
internal CampaignCrafting CampaignCrafting => campaignCraftingComponent ??= new CampaignCrafting(this);
CampaignFirstEpisodeBattle campaignFirstEpisodeBattleComponent;
internal CampaignFirstEpisodeBattle CampaignFirstEpisodeBattle => campaignFirstEpisodeBattleComponent ??= new CampaignFirstEpisodeBattle(this);
CampaignGuildHydra campaignGuildHydraComponent;
internal CampaignGuildHydra CampaignGuildHydra => campaignGuildHydraComponent ??= new CampaignGuildHydra(this);
CampaignHireMailbox campaignHireMailboxComponent;
internal CampaignHireMailbox CampaignHireMailbox => campaignHireMailboxComponent ??= new CampaignHireMailbox(this);
CampaignDungeon campaignDungeonComponent;
internal CampaignDungeon CampaignDungeon => campaignDungeonComponent ??= new CampaignDungeon(this);
CampaignGuardians campaignGuardiansComponent;
internal CampaignGuardians CampaignGuardians => campaignGuardiansComponent ??= new CampaignGuardians(this);
CampaignEquipmentBatch campaignEquipmentBatchComponent;
internal CampaignEquipmentBatch CampaignEquipmentBatch => campaignEquipmentBatchComponent ??= new CampaignEquipmentBatch(this);
CampaignTournament campaignTournamentComponent;
internal CampaignTournament CampaignTournament => campaignTournamentComponent ??= new CampaignTournament(this);
CampaignAutoBattleComponent campaignAutoBattleComponentComponent;
internal CampaignAutoBattleComponent CampaignAutoBattleComponent => campaignAutoBattleComponentComponent ??= new CampaignAutoBattleComponent(this);
CampaignEventNavigation campaignEventNavigationComponent;
internal CampaignEventNavigation CampaignEventNavigation => campaignEventNavigationComponent ??= new CampaignEventNavigation(this);
CampaignMapStory campaignMapStoryComponent;
internal CampaignMapStory CampaignMapStory => campaignMapStoryComponent ??= new CampaignMapStory(this);
CampaignWindowNavigation campaignWindowNavigationComponent;
internal CampaignWindowNavigation CampaignWindowNavigation => campaignWindowNavigationComponent ??= new CampaignWindowNavigation(this);
CampaignDefeat campaignDefeatComponent;
internal CampaignDefeat CampaignDefeat => campaignDefeatComponent ??= new CampaignDefeat(this);
CampaignBossViewComponent campaignBossViewComponentComponent;
internal CampaignBossViewComponent CampaignBossViewComponent => campaignBossViewComponentComponent ??= new CampaignBossViewComponent(this);
void LateUpdate() { CampaignAudio.LateUpdate(); }
void OnApplicationQuit() { CampaignAudio.OnApplicationQuit(); }
    }

    internal enum CampaignGameScreen { City, World, Campaign, Squad, Battle, Result, CampaignRaidReceipt, Equipment, Skills, Guilds, Collection, CollectionHero, HeroSheet, StoneSources, Quests, TeamReward, EquipAll, Potions, RankResult, Arena, ArenaSquad, ArenaTraining, ArenaOnline, ArenaResult, Crafting, Bag, ItemSale, RelicWindow, SkillDetails, TournamentReplay, EnergyPurchase, TournamentHistory, Activities, TimePortal, PortalSquad, PortalResult, BossRaid, BossRaidSquad, BossRaidResult, HydraHub, HydraSquad, HydraResult, HydraRanking, TrophyRoad, IntroQuests, ItemSources, AudioSettings, GuardianIsland, GuardianSquad, GuardianResult, CityMarket, TrialPortal, TrialSquad, TrialResult, ArenaMarket, ArenaLadder, ArenaChests, Pets, BossRaidChest, DailyChestLoot, Enchanting, Workshop, WorkshopLoot, LoginCalendar, BagPotion, Dungeon, DungeonGate, DungeonSquad, DungeonResult, DungeonChests, DungeonMarket, DungeonLeaders, TitanCollection, TitanCard, MapStory, SecretMission, SecretBook, CityMail, CityValor, Spaceport, ChapterNotice, SpaceportSquad, SpaceportResult, BagFragments, QuantumHeroes, QuantumExchange, HeroOverviewWindow }
}
