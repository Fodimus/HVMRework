using System;
using System.Linq;
using BattleArena.Arena.Training;
using BattleArena.Combat;
using BattleArena.Online;
using BattleArena.Presentation;
using BattleArena.Progression;
using UnityEngine;
using Cysharp.Threading.Tasks;

namespace BattleArena
{
    internal sealed class CampaignArena
    {

        readonly CampaignScene core;
        internal CampaignArena(CampaignScene core) => this.core = core;
        internal LocalGuildClient onlineClient;
        internal LocalGuildClient OnlineClient => onlineClient ??= new LocalGuildClient(core.profileLocation.Directory, core.serviceConnection);
        internal GuestIdentity arenaGuest;
        internal NetworkArenaHistory arenaHistory;
        internal ArenaTrainingOpponent trainingOpponent;
        internal bool trainingSquad;
        internal int arenaSquadRole;
        internal string arenaNotice = "", lastFinishedMatch;
        internal int arenaGeneration, arenaSeat, queuedUltimate;
        internal bool arenaBusy, arenaWaiting, surrenderAsked, surrenderSent, arenaAutomatic;
        internal float nextArenaPoll;
        internal NetworkArenaMatch match;

        internal void BindArena()
        {
            core.view.ArenaView.ArenaRequested += () => { core.CampaignTournament.tournamentOpen = false; OpenArena(); };
            core.view.TournamentView.TournamentRequested += () => { core.CampaignTournament.tournamentOpen = true; OpenArena(); };
            core.view.TournamentView.TournamentClaim += core.CampaignTournament.ClaimTournamentTickets;
            core.view.TournamentView.TournamentReplay += row => core.CampaignArenaNetwork.RunArenaRequest(() => core.CampaignTournament.ReplayTournamentRound(row)).Forget();
            core.CampaignTournamentHistory.BindTournamentHistory();
            core.view.ArenaView.ArenaReturn += core.CampaignTournamentHistory.ReturnToArenaTable;
            core.view.ArenaView.ArenaTrain += () => OpenArenaSquad(true);
            core.view.ArenaView.ArenaEdit += () => OpenArenaSquad(false);
            core.view.ArenaView.ArenaQueue += () => core.CampaignArenaNetwork.RunArenaRequest(() => core.CampaignArenaNetwork.JoinQueue(true)).Forget();
            core.view.ArenaView.ArenaUnratedQueue += () => core.CampaignArenaNetwork.RunArenaRequest(() => core.CampaignArenaNetwork.JoinQueue(false)).Forget();
            core.view.ArenaView.ArenaCancel += core.CampaignArenaNetwork.RequestArenaQueueCancellation;
            core.view.ArenaView.ArenaRegister += name => core.CampaignArenaNetwork.RunArenaRequest(() => core.CampaignArenaNetwork.RegisterArenaGuest(name)).Forget();
            core.view.ArenaView.ArenaRefresh += OpenArena;
            core.view.ArenaView.ArenaPrevious += () => core.CampaignArenaNetwork.RunArenaRequest(core.CampaignArenaNetwork.ReopenArenaResult).Forget();
            core.view.ArenaView.ArenaForfeit += RequestSurrender;
            core.view.ArenaBattleHud.ArenaAutoRequested += () =>
            {
                if(core.current!=CampaignScreen.ArenaTraining && core.current!=CampaignScreen.ArenaOnline) return;
                arenaAutomatic=!arenaAutomatic;
                DrawArenaBattle();
            };
            core.view.ArenaChestView.ArenaChestSlotRequested += core.CampaignArenaChests.OpenArenaChestSlot;
            core.view.ArenaChestView.ArenaChestAutoRequested += core.CampaignArenaChests.ToggleArenaChestAuto;
            core.view.ArenaView.ArenaSoulChestRequested += ()=>core.CampaignArenaChests.OpenArenaChests(true);
            core.view.ArenaView.ArenaMarketRequested += () => core.CityMarketScreen.OpenArenaMarket(arenaHistory?.self?.league ?? 0);
            core.view.ArenaView.ArenaLadderRequested += () =>
            {
                core.current=CampaignScreen.ArenaLadder;
                core.view.ArenaView.ShowArenaLadder(arenaHistory,core.CampaignFlow.ProfileText());
            };
        }

        internal bool IsArenaScreen() => core.current == CampaignScreen.Arena || core.current == CampaignScreen.ArenaSquad ||
            core.current == CampaignScreen.ArenaOnline || core.current == CampaignScreen.ArenaTraining || core.current == CampaignScreen.ArenaResult ||
            core.current == CampaignScreen.TournamentReplay || core.current == CampaignScreen.TournamentHistory;
        internal bool IsAlly(BattleFighter f) => (core.current == CampaignScreen.ArenaOnline || core.current == CampaignScreen.TournamentReplay) && arenaSeat == 1 ? f.IsEnemy : !f.IsEnemy;

        internal void OpenArena()
        {
            arenaGeneration++;
            trainingSquad=false;
            if (core.battle != null) core.battle.EventRaised -= core.BattleFlow.OnBattleEvent;
            core.battle = null;
            core.current = CampaignScreen.Arena;
            match = null;
            arenaBusy = arenaWaiting = surrenderAsked = surrenderSent = false;
            core.CampaignArenaNetwork.arenaCancelPending=core.CampaignArenaNetwork.arenaRevealingMatch=false;
            arenaNotice = "";
            core.CampaignTournament.cup = null;
            core.CampaignTournamentHistory.historyIds = null;
            core.CampaignTournamentHistory.historyCup = null;
            core.CampaignTournament.replayRound = null;
            arenaGuest = null;
            arenaHistory = null;
            core.CampaignArenaChests.leagueChestState = null;
            DrawArenaHub();
            if ((core.CampaignTournament.tournamentOpen ? core.CampaignTournament.TournamentUnlocked : core.progress.ArenaTrainingProgress.GetArenaTraining().Completed) && OnlineClient.HasIdentity)
                core.CampaignArenaNetwork.RunArenaRequest(core.CampaignArenaNetwork.RefreshArena).Forget();
        }

        internal FighterCard ArenaCard(int id,int level)
        {
            if (!core.fighters.TryGetFighter(id,out var f)) throw new InvalidOperationException($"В каталоге нет бойца {id}.");
            return new FighterCard { Id=id, Name=f.DisplayName, Portrait=core.HeroCards.Portrait(id), Detail="Ур. "+level };
        }

        internal void DrawArenaHub()
        {
            if (core.CampaignTournament.tournamentOpen) { core.CampaignTournament.DrawTournament(); return; }
            if(arenaWaiting)
            {
                core.view.ArenaMatchSearchView.ShowArenaMatchSearch(core.CampaignArenaNetwork.ArenaSearchSelf(),core.CampaignArenaNetwork.arenaSearchUnrated);
                return;
            }
            var state=core.progress.ArenaTrainingProgress.GetArenaTraining();
            core.view.ArenaMapView.ShowArena(state,
                core.progress.Profile.team.Select(id=>ArenaCard(id,core.progress.Profile.Hero(id).level)).ToArray(),
                arenaGuest?.displayName,onlineClient?.HasIdentity==true,arenaWaiting,arenaBusy,arenaNotice,lastFinishedMatch!=null,
                arenaHistory,core.progress.Profile.arenaCoins,core.CampaignArenaChests.leagueChestState,core.CampaignArenaChests.LeagueChestNow);
        }

        internal void OpenArenaSquad(bool train)
        {
            trainingSquad=train;
            arenaSquadRole=0;
            ShowArenaSquad();
        }

        internal void ShowArenaSquad()
        {
            core.current=CampaignScreen.ArenaSquad;
            var p=core.progress.Profile;
            if (!core.CampaignTournament.tournamentOpen)
            {
                var squad=p.team??Array.Empty<int>();
                var candidates=p.heroes.OrderBy(h=>core.CampaignFirstEpisode.EpisodeOrder(h.unitId)).Select(core.CampaignFirstEpisode.EpisodeHero).ToArray();
                core.view.FirstEpisodePart.ShowEpisodeSquad(candidates,squad,arenaSquadRole,-1,core.progress.AssignmentsProgress.PetAssignmentPower(squad).ToString(),
                    squad.Length>0,core.SquadScreen.Toggle,role=>{arenaSquadRole=role;ShowArenaSquad();},
                    ()=>{if(trainingSquad)StartTraining();else OpenArena();},OpenArena,OpenArena);
                return;
            }
            var roster=core.HeroCards.RosterCards(0);
            int[] selected = core.CampaignTournament.tournamentOpen ? core.progress.TournamentProgress.GetTournamentTeam() : p.team;
            if (core.CampaignTournament.tournamentOpen) roster = roster.Where(h => p.Hero(h.Id).level >= Tournaments.LocalCupRules.MinimumHeroLevel).ToArray();
            foreach(var h in roster) h.Selected=selected.Contains(h.Id);
            core.view.CampaignMenuView.ShowSquad(new SquadPage {StageName=core.CampaignTournament.tournamentOpen ? $"Турнирный отряд · герои от {Tournaments.LocalCupRules.MinimumHeroLevel} уровня" : "Отряд арены",Profile=core.CampaignFlow.ProfileText(),Fighters=roster,
                Capacity=5,CanFight=selected.Length>0,ConfirmText="Сохранить состав"});
        }

        internal ArenaPetBond PetBondFor(int heroId) => core.progress.Profile.PlayerJourneyPetProgress.BattlePetBond(heroId);

        internal NetworkArenaHero[] Snapshot(int[] ids) => ids.Select(id => NetworkArenaHero.FromProfile(core.progress.Profile.Hero(id), PetBondFor(id))).ToArray();

        internal void StartTraining()
        {
            try
            {
                var state=core.progress.ArenaTrainingProgress.GetArenaTraining();
                trainingOpponent=state.PendingOpponent ?? state.NextOpponent;
                if(trainingOpponent==null) { OpenArena(); return; }
                StartOfflineDuel(core.progress.ArenaTrainingProgress.EnterArenaTraining(trainingOpponent.Id),trainingOpponent);
            }
            catch(Exception e) { core.CampaignFlow.ShowError(e); }
        }

        internal void StartOfflineDuel(StageAttempt ticket,ArenaTrainingOpponent opponent)
        {
            core.attemptToken=ticket.token;
            trainingOpponent=opponent;
            var camp=ArenaTrainingCatalog.Load();
            var us=new ArenaParty { Members=Snapshot(ticket.team).Select(h=>h.ToMember()).ToArray(),
                Companion=NetworkArenaCompanion.FromLoadout(core.progress.Profile.PlayerJourneyPetProgress.SelectedCampaignPet())?.ToLoadout() };
            var them=new ArenaParty { IsBot=true, Members=opponent.Heroes.Select(h=>new ArenaMember {
                UnitId=h.UnitId, Level=h.Level, Stars=h.Stars, Rank=h.Rank }).ToArray() };
            core.battle=global::BattleArena.Combat.ArenaBattle.CreateArena(core.fighters,us,them,Convert.ToUInt32(ticket.token.Substring(0,8),16),
                camp.TimeoutSeconds,camp.LeagueHpMultiplier);
            core.battle.EventRaised+=core.BattleFlow.OnBattleEvent;
            core.current=CampaignScreen.ArenaTraining;
            arenaSeat=0;
            surrenderAsked=false;
            core.message="";
            DrawArenaBattle();
        }

        internal void EndTraining(bool surrendered)
        {
            bool won=!surrendered && core.battle.ArenaBattle.ArenaResult==ArenaBattleResult.LeftVictory;
            bool draw=!surrendered && core.battle.ArenaBattle.ArenaResult==ArenaBattleResult.Draw;
            try
            {
                if(core.progress.Profile.attempt?.Kind==StageAttemptKind.SpaceportPractice) { core.CampaignEventNavigation.FinishSpaceportPractice(won,draw); return; }
                if(core.progress.Profile.attempt?.Kind==StageAttemptKind.SpaceportNetwork) { core.CampaignNetworkSpaceport.FinishNetworkPort(won);return; }
                var receipt=core.progress.ArenaTrainingProgress.FinishArenaTraining(core.attemptToken,won);
                core.battle.EventRaised-=core.BattleFlow.OnBattleEvent;
                core.current=CampaignScreen.ArenaResult;
                var state=core.progress.ArenaTrainingProgress.GetArenaTraining();
                string details=$"Победы в лагере   {receipt.Wins} / {state.RequiredWins}";
                if(receipt.Completed) details+="\nОткрыт поиск соперников.";
                core.view.ArenaView.ShowArenaOutcome(trainingOpponent.DisplayName,won?"Победа":draw?"Ничья":"Поражение",details,false,
                    core.progress.Profile.team.Select(id=>ArenaCard(id,core.progress.Profile.Hero(id).level)).ToArray(),
                    trainingOpponent.Heroes.Select(h=>ArenaCard(h.UnitId,h.Level)).ToArray(),arenaGuest?.displayName);
            }
            catch(Exception e) { core.CampaignFlow.ShowError(e); }
        }

        internal void LeaveArenaScreen()
        {
            if(core.current==CampaignScreen.Arena && !core.CampaignTournament.tournamentOpen && (arenaWaiting || core.CampaignArenaNetwork.arenaRevealingMatch))
            {
                if(arenaWaiting && !core.CampaignArenaNetwork.arenaRevealingMatch) core.CampaignArenaNetwork.RequestArenaQueueCancellation();
                return;
            }
            if(core.current==CampaignScreen.Arena && core.view.ArenaMapView.CloseArenaLeagueCard()) return;
            if(core.current==CampaignScreen.ArenaOnline || core.current==CampaignScreen.ArenaTraining) { RequestSurrender(); return; }
            if(core.current==CampaignScreen.ArenaSquad || core.current==CampaignScreen.ArenaResult || core.current==CampaignScreen.TournamentReplay || core.current==CampaignScreen.TournamentHistory)
            { core.CampaignTournamentHistory.ReturnToArenaTable(); return; }
            arenaGeneration++;
            arenaBusy=false;
            core.CampaignNavigation.ReturnToMap();
        }

        internal void RequestSurrender()
        {
            if(core.current!=CampaignScreen.ArenaTraining && core.current!=CampaignScreen.ArenaOnline) return;
            if(!surrenderAsked) { surrenderAsked=true; DrawArenaBattle(); return; }
            if(core.current==CampaignScreen.ArenaTraining) { EndTraining(true); return; }
            surrenderSent=true;
            nextArenaPoll=0;
        }

        internal void ArenaUltimate(int id)
        {
            if(core.battle==null || core.battle.ArenaBattle.ArenaResult!=ArenaBattleResult.Running) return;
            surrenderAsked=false;
            if(core.current==CampaignScreen.ArenaTraining) core.CampaignNetworkSpaceport.QueueLocalDuelUltimate(id);
            else queuedUltimate=id;
            DrawArenaBattle();
        }

        internal void DrawArenaBattle()
        {
            bool online=core.current==CampaignScreen.ArenaOnline || core.current==CampaignScreen.TournamentReplay;
            bool mirrored=online && arenaSeat==1;
            var ours=mirrored?core.battle.Enemies:core.battle.Heroes;
            var theirs=mirrored?core.battle.Heroes:core.battle.Enemies;
            string note=core.message;
            if(surrenderAsked) note="Нажмите «Сдаться» ещё раз для подтверждения.";
            else if(online && !string.IsNullOrEmpty(arenaNotice)) note=arenaNotice;
            else if(online && queuedUltimate!=0 && core.fighters.TryGetFighter(queuedUltimate,out var selected))
                note=selected.DisplayName+" · способность выбрана на следующий ход";
            string offlineTitle=core.progress.Profile.attempt?.Kind==StageAttemptKind.SpaceportPractice ?
                "Космопорт · тренировочный бой · сектор "+core.progress.Profile.attempt.portSector : "Тренировочный лагерь";
            if(core.progress.Profile.attempt?.Kind==StageAttemptKind.SpaceportNetwork)
                offlineTitle="Космопорт · сетевая экспедиция · сектор "+core.progress.Profile.attempt.portSector;
            core.view.CampaignBattleView.ShowBattle(new BattlePage { StageName=online?(core.CampaignTournament.tournamentOpen ? (core.CampaignTournament.replayRound != null ? $"Повтор · этап {core.CampaignTournament.replayRound.phase}" : $"Турнир · этап {core.CampaignTournament.cup.phase} из {Tournaments.LocalCupRules.Rounds}") : "Арена · "+match.players[arenaSeat].displayName):offlineTitle,
                Replay=core.current==CampaignScreen.TournamentReplay,
                AllyPet=core.BattleFlow.BattlePetCard(mirrored),EnemyPet=core.BattleFlow.BattlePetCard(!mirrored),
                ArenaAlly=online?match.players[arenaSeat].displayName:arenaGuest?.displayName??"Ваш отряд",
                ArenaAllyCard=online?core.CampaignArenaNetwork.arenaAllyCard:null,ArenaOpponentCard=online?core.CampaignArenaNetwork.arenaOpponentCard:null,
                ArenaAllyLevel=core.progress.Profile.teamLevel, ArenaEnemyLevel=online?0:trainingOpponent.TeamLevel,
                ArenaEnemyAvatar=!online && core.fighters.TryGetFighter(trainingOpponent.AvatarKey,out var avatar)?core.HeroCards.Portrait(avatar.UnitId):null,
                ArenaOpponent=online?match.players[1-arenaSeat].displayName:trainingOpponent.DisplayName,
                ArenaAutomatic=arenaAutomatic,
                Wave=1,WaveCount=1, BackgroundKey="bg_arena_0", TimeRemaining=(float)(core.battle.RemainingSeconds ?? -1),
                Message=note, Allies=ours.Select(core.BattleFlow.Card).ToArray(), Enemies=theirs.Select(core.BattleFlow.Card).ToArray() });
            for(int i=0;i<ours.Count;i++) core.view.CampaignBattleView.SetCombatPosition(true,i,ours[i].PositionX*(mirrored?-1:1),ours[i].PositionY,ours[i].KnockbackLift);
            for(int i=0;i<theirs.Count;i++) core.view.CampaignBattleView.SetCombatPosition(false,i,theirs[i].PositionX*(mirrored?-1:1),theirs[i].PositionY,theirs[i].KnockbackLift);
            core.nextPaint=Time.unscaledTime+.1f;
        }

        internal void UpdateArena()
        {
            if(core.current == CampaignScreen.TournamentReplay) { core.CampaignTournament.UpdateTournamentReplay(); return; }
            if(core.current==CampaignScreen.ArenaTraining)
            {
                if(arenaAutomatic)
                    foreach(var hero in core.battle.Heroes)
                        if(!hero.IsSummon && hero.CanUseUltimate) core.CampaignNetworkSpaceport.QueueLocalDuelUltimate(hero.UnitId);
                core.battle.Tick(Time.deltaTime);
                if(core.battle.ArenaBattle.ArenaResult!=ArenaBattleResult.Running) { EndTraining(false); return; }
                if(Time.unscaledTime>=core.nextPaint) DrawArenaBattle();
            }
            else if(core.current==CampaignScreen.ArenaOnline)
            {
                core.CampaignArenaNetwork.AnimateConfirmedBattle();
                if(!arenaBusy && Time.unscaledTime>=nextArenaPoll) core.CampaignArenaNetwork.RunArenaRequest(core.CampaignArenaNetwork.PollMatch,false).Forget();
                if(core.current==CampaignScreen.ArenaOnline && Time.unscaledTime>=core.nextPaint) DrawArenaBattle();
            }
            else if(core.current==CampaignScreen.Arena && arenaWaiting && !arenaBusy && (core.CampaignArenaNetwork.arenaCancelPending || Time.unscaledTime>=nextArenaPoll))
            {
                if(core.CampaignArenaNetwork.arenaCancelPending)
                {
                    core.CampaignArenaNetwork.arenaCancelPending=false;
                    core.CampaignArenaNetwork.RunArenaRequest(core.CampaignArenaNetwork.CancelQueue,false).Forget();
                }
                else core.CampaignArenaNetwork.RunArenaRequest(core.CampaignArenaNetwork.RefreshQueue,false).Forget();
            }
            else if(core.current==CampaignScreen.Arena && !arenaWaiting && !core.CampaignTournament.tournamentOpen && core.CampaignArenaChests.leagueChestState!=null &&
                Time.unscaledTime>=core.CampaignArenaChests.nextSoulRefresh)
            {
                long now=core.CampaignArenaChests.LeagueChestNow;
                var souls=core.CampaignArenaChests.leagueChestState.souls;
                bool refill=souls?.nextAtUnixSeconds>0 && now>=souls.nextAtUnixSeconds;
                bool dockChanged=core.view.ArenaChestView.UpdateChestDock(core.CampaignArenaChests.leagueChestState,now);
                if(souls!=null) core.view.ArenaMapView.UpdateArenaSoulDock(souls,now);
                bool autoClaim=core.CampaignArenaChests.leagueChestState.autoEnabled && core.CampaignArenaChests.leagueChestState.chests?.Any(c=>c!=null &&
                    c.startedAtUnixSeconds>0 && now>=c.readyAtUnixSeconds)==true;
                core.CampaignArenaChests.nextSoulRefresh=Time.unscaledTime+(refill || autoClaim?3f:.25f);
                if ((refill || autoClaim) && !arenaBusy) core.CampaignArenaNetwork.RunArenaRequest(core.CampaignArenaNetwork.RefreshArena).Forget();
                else if(dockChanged && !arenaBusy) DrawArenaHub();
            }
        }
    }
}
