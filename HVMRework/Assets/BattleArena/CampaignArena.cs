using System;
using System.Linq;
using BattleArena.Arena.Training;
using BattleArena.Combat;
using BattleArena.Online;
using BattleArena.Presentation;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        LocalGuildClient onlineClient;
        LocalGuildClient OnlineClient => onlineClient ??= new LocalGuildClient(profileLocation.Directory);
        GuestIdentity arenaGuest;
        NetworkArenaHistory arenaHistory;
        ArenaTrainingOpponent trainingOpponent;
        bool trainingSquad;
        int arenaSquadRole;
        string arenaNotice = "", lastFinishedMatch;
        int arenaGeneration, arenaSeat, queuedUltimate;
        bool arenaBusy, arenaWaiting, surrenderAsked, surrenderSent, arenaAutomatic;
        float nextArenaPoll;
        NetworkArenaMatch match;

        void BindArena()
        {
            view.ArenaView.ArenaRequested += () => { tournamentOpen = false; OpenArena(); };
            view.TournamentView.TournamentRequested += () => { tournamentOpen = true; OpenArena(); };
            view.TournamentView.TournamentClaim += ClaimTournamentTickets;
            view.TournamentView.TournamentReplay += row => RunArenaRequest(() => ReplayTournamentRound(row));
            BindTournamentHistory();
            view.ArenaView.ArenaReturn += ReturnToArenaTable;
            view.ArenaView.ArenaTrain += () => OpenArenaSquad(true);
            view.ArenaView.ArenaEdit += () => OpenArenaSquad(false);
            view.ArenaView.ArenaQueue += () => RunArenaRequest(() => JoinQueue(true));
            view.ArenaView.ArenaUnratedQueue += () => RunArenaRequest(() => JoinQueue(false));
            view.ArenaView.ArenaCancel += RequestArenaQueueCancellation;
            view.ArenaView.ArenaRegister += name => RunArenaRequest(() => RegisterArenaGuest(name));
            view.ArenaView.ArenaRefresh += OpenArena;
            view.ArenaView.ArenaPrevious += () => RunArenaRequest(ReopenArenaResult);
            view.ArenaView.ArenaForfeit += RequestSurrender;
            view.ArenaBattleHud.ArenaAutoRequested += () =>
            {
                if(current!=Screen.ArenaTraining && current!=Screen.ArenaOnline) return;
                arenaAutomatic=!arenaAutomatic;
                DrawArenaBattle();
            };
            view.ArenaChestView.ArenaChestSlotRequested += OpenArenaChestSlot;
            view.ArenaChestView.ArenaChestAutoRequested += ToggleArenaChestAuto;
            view.ArenaView.ArenaSoulChestRequested += ()=>OpenArenaChests(true);
            view.ArenaView.ArenaMarketRequested += () => OpenArenaMarket(arenaHistory?.self?.league ?? 0);
            view.ArenaView.ArenaLadderRequested += () =>
            {
                current=Screen.ArenaLadder;
                view.ArenaView.ShowArenaLadder(arenaHistory,ProfileText());
            };
        }

        bool IsArenaScreen() => current == Screen.Arena || current == Screen.ArenaSquad ||
            current == Screen.ArenaOnline || current == Screen.ArenaTraining || current == Screen.ArenaResult ||
            current == Screen.TournamentReplay || current == Screen.TournamentHistory;
        bool IsAlly(BattleFighter f) => (current == Screen.ArenaOnline || current == Screen.TournamentReplay) && arenaSeat == 1 ? f.IsEnemy : !f.IsEnemy;

        void OpenArena()
        {
            arenaGeneration++;
            trainingSquad=false;
            if (battle != null) battle.EventRaised -= OnBattleEvent;
            battle = null;
            current = Screen.Arena;
            match = null;
            arenaBusy = arenaWaiting = surrenderAsked = surrenderSent = false;
            arenaCancelPending=arenaRevealingMatch=false;
            arenaNotice = "";
            cup = null;
            historyIds = null;
            historyCup = null;
            replayRound = null;
            arenaGuest = null;
            arenaHistory = null;
            leagueChestState = null;
            DrawArenaHub();
            if ((tournamentOpen ? TournamentUnlocked : progress.GetArenaTraining().Completed) && OnlineClient.HasIdentity)
                RunArenaRequest(RefreshArena);
        }

        FighterCard ArenaCard(int id,int level)
        {
            if (!fighters.TryGetFighter(id,out var f)) throw new InvalidOperationException($"В каталоге нет бойца {id}.");
            return new FighterCard { Id=id, Name=f.DisplayName, Portrait=Portrait(id), Detail="Ур. "+level };
        }

        void DrawArenaHub()
        {
            if (tournamentOpen) { DrawTournament(); return; }
            if(arenaWaiting)
            {
                view.ArenaMatchSearchView.ShowArenaMatchSearch(ArenaSearchSelf(),arenaSearchUnrated);
                return;
            }
            var state=progress.GetArenaTraining();
            view.ArenaMapView.ShowArena(state,
                progress.Profile.team.Select(id=>ArenaCard(id,progress.Profile.Hero(id).level)).ToArray(),
                arenaGuest?.displayName,onlineClient?.HasIdentity==true,arenaWaiting,arenaBusy,arenaNotice,lastFinishedMatch!=null,
                arenaHistory,progress.Profile.arenaCoins,leagueChestState,LeagueChestNow);
        }

        void OpenArenaSquad(bool train)
        {
            trainingSquad=train;
            arenaSquadRole=0;
            ShowArenaSquad();
        }

        void ShowArenaSquad()
        {
            current=Screen.ArenaSquad;
            var p=progress.Profile;
            if (!tournamentOpen)
            {
                var squad=p.team??Array.Empty<int>();
                var candidates=p.heroes.OrderBy(h=>EpisodeOrder(h.unitId)).Select(EpisodeHero).ToArray();
                view.FirstEpisodePart.ShowEpisodeSquad(candidates,squad,arenaSquadRole,-1,progress.PetAssignmentPower(squad).ToString(),
                    squad.Length>0,Toggle,role=>{arenaSquadRole=role;ShowArenaSquad();},
                    ()=>{if(trainingSquad)StartTraining();else OpenArena();},OpenArena,OpenArena);
                return;
            }
            var roster=RosterCards(0);
            int[] selected = tournamentOpen ? progress.GetTournamentTeam() : p.team;
            if (tournamentOpen) roster = roster.Where(h => p.Hero(h.Id).level >= Tournaments.LocalCupRules.MinimumHeroLevel).ToArray();
            foreach(var h in roster) h.Selected=selected.Contains(h.Id);
            view.CampaignMenuView.ShowSquad(new SquadPage {StageName=tournamentOpen ? $"Турнирный отряд · герои от {Tournaments.LocalCupRules.MinimumHeroLevel} уровня" : "Отряд арены",Profile=ProfileText(),Fighters=roster,
                Capacity=5,CanFight=selected.Length>0,ConfirmText="Сохранить состав"});
        }

        ArenaPetBond PetBondFor(int heroId) => progress.Profile.BattlePetBond(heroId);

        NetworkArenaHero[] Snapshot(int[] ids) => ids.Select(id => NetworkArenaHero.FromProfile(progress.Profile.Hero(id), PetBondFor(id))).ToArray();

        void StartTraining()
        {
            try
            {
                var state=progress.GetArenaTraining();
                trainingOpponent=state.PendingOpponent ?? state.NextOpponent;
                if(trainingOpponent==null) { OpenArena(); return; }
                StartOfflineDuel(progress.EnterArenaTraining(trainingOpponent.Id),trainingOpponent);
            }
            catch(Exception e) { ShowError(e); }
        }

        void StartOfflineDuel(StageAttempt ticket,ArenaTrainingOpponent opponent)
        {
            attemptToken=ticket.token;
            trainingOpponent=opponent;
            var camp=ArenaTrainingCatalog.Load();
            var us=new ArenaParty { Members=Snapshot(ticket.team).Select(h=>h.ToMember()).ToArray(),
                Companion=NetworkArenaCompanion.FromLoadout(progress.Profile.SelectedCampaignPet())?.ToLoadout() };
            var them=new ArenaParty { IsBot=true, Members=opponent.Heroes.Select(h=>new ArenaMember {
                UnitId=h.UnitId, Level=h.Level, Stars=h.Stars, Rank=h.Rank }).ToArray() };
            battle=BattleSession.CreateArena(fighters,us,them,Convert.ToUInt32(ticket.token.Substring(0,8),16),
                camp.TimeoutSeconds,camp.LeagueHpMultiplier);
            battle.EventRaised+=OnBattleEvent;
            current=Screen.ArenaTraining;
            arenaSeat=0;
            surrenderAsked=false;
            message="";
            DrawArenaBattle();
        }

        void EndTraining(bool surrendered)
        {
            bool won=!surrendered && battle.ArenaResult==ArenaBattleResult.LeftVictory;
            bool draw=!surrendered && battle.ArenaResult==ArenaBattleResult.Draw;
            try
            {
                if(progress.Profile.attempt?.Kind==StageAttemptKind.SpaceportPractice) { FinishSpaceportPractice(won,draw); return; }
                if(progress.Profile.attempt?.Kind==StageAttemptKind.SpaceportNetwork) { FinishNetworkPort(won);return; }
                var receipt=progress.FinishArenaTraining(attemptToken,won);
                battle.EventRaised-=OnBattleEvent;
                current=Screen.ArenaResult;
                var state=progress.GetArenaTraining();
                string details=$"Победы в лагере   {receipt.Wins} / {state.RequiredWins}";
                if(receipt.Completed) details+="\nОткрыт поиск соперников.";
                view.ArenaView.ShowArenaOutcome(trainingOpponent.DisplayName,won?"Победа":draw?"Ничья":"Поражение",details,false,
                    progress.Profile.team.Select(id=>ArenaCard(id,progress.Profile.Hero(id).level)).ToArray(),
                    trainingOpponent.Heroes.Select(h=>ArenaCard(h.UnitId,h.Level)).ToArray(),arenaGuest?.displayName);
            }
            catch(Exception e) { ShowError(e); }
        }

        void LeaveArenaScreen()
        {
            if(current==Screen.Arena && !tournamentOpen && (arenaWaiting || arenaRevealingMatch))
            {
                if(arenaWaiting && !arenaRevealingMatch) RequestArenaQueueCancellation();
                return;
            }
            if(current==Screen.Arena && view.ArenaMapView.CloseArenaLeagueCard()) return;
            if(current==Screen.ArenaOnline || current==Screen.ArenaTraining) { RequestSurrender(); return; }
            if(current==Screen.ArenaSquad || current==Screen.ArenaResult || current==Screen.TournamentReplay || current==Screen.TournamentHistory)
            { ReturnToArenaTable(); return; }
            arenaGeneration++;
            arenaBusy=false;
            ReturnToMap();
        }

        void RequestSurrender()
        {
            if(current!=Screen.ArenaTraining && current!=Screen.ArenaOnline) return;
            if(!surrenderAsked) { surrenderAsked=true; DrawArenaBattle(); return; }
            if(current==Screen.ArenaTraining) { EndTraining(true); return; }
            surrenderSent=true;
            nextArenaPoll=0;
        }

        void ArenaUltimate(int id)
        {
            if(battle==null || battle.ArenaResult!=ArenaBattleResult.Running) return;
            surrenderAsked=false;
            if(current==Screen.ArenaTraining) QueueLocalDuelUltimate(id);
            else queuedUltimate=id;
            DrawArenaBattle();
        }

        void DrawArenaBattle()
        {
            bool online=current==Screen.ArenaOnline || current==Screen.TournamentReplay;
            bool mirrored=online && arenaSeat==1;
            var ours=mirrored?battle.Enemies:battle.Heroes;
            var theirs=mirrored?battle.Heroes:battle.Enemies;
            string note=message;
            if(surrenderAsked) note="Нажмите «Сдаться» ещё раз для подтверждения.";
            else if(online && !string.IsNullOrEmpty(arenaNotice)) note=arenaNotice;
            else if(online && queuedUltimate!=0 && fighters.TryGetFighter(queuedUltimate,out var selected))
                note=selected.DisplayName+" · способность выбрана на следующий ход";
            string offlineTitle=progress.Profile.attempt?.Kind==StageAttemptKind.SpaceportPractice ?
                "Космопорт · тренировочный бой · сектор "+progress.Profile.attempt.portSector : "Тренировочный лагерь";
            if(progress.Profile.attempt?.Kind==StageAttemptKind.SpaceportNetwork)
                offlineTitle="Космопорт · сетевая экспедиция · сектор "+progress.Profile.attempt.portSector;
            view.CampaignBattleView.ShowBattle(new BattlePage { StageName=online?(tournamentOpen ? (replayRound != null ? $"Повтор · этап {replayRound.phase}" : $"Турнир · этап {cup.phase} из {Tournaments.LocalCupRules.Rounds}") : "Арена · "+match.players[arenaSeat].displayName):offlineTitle,
                Replay=current==Screen.TournamentReplay,
                AllyPet=BattlePetCard(mirrored),EnemyPet=BattlePetCard(!mirrored),
                ArenaAlly=online?match.players[arenaSeat].displayName:arenaGuest?.displayName??"Ваш отряд",
                ArenaAllyCard=online?arenaAllyCard:null,ArenaOpponentCard=online?arenaOpponentCard:null,
                ArenaAllyLevel=progress.Profile.teamLevel, ArenaEnemyLevel=online?0:trainingOpponent.TeamLevel,
                ArenaEnemyAvatar=!online && fighters.TryGetFighter(trainingOpponent.AvatarKey,out var avatar)?Portrait(avatar.UnitId):null,
                ArenaOpponent=online?match.players[1-arenaSeat].displayName:trainingOpponent.DisplayName,
                ArenaAutomatic=arenaAutomatic,
                Wave=1,WaveCount=1, BackgroundKey="bg_arena_0", TimeRemaining=(float)(battle.RemainingSeconds ?? -1),
                Message=note, Allies=ours.Select(Card).ToArray(), Enemies=theirs.Select(Card).ToArray() });
            for(int i=0;i<ours.Count;i++) view.CampaignBattleView.SetCombatPosition(true,i,ours[i].PositionX*(mirrored?-1:1),ours[i].PositionY,ours[i].KnockbackLift);
            for(int i=0;i<theirs.Count;i++) view.CampaignBattleView.SetCombatPosition(false,i,theirs[i].PositionX*(mirrored?-1:1),theirs[i].PositionY,theirs[i].KnockbackLift);
            nextPaint=Time.unscaledTime+.1f;
        }

        void UpdateArena()
        {
            if(current == Screen.TournamentReplay) { UpdateTournamentReplay(); return; }
            if(current==Screen.ArenaTraining)
            {
                if(arenaAutomatic)
                    foreach(var hero in battle.Heroes)
                        if(!hero.IsSummon && hero.CanUseUltimate) QueueLocalDuelUltimate(hero.UnitId);
                battle.Tick(Time.deltaTime);
                if(battle.ArenaResult!=ArenaBattleResult.Running) { EndTraining(false); return; }
                if(Time.unscaledTime>=nextPaint) DrawArenaBattle();
            }
            else if(current==Screen.ArenaOnline)
            {
                AnimateConfirmedBattle();
                if(!arenaBusy && Time.unscaledTime>=nextArenaPoll) RunArenaRequest(PollMatch,false);
                if(current==Screen.ArenaOnline && Time.unscaledTime>=nextPaint) DrawArenaBattle();
            }
            else if(current==Screen.Arena && arenaWaiting && !arenaBusy && (arenaCancelPending || Time.unscaledTime>=nextArenaPoll))
            {
                if(arenaCancelPending)
                {
                    arenaCancelPending=false;
                    RunArenaRequest(CancelQueue,false);
                }
                else RunArenaRequest(RefreshQueue,false);
            }
            else if(current==Screen.Arena && !arenaWaiting && !tournamentOpen && leagueChestState!=null &&
                Time.unscaledTime>=nextSoulRefresh)
            {
                long now=LeagueChestNow;
                var souls=leagueChestState.souls;
                bool refill=souls?.nextAtUnixSeconds>0 && now>=souls.nextAtUnixSeconds;
                bool dockChanged=view.ArenaChestView.UpdateChestDock(leagueChestState,now);
                if(souls!=null) view.ArenaMapView.UpdateArenaSoulDock(souls,now);
                bool autoClaim=leagueChestState.autoEnabled && leagueChestState.chests?.Any(c=>c!=null &&
                    c.startedAtUnixSeconds>0 && now>=c.readyAtUnixSeconds)==true;
                nextSoulRefresh=Time.unscaledTime+(refill || autoClaim?3f:.25f);
                if ((refill || autoClaim) && !arenaBusy) RunArenaRequest(RefreshArena);
                else if(dockChanged && !arenaBusy) DrawArenaHub();
            }
        }
    }
}
