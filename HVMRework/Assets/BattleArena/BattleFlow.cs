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
    internal sealed class BattleFlow
    {

        readonly CampaignScene core;
        internal BattleFlow(CampaignScene core) => this.core = core;
        internal void StartBattle()
        {
            if (core.current == CampaignScreen.HydraSquad) { core.CampaignGuildHydra.BeginHydraFight(); return; }
            if (core.current == CampaignScreen.ArenaSquad) { core.CampaignArena.OpenArena(); return; }
            if (core.current == CampaignScreen.Battle || core.stage == null) return;
            try
            {
                var ticket = core.current switch {
                    CampaignScreen.DungeonSquad => core.progress.DungeonProgress.EnterDungeon(core.progress.Profile.DungeonProgressComponent.DungeonFloorNumber),
                    CampaignScreen.PortalSquad => core.progress.TimePortalProgress.EnterTimePortal(core.stage.Id),
                    CampaignScreen.BossRaidSquad => core.progress.BossRaidProgress.EnterBossRaid(core.stage.Id),
                    CampaignScreen.TrialSquad => core.progress.TrialPortalProgress.EnterTrial(core.stage.Id),
                    CampaignScreen.GuardianSquad => core.progress.GuardianIslandProgress.EnterGuardian(core.stage.Id),
                    _ => core.progress.Enter(core.stage, core.CampaignItemSourceScreen.SourceForAttempt(core.stage.Id))
                };
                if (ticket.Kind == StageAttemptKind.Campaign) core.CampaignItemSourceScreen.RestoreSourceRoute(ticket);
                if ((ticket.Kind == StageAttemptKind.TrialPortal || ticket.Kind == StageAttemptKind.TimePortal) && ticket.islandRulesVersion==0)
                    core.stage=Portals.IslandBattleCatalog.GetLegacyStage(ticket.stageId);
                core.CampaignHeroDetails.stageFromStoneSources=0;
                core.attemptToken = ticket.token;
                core.battle = core.CampaignHiredParty.LoadBattleParty(ticket);
                if (ticket.Kind == StageAttemptKind.Dungeon)
                    RestoreDungeonFighters();
                core.battle.EventRaised += OnBattleEvent;
                core.settling = false;
                core.message = "";
                core.current = CampaignScreen.Battle;
                core.analytics.Track("battle_started", new Dictionary<string, object> { ["stage"] = core.stage.Id, ["kind"] = ticket.Kind.ToString() });
                core.CampaignFirstEpisodeBattle.ResetEpisodePresentation();
                DrawBattle();
            }
            catch (Exception e) { core.CampaignFlow.ShowError(e); }
        }
        internal void RestoreDungeonFighters()
        {
            var profile = core.progress.Profile;
            var enemyHealth = profile.dungeon?.enemyHealth;
            if (enemyHealth != null && enemyHealth.Length > 0)
            {
                if (enemyHealth.Length != core.battle.Enemies.Count)
                    throw new InvalidDataException("Состав защитников этажа отличается от сохранённого.");
                for (int i = 0; i < enemyHealth.Length; i++)
                {
                    var enemy = core.battle.Enemies[i];
                    enemy.Health = Mathf.Clamp(enemyHealth[i], 0, enemy.MaxHealth);
                }
            }
            foreach (var hero in core.battle.Heroes)
            {
                hero.Health = hero.MaxHealth * Mathf.Clamp01(profile.DungeonProgressComponent.DungeonHeroHealthFraction(hero.UnitId));
                hero.Energy = Mathf.Clamp(profile.DungeonProgressComponent.DungeonHeroEnergy(hero.UnitId), 0, hero.MaxEnergy);
            }
        }
        internal void Update()
        {
            if (core.progress!=null) core.CampaignEventNavigation.UpdateCityEventWindows();
            if (core.progress!=null) core.CampaignLoginCalendar.UpdateLoginCalendarDay();
            if (core.progress!=null) core.CampaignMapStory.UpdateSecretMissionClock();
            if (core.current == CampaignScreen.Workshop) core.CampaignWorkshop.UpdateWorkshopClock();
            if (core.current == CampaignScreen.Pets) core.CampaignPetBuilding.UpdatePetTimers();
            if (core.current == CampaignScreen.TrialPortal && core.CampaignTrials.displayedTrialDay != core.progress.TrialPortalProgress.TrialDay) core.CampaignTrials.ShowTrialPortal();
            if (core.current == CampaignScreen.TimePortal && core.CampaignTimePortal.displayedPortalDay != core.progress.TimePortalProgress.PortalDay) core.CampaignTimePortal.ShowTimePortal();
            if (core.current == CampaignScreen.Quests && core.CampaignQuestsScreen.dailyQuestTab && core.progress.DailyQuestProgress.CurrentQuestDay != core.CampaignQuestsScreen.dailyJournalDay)
                core.CampaignQuestsScreen.ShowDailyQuests("");
            if (core.current == CampaignScreen.EnergyPurchase) core.CampaignEnergyPurchase.UpdateEnergyPurchaseClock();
            if (core.progress != null && core.current != CampaignScreen.Battle && Time.unscaledTime >= core.nextEnergyCheck)
            {
                core.nextEnergyCheck = Time.unscaledTime + 5f;
                if (core.progress.RefreshEnergy())
                {
                    if (core.current == CampaignScreen.City) core.CampaignNavigation.ShowCity();
                    else if (core.current == CampaignScreen.World) core.CampaignNavigation.ShowWorldMap();
                    else if (core.current == CampaignScreen.Campaign) core.CampaignFlow.ShowCampaign();
                    else if (core.current == CampaignScreen.Squad && core.CampaignFirstEpisode.episodeTeamVisible) core.CampaignFirstEpisode.DrawEpisodeSquad();
                    else if (core.current == CampaignScreen.Squad) core.SquadScreen.ShowSquad(core.stage.Id);
                    else if (core.current == CampaignScreen.BossRaid) core.CampaignBossRaid.ShowBossRaid();
                    else if (core.current == CampaignScreen.BossRaidSquad) core.CampaignBossRaid.ShowBossRaidSquad(core.stage.Id);
                    else if (core.current == CampaignScreen.TrialSquad) core.CampaignTrials.ShowTrialSquad(core.stage.Id);
                    else if (core.current == CampaignScreen.GuardianSquad) core.CampaignGuardians.ShowGuardianSquad(core.stage.Id);
                    else if (core.current == CampaignScreen.Equipment) core.HeroEquipmentScreen.ShowEquipment(core.inspectingHero);
                    else if (core.current == CampaignScreen.Skills) core.HeroSkillsScreen.ShowSkills(core.inspectingHero);
                }
            }
            if (core.CampaignArena.IsArenaScreen()) { core.CampaignArena.UpdateArena(); return; }
            if (core.current != CampaignScreen.Battle || core.battle == null) return;
            if(core.CampaignFirstEpisodeBattle.IsCampaignBattle && core.view.EpisodeBattlePart.EpisodeFrozen)
            {
                core.view.EpisodeModalPart.UpdateQuestStoryClock();
                return;
            }
            if (core.CampaignFirstEpisodeBattle.IsCampaignBattle && core.CampaignFirstEpisodeBattle.UpdateEpisodePresentation()) return;
            if (core.CampaignQuestBattleDialogue.HasPendingQuestDialogue) core.CampaignQuestBattleDialogue.TickUntilQuestDialogue(Time.deltaTime*core.CampaignFirstEpisodeBattle.episodeSpeed);
            else if (core.CampaignFirstEpisodeBattle.IsCampaignBattle) core.CampaignFirstEpisodeBattle.TickEpisodeBattle(Time.deltaTime*core.CampaignFirstEpisodeBattle.episodeSpeed);
            else core.battle.Tick(Time.deltaTime);
            if (core.CampaignFirstEpisodeBattle.IsCampaignBattle && (core.view.EpisodeBattlePart.EpisodeFrozen || core.CampaignFirstEpisodeBattle.travelSeconds > 0 || core.CampaignFirstEpisodeBattle.WaitForEpisodeResult())) return;
            if (core.battle.Status != BattleStatus.Running) { Conclude(); return; }
            if (Time.unscaledTime >= core.nextPaint) DrawBattle();
            else if (core.CampaignFirstEpisodeBattle.IsCampaignBattle) PositionBattleActors();
        }
        internal void UseUltimate(int id)
        {
            if (core.current == CampaignScreen.ArenaOnline || core.current == CampaignScreen.ArenaTraining) { core.CampaignArena.ArenaUltimate(id); return; }
            if (core.current != CampaignScreen.Battle || core.battle == null) return;
            if (core.CampaignQuestBattleDialogue.HasPendingQuestDialogue && core.battle.WaveNumber==3) return;
            if (core.CampaignFirstEpisodeBattle.IsCampaignBattle && (core.view.EpisodeBattlePart.EpisodeFrozen || core.CampaignFirstEpisodeBattle.travelSeconds > 0 || core.CampaignFirstEpisodeBattle.episodeVictorySeconds > 0)) return;
            core.battle.TryUseUltimate(id);
            if (core.battle.Status == BattleStatus.Running) DrawBattle();
            else if (!core.CampaignFirstEpisodeBattle.IsCampaignBattle || !core.CampaignFirstEpisodeBattle.WaitForEpisodeResult()) Conclude();
        }
        internal void OnBattleEvent(BattleEvent e)
        {
            core.CampaignAudio.audioPlayer.Observe(core.battle,e);
            if (core.CampaignFirstEpisodeBattle.IsCampaignBattle) core.CampaignFirstEpisodeBattle.ObserveEpisode(e);
            core.CampaignTrials.ShowTrialImpact(e);
            if (e.IsRecovery || e.IsLifeSteal)
            {
                if (e.IsWaveRecovery) core.waveGains.Add(e);
                else core.view.CampaignBattleView.ShowResourceGain(core.CampaignArena.IsAlly(e.Target),SideIndex(e.Target),e.Amount,e.Kind==BattleEventKind.Energy,e.IsLifeSteal);
                return;
            }
            if (e.Kind==BattleEventKind.Miss)
            {
                core.view.CampaignBattleView.ShowPhysicalMiss(core.CampaignArena.IsAlly(e.Target),SideIndex(e.Target));
                return;
            }
            if (e.IsPeriodic && e.Kind == BattleEventKind.Damage && e.Target != null)
            {
                core.view.CampaignBattleView.ShowPeriodicDamage(core.CampaignArena.IsAlly(e.Target), SideIndex(e.Target), e.Amount);
                return;
            }
            if (core.battle.CompanionPart.IsCampaignPet(e.Actor))
            {
                string name=Pets.PetCatalog.Load().Get(e.Actor.UnitId).Name;
                if (e.Kind==BattleEventKind.PetMineArmed) { core.message=name+" · мина на цели «"+e.Target.Name+"»"; core.nextPaint=0; }
                else if (e.Kind==BattleEventKind.PetMineExploded)
                {
                    core.message=name+" · взрыв мины";
                    core.view.CampaignBattleView.ShowPetMineBlast(core.CampaignArena.IsAlly(e.Target),SideIndex(e.Target));
                    core.nextPaint=0;
                }
                else if (e.Kind==BattleEventKind.PetVolleyLaunched)
                {
                    core.message=name+" · залп";
                    core.view.PetEffectsPart.ShowPetProjectile(e.Projectile,core.CampaignArena.IsAlly(e.Actor),core.CampaignArena.IsAlly(e.Target),SideIndex(e.Target));
                    core.nextPaint=0;
                }
                else if (e.Kind==BattleEventKind.PetVolleyImpact)
                {
                    core.view.PetEffectsPart.ShowPetVolleyImpact(core.CampaignArena.IsAlly(e.Target),SideIndex(e.Target));
                    core.nextPaint=0;
                }
                else if (e.Kind==BattleEventKind.PetPulse)
                {
                    core.message=name+" · кольцо замедления";
                    core.view.PetEffectsPart.ShowOctopusPulse(core.CampaignArena.IsAlly(e.Target),SideIndex(e.Target));
                    core.nextPaint=0;
                }
                else if (e.Kind==BattleEventKind.Damage) core.view.ProjectilesPart.ShowProjectileDamage(core.CampaignArena.IsAlly(e.Target),SideIndex(e.Target),e.Amount,e.IsCritical);
                return;
            }
            if (e.Kind == BattleEventKind.ProjectileLaunched)
            {
                core.view.ProjectilesPart.ShowProjectile(e.Projectile, core.CampaignArena.IsAlly(e.Actor), SideIndex(e.Actor), core.CampaignArena.IsAlly(e.Target), SideIndex(e.Target));
                return;
            }
            if (e.Kind == BattleEventKind.Ultimate && core.fighters.TryGetSkill(e.SkillId, out var skill))
                core.message = e.Actor.Name + " · " + skill.DisplayName;
            else if (e.Kind == BattleEventKind.WaveStarted && !core.battle.ArenaBattle.IsArena)
            {
                core.message = core.CampaignGuildHydra.fightingHydra == null ? "Волна " + core.battle.WaveNumber :
                    core.battle.WaveNumber > 1 ? "Гильдия заработала душу" : "";
                if (core.current == CampaignScreen.Battle && core.CampaignFirstEpisodeBattle.travelSeconds <= 0) DrawBattle();
                foreach (var gain in core.waveGains)
                    core.view.CampaignBattleView.ShowResourceGain(core.CampaignArena.IsAlly(gain.Target),SideIndex(gain.Target),gain.Amount,gain.Kind==BattleEventKind.Energy,false);
                core.waveGains.Clear();
            }
            if (e.Actor == null) return;
            if (e.Kind == BattleEventKind.SingleLinkContact)
            {
                core.view.MerlinBeamPart.ShowSingleLinkBeam(e.SkillId, core.CampaignArena.IsAlly(e.Actor), SideIndex(e.Actor), core.CampaignArena.IsAlly(e.Target), SideIndex(e.Target));
                return;
            }
            if (e.Kind == BattleEventKind.BatContact)
            {
                core.view.RavenPart.ShowNosferatuBats(core.CampaignArena.IsAlly(e.Target), SideIndex(e.Target));
                return;
            }
            if (e.Kind == BattleEventKind.Attack || e.Kind == BattleEventKind.Ultimate)
                core.view.CampaignBattleView.ShowAttackStarted(core.CampaignArena.IsAlly(e.Actor), SideIndex(e.Actor), e.SkillId, e.Actor.CastTime, e.Actor.AudioAction);
            if (core.CampaignFirstEpisodeBattle.IsCampaignBattle && e.Kind == BattleEventKind.Ultimate)
                core.view.ActorMotionPart.PlayEpisodeUltimate(core.CampaignArena.IsAlly(e.Actor), SideIndex(e.Actor), e.SkillId);
            if (e.Kind == BattleEventKind.Stun && e.Target != null)
                core.view.CampaignBattleView.ShowCastInterrupted(core.CampaignArena.IsAlly(e.Target), SideIndex(e.Target));
            if (e.Kind == BattleEventKind.Energy && e.Target != null)
            {
                core.view.CampaignBattleView.ShowEnergyChange(core.CampaignArena.IsAlly(e.Target),SideIndex(e.Target),e.Amount);
                return;
            }
            bool heal = e.Kind == BattleEventKind.Heal;
            bool ultimate = e.Kind == BattleEventKind.Ultimate;
            if (!heal && !ultimate && e.Kind != BattleEventKind.Damage) return;
            var target = e.Target ?? e.Actor;
            int actorIndex = SideIndex(e.Actor);
            int targetIndex = SideIndex(target);
            if (e.Kind == BattleEventKind.Damage && (e.SkillId == 42 || e.SkillId == 43))
                core.view.RavenPart.ShowRavenImpact(e.SkillId, core.CampaignArena.IsAlly(target), targetIndex);
            if (e.BeamOrigin != null)
                core.view.MerlinBeamPart.ShowMerlinBeam(core.CampaignArena.IsAlly(e.BeamOrigin), SideIndex(e.BeamOrigin), core.CampaignArena.IsAlly(target), targetIndex, e.Amount, e.IsCritical);
            else if (!ultimate && core.battle.SingleLinkSpellsPart.UsesSingleLinkSpells && global::BattleArena.Combat.SingleLinkSpellsPart.IsSingleLinkSpell(e.SkillId) && core.view.MerlinBeamPart.HasSingleLinkBeam(e.SkillId))
                core.view.MerlinBeamPart.ShowSingleLinkAmount(core.CampaignArena.IsAlly(target), targetIndex, e.Amount, heal, e.IsCritical);
            else if (e.Kind == BattleEventKind.Damage && (e.Projectile != null || e.SkillId == 5472 || e.SkillId == 102 ||
                e.SkillId == 7002 && core.battle.NosferatuPart.UsesNosferatuBats))
                core.view.ProjectilesPart.ShowProjectileDamage(core.CampaignArena.IsAlly(target), targetIndex, e.Amount, e.IsCritical);
            else if (actorIndex >= 0 && targetIndex >= 0)
                core.view.CampaignBattleView.ShowCombatAction(core.CampaignArena.IsAlly(e.Actor), actorIndex, core.CampaignArena.IsAlly(target), targetIndex,
                    e.Amount, heal, ultimate, e.IsCritical);
        }
        internal int SideIndex(BattleFighter unit)
        {
            var side = unit.IsEnemy ? core.battle.Enemies : core.battle.Heroes;
            for (int i = 0; i < side.Count; i++) if (side[i] == unit) return i;
            return -1;
        }
        internal CombatCard Card(BattleFighter f)
        {
            string ultimate = "";
            if (core.CampaignArena.IsAlly(f) && core.fighters.TryGetSkill(f.UltimateSkillId, out var ability)) ultimate = ability.DisplayName;
            var manual=core.CampaignFirstEpisodeBattle.IsCampaignBattle && !f.IsEnemy
                ? f.Definition.AssignedSkills.FirstOrDefault(a=>a.SkillId==f.UltimateSkillId) : null;
            bool hired=!f.IsEnemy && !f.IsSummon && core.progress.Profile.attempt?.HasHiredHero==true &&
                core.progress.Profile.attempt.campaignHire.hero.unitId==f.UnitId;
            bool own=!f.IsEnemy && !f.IsSummon && !hired;
            return new CombatCard { Id = f.UnitId, Name = f.Name, Portrait=own?core.CampaignCollection.OwnedHeroPortrait(f.UnitId):core.HeroCards.Portrait(f.UnitId),
                StarterCostume=own && core.CampaignCollection.UsesStarterAppearance(f.UnitId),Hired=hired,
                Level=f.Level, Stars=f.Stars, FormationOrder=core.CampaignFirstEpisodeBattle.IsFirstEpisodeBattle ? f.UnitId switch
                {2=>0,45=>1,1=>2,_=>3+(int)f.Definition.UnitFields.Number("position")}
                    : (int)f.Definition.UnitFields.Number("position"),
                SkillIcon=manual!=null ? core.CampaignSkillDetails.AssignedSkillIcon(manual) : null,
                Stunned = f.IsAlive && f.StunRemaining > 0,
                MovementStatus = !f.IsAlive ? null : f.PetRootUntil>core.battle.ArenaBattle.CurrentTick ? "Обездвижен" :
                    f.BattleSessionOctopus.OctopusMovementFactor<1 ? "Замедлен" : null,
                VisualScale = f.VisualScale, FigureForm = f.FigureForm, SummonInstance = f.IsSummon ? f.Slot : 0,
                SummonerIndex = f.IsSummon ? SideIndex(f.Summoner) : -1,
                Health = (float)f.Health, MaxHealth = (float)f.MaxHealth, Energy = (float)f.Energy,
                MaxEnergy = (float)f.MaxEnergy, CanUltimate = core.current != CampaignScreen.TournamentReplay && f.CanUseUltimate, UltimateName = ultimate };
        }
        internal CombatPetCard BattlePetCard(bool rightSide)
        {
            var actor=core.battle.CompanionPart.PetActor(rightSide);
            if (actor==null) return null;
            var target=core.battle.CompanionPart.PetTarget(rightSide);
            var definition=Pets.PetCatalog.Load().Get(actor.UnitId);
            string status;
            if (CampaignPetLoadout.SupportsTaggedAura(actor.UnitId))
            {
                int skillId=core.battle.CompanionPart.PetAuraSkillId(rightSide);
                status=skillId>0 && core.fighters.TryGetSkill(skillId,out var aura)
                    ? Collection.HeroSkillDetails.PetAuraStatus(aura,core.battle.CompanionPart.PetAuraStrength(rightSide))
                    : "Аура с ранга "+definition.SkillUnlockRanks[3];
            }
            else
            {
                string countdown=actor.UnitId==5104 ? "До залпа " : actor.UnitId==5105 ? "До кольца " :
                    target==null ? "До выстрела " : "До взрыва ";
                status=countdown+core.battle.CompanionPart.PetRemainingSeconds(rightSide)+" с";
            }
            return new CombatPetCard {Id=actor.UnitId,Tick=core.battle.ArenaBattle.CurrentTick,LastCastTick=core.battle.CompanionPart.PetLastCastTick(rightSide),
                Name=definition.Name,Portrait=core.HeroCards.Portrait(actor.UnitId),Clock=status,
                TargetIndex=target==null ? -1 : SideIndex(target),TargetAllied=target!=null && core.CampaignArena.IsAlly(target)};
        }
        internal void DrawBattle()
        {
            core.nextPaint = Time.unscaledTime + 0.10f;
            core.view.CampaignBattleView.ShowBattle(new BattlePage { StageName = core.stage.DisplayName, Wave = core.battle.WaveNumber,
                CampaignHud = core.CampaignFirstEpisodeBattle.IsCampaignBattle, FirstEpisode = core.CampaignFirstEpisodeBattle.IsFirstEpisodeBattle,
                Introductory = core.CampaignFirstEpisodeBattle.IsFirstEpisodeBattle && !core.progress.Profile.introductoryBattleWon,
                EarnedGold = core.CampaignFirstEpisodeBattle.episodeGold, EarnedLoot = core.CampaignFirstEpisodeBattle.episodeLoot,
                AllyPet=BattlePetCard(false),
                WaveCount = core.battle.WaveCount, TimeRemaining = (float)(core.battle.RemainingSeconds ?? -1),
                WaveCaption = core.CampaignGuildHydra.fightingHydra == null ? core.battle.TrialsPart.TrialWaveCaption : "Гидра · уровень " + core.battle.WaveNumber,
                Score = core.CampaignGuildHydra.fightingHydra == null ? null : "Души: " + (core.battle.WaveNumber - 1),
                BossHealth = core.CampaignGuildHydra.fightingHydra == null ? null : $"{Math.Ceiling(core.battle.Enemies[0].Health):N0} / {core.battle.Enemies[0].MaxHealth:N0} HP",
                BackgroundKey = core.stage.Waves[core.battle.WaveNumber - 1].Background, Message = core.message,
                Allies = core.battle.Heroes.Select(Card).ToArray(), Enemies = core.battle.Enemies.Select(Card).ToArray() });
            if (core.CampaignFirstEpisodeBattle.IsCampaignBattle) core.view.EpisodeBattlePart.EpisodeSettings(core.CampaignFirstEpisodeBattle.episodeSpeed,core.battle.AutoPartyUltimates,core.CampaignFirstEpisodeBattle.episodeMuted);
            PositionBattleActors();
        }
        internal void PositionBattleActors()
        {
            for (int i = 0; i < core.battle.Heroes.Count; i++)
                core.view.CampaignBattleView.SetCombatPosition(true, i, core.battle.Heroes[i].PositionX, core.battle.Heroes[i].PositionY,core.battle.Heroes[i].KnockbackLift);
            for (int i = 0; i < core.battle.Enemies.Count; i++)
                core.view.CampaignBattleView.SetCombatPosition(false, i, core.battle.Enemies[i].PositionX, core.battle.Enemies[i].PositionY,core.battle.Enemies[i].KnockbackLift);
        }
        internal void Conclude()
        {
            if (core.settling) return;
            core.settling = true;
            core.battle.EventRaised -= OnBattleEvent;
            bool won = core.battle.Status == BattleStatus.Victory;
            core.analytics.Track("battle_finished", new Dictionary<string, object> { ["stage"] = core.stage?.Id ?? 0, ["won"] = won });
            try
            {
                if (core.CampaignGuildHydra.fightingHydra != null) { core.CampaignGuildHydra.ConcludeHydraFight(); return; }
                if (core.progress.Profile.attempt?.Kind == StageAttemptKind.Dungeon) { core.CampaignDungeon.ConcludeDungeon(won); return; }
                if (core.progress.Profile.attempt?.Kind == StageAttemptKind.TimePortal) { core.CampaignTimePortal.ConcludeTimePortal(won); return; }
                if (core.progress.Profile.attempt?.IsBossRaid == true) { core.CampaignBossRaid.ConcludeBossRaid(won); return; }
                if (core.progress.Profile.attempt?.Kind == StageAttemptKind.TrialPortal) { core.CampaignTrials.ConcludeTrial(won); return; }
                if (core.progress.Profile.attempt?.Kind == StageAttemptKind.GuardianIsland) { core.CampaignGuardians.ConcludeGuardian(won); return; }
                int surviving = core.battle.Heroes.Count(f => !f.IsSummon && f.IsAlive);
                var award = core.progress.Finish(core.stage, core.attemptToken, won, surviving);
                if (won) core.analytics.Track("stage_completed", new Dictionary<string, object> { ["stage"] = core.stage.Id });
                foreach (var achievement in ProgressAchievements.Earned(core.progress.Profile)) core.platform.UnlockAchievement(achievement);
                if (won && core.rewardSound) core.sound.PlayOneShot(core.rewardSound, .5f);
                core.current = CampaignScreen.Result;
                core.CampaignFirstEpisode.ShowCampaignStageResult(award,won);
            }
            catch (Exception e) { core.CampaignFlow.ShowError(e); }
        }
    }
}
