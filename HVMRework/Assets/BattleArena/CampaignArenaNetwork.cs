using System;
using System.IO;
using System.Linq;
using System.Net.Http;
using System.Threading.Tasks;
using BattleArena.Combat;
using BattleArena.Online;
using BattleArena.Presentation;
using UnityEngine;
using BattleArena.Ports;
using Cysharp.Threading.Tasks;

namespace BattleArena
{
    internal sealed class CampaignArenaNetwork
    {

        readonly CampaignGame core;
        internal CampaignArenaNetwork(CampaignGame core) => this.core = core;
        internal int lastArenaEvent;
        internal long confirmedTick;
        internal float arenaFrameTicks;
        internal bool submittedOrder;
        internal int attemptedTurn,attemptedUnit;
        internal string retryNotice;
        internal bool arenaSearchUnrated,arenaRevealingMatch,arenaCancelPending;

        internal ArenaPlayerCard arenaAllyCard,arenaOpponentCard;
        internal Texture2D ArenaGuestAvatar() => GameAssets.Load<Texture2D>("BattleArena/HeroEquippedLooks/HeroThunder_rare_1");

        internal ArenaPlayerCard ArenaSearchSelf() => ArenaPlayerCard.Waiting(core.CampaignArena.arenaGuest,core.progress.Profile.teamLevel,
            core.CampaignArena.arenaHistory?.self?.rating??0,ArenaGuestAvatar());

        internal ArenaPlayerCard ArenaMatchParticipant(NetworkArenaPlayer person) => ArenaPlayerCard.Confirmed(person,ArenaGuestAvatar());

        internal void RequestArenaQueueCancellation()
        {
            if(core.CampaignTournament.tournamentOpen) RunArenaRequest(CancelQueue).Forget();
            else if(core.CampaignArena.arenaWaiting && !arenaRevealingMatch) arenaCancelPending=true;
        }

        internal 
        async UniTaskVoid RunArenaRequest(Func<Task> work,bool showBusy=true)
        {
            if(core.CampaignArena.arenaBusy) return;
            int generation=core.CampaignArena.arenaGeneration;
            core.CampaignArena.arenaBusy=true;
            if(showBusy && core.current==CampaignGameScreen.Arena) { core.CampaignArena.arenaNotice="Подключение…"; core.CampaignArena.DrawArenaHub(); }
            bool failed=false;
            try { await work(); }
            catch(Exception e)
            {
                if(generation!=core.CampaignArena.arenaGeneration || !core) return;
                failed=true;
                core.CampaignArena.arenaNotice=e is HttpRequestException || e is TaskCanceledException ?
                    "Нет связи с тестовым сервером. Ожидаем подключения." : e.Message;
                if(core.CampaignArena.arenaWaiting && !core.CampaignTournament.tournamentOpen) core.view.ArenaMatchSearchView.SetArenaSearchError(core.CampaignArena.arenaNotice);
            }
            finally
            {
                if(core && generation==core.CampaignArena.arenaGeneration)
                {
                    core.CampaignArena.arenaBusy=false;
                    core.CampaignArena.nextArenaPoll=Time.unscaledTime+(failed?2f:core.current==CampaignGameScreen.ArenaOnline?.15f:.6f);
                    if(core.current==CampaignGameScreen.Arena && (core.CampaignTournament.tournamentOpen || showBusy || retryNotice!=core.CampaignArena.arenaNotice)) core.CampaignArena.DrawArenaHub();
                    retryNotice=core.CampaignArena.arenaNotice;
                }
            }
        }

        internal 
        async Task RegisterArenaGuest(string name)
        {
            if(string.IsNullOrWhiteSpace(name)) throw new InvalidOperationException("Введите имя игрока.");
            int generation=core.CampaignArena.arenaGeneration;
            var guest=await core.CampaignArena.OnlineClient.Register(name.Trim());
            if(!InArena(generation)) return;
            core.CampaignArena.arenaGuest=guest;
            if (!core.CampaignTournament.tournamentOpen) await SyncArenaHistory(generation);
            if(!InArena(generation)) return;
            await RefreshQueue();
        }

        internal bool InArena(int generation) => core && generation==core.CampaignArena.arenaGeneration && core.CampaignArena.IsArenaScreen();

        internal 
        async Task RefreshArena()
        {
            int generation=core.CampaignArena.arenaGeneration;
            var guest=await core.CampaignArena.OnlineClient.Me();
            if(!InArena(generation)) return;
            core.CampaignArena.arenaGuest=guest;
            if (!core.CampaignTournament.tournamentOpen) await SyncArenaHistory(generation);
            if(!InArena(generation)) return;
            await RefreshQueue();
        }

        internal 
        async Task SyncArenaHistory(int generation)
        {
            long requestedAt=core.progress.Now.UtcTicks;
            var history=await core.CampaignArena.OnlineClient.ArenaServiceClient.ArenaHistory();
            if (!InArena(generation)) return;
            core.progress.ArenaEconomyProgress.ApplyArenaEconomy(history.receipts,core.CampaignArena.arenaGuest.id);
            if (history.self != null) core.progress.WorkshopProgress.RememberWorkshopLeague(history.self.league,requestedAt);
            core.CampaignArena.arenaHistory=history;
            await core.CampaignArenaChests.SyncArenaChestClaims(generation);
        }

        internal 
        async Task JoinQueue(bool rated)
        {
            if (core.CampaignTournament.tournamentOpen) { await core.CampaignTournament.JoinTournament(); return; }
            if(!core.progress.ArenaTrainingProgress.GetArenaTraining().Completed) throw new InvalidOperationException("Сначала завершите тренировки.");
            Application.runInBackground=true;
            int generation=core.CampaignArena.arenaGeneration;
            await core.CampaignArena.OnlineClient.ArenaServiceClient.PublishSquad(core.CampaignArena.Snapshot(core.progress.Profile.team),core.progress.Profile.PlayerJourneyPetProgress.SelectedCampaignPet(),
                core.progress.SpaceportNetworkProgress.PortSquadPower(core.progress.Profile.team),core.progress.Profile.teamLevel);
            if(!InArena(generation)) return;
            var queue=await core.CampaignArena.OnlineClient.ArenaServiceClient.JoinArenaQueue(rated);
            if(InArena(generation)) await SyncArenaHistory(generation);
            if(InArena(generation)) await ApplyQueue(queue,generation,true,rated);
        }

        internal 
        async Task CancelQueue()
        {
            int generation=core.CampaignArena.arenaGeneration;
            if (core.CampaignTournament.tournamentOpen) { await core.CampaignTournament.ApplyTournament(await core.CampaignArena.OnlineClient.TournamentClient.CancelTournament(core.CampaignTournament.cup), generation); return; }
            var queue=await core.CampaignArena.OnlineClient.ArenaServiceClient.CancelArenaQueue();
            if(InArena(generation)) await ApplyQueue(queue,generation);
        }

        internal 
        async Task RefreshQueue()
        {
            int generation=core.CampaignArena.arenaGeneration;
            if (core.CampaignTournament.tournamentOpen) { await core.CampaignTournament.ApplyTournament(await core.CampaignArena.OnlineClient.TournamentClient.TournamentState(), generation); return; }
            var queue=await core.CampaignArena.OnlineClient.ArenaServiceClient.ArenaQueue();
            if(InArena(generation)) await ApplyQueue(queue,generation);
        }

        internal 
        async Task ApplyQueue(ArenaQueueState queue,int generation,bool joining=false,bool rated=true)
        {
            bool wasWaiting=core.CampaignArena.arenaWaiting;
            if(joining || queue.status=="queued") arenaSearchUnrated=joining?!rated:queue.mode=="unrated";
            core.CampaignArena.arenaWaiting=queue.status=="queued";
            if(!core.CampaignArena.arenaWaiting) arenaCancelPending=false;
            core.view.ArenaMatchSearchView.SetArenaSearchError("");
            core.CampaignArena.arenaNotice=!core.CampaignArena.arenaWaiting ? "" : queue.mode=="unrated" ?
                "Идёт поиск соперника для боя без рейтинга…" : "Идёт поиск соперника для рейтингового боя…";
            core.CampaignArena.lastFinishedMatch=null;
            if(queue.status!="matched") return;
            var packet=await core.CampaignArena.OnlineClient.ArenaServiceClient.ArenaMatch(queue.matchId,0);
            if(!InArena(generation)) return;
            if(packet.Terminal)
            {
                if (!core.CampaignTournament.tournamentOpen) RecordArenaDailyOutcome(packet);
                core.CampaignArena.lastFinishedMatch=packet.id;
                return;
            }
            if(packet.completedTurn==0 && (joining || wasWaiting) && core.current==CampaignGameScreen.Arena && !core.CampaignTournament.tournamentOpen)
            {
                if(packet.players?.Length!=2) throw new InvalidDataException("Неполный состав матча.");
                int seat=Array.FindIndex(packet.players,p=>p.guestId==core.CampaignArena.arenaGuest.id);
                if(seat<0) throw new InvalidDataException("Участник отсутствует в подтверждённом составе матча.");
                arenaRevealingMatch=true;
                try
                {
                    var self=packet.players[seat].badge==null?ArenaSearchSelf():ArenaMatchParticipant(packet.players[seat]);
                    core.view.ArenaMatchSearchView.ShowArenaMatchSearch(self,arenaSearchUnrated);
                    if(!wasWaiting) await UniTask.Delay(900,DelayType.Realtime);
                    if(!InArena(generation)) return;
                    core.view.ArenaMatchSearchView.ShowArenaOpponentFound(self,ArenaMatchParticipant(packet.players[1-seat]));
                    await UniTask.Delay(800,DelayType.Realtime);
                    if(!InArena(generation)) return;
                    core.view.ArenaMatchSearchView.ExitArenaMatchSearch();
                    await UniTask.Delay(500,DelayType.Realtime);
                    if(!InArena(generation)) return;
                }
                finally {if(generation==core.CampaignArena.arenaGeneration) arenaRevealingMatch=false;}
            }
            RestoreMatch(packet);
        }

        internal 
        async Task ReopenArenaResult()
        {
            if(core.CampaignArena.lastFinishedMatch==null) return;
            int generation=core.CampaignArena.arenaGeneration;
            var packet=await core.CampaignArena.OnlineClient.ArenaServiceClient.ArenaMatch(core.CampaignArena.lastFinishedMatch,0,core.CampaignTournament.tournamentOpen);
            if(!InArena(generation)) return;
            RestoreMatch(packet);
            ShowOnlineOutcome(packet);
        }

        internal void RestoreMatch(NetworkArenaMatch packet, TournamentRound replay = null)
        {
            Application.runInBackground=true;
            if(packet.players?.Length!=2 || core.CampaignArena.arenaGuest==null) throw new InvalidDataException("Неполный состав матча.");
            int seat=Array.FindIndex(packet.players,p=>p.guestId==core.CampaignArena.arenaGuest.id);
            if(seat<0) throw new InvalidDataException("Профиль не найден среди участников матча.");
            var session=global::BattleArena.Combat.ArenaBattle.CreateArena(core.fighters,packet.players[0].ToParty(),packet.players[1].ToParty(),
                (uint)packet.seed,core.CampaignTournament.tournamentOpen ? Tournaments.LocalCupRules.BattleSeconds : 90,
                rulesVersion: packet.RulesVersion);
            core.CampaignArena.arenaSeat=seat;
            arenaAllyCard=!core.CampaignTournament.tournamentOpen && packet.players[seat].badge!=null?ArenaMatchParticipant(packet.players[seat]):null;
            arenaOpponentCard=!core.CampaignTournament.tournamentOpen && packet.players[1-seat].badge!=null?ArenaMatchParticipant(packet.players[1-seat]):null;
            core.CampaignArena.queuedUltimate=lastArenaEvent=attemptedTurn=attemptedUnit=0;
            arenaFrameTicks=0;
            confirmedTick=0;
            core.CampaignArena.arenaWaiting=core.CampaignArena.surrenderAsked=core.CampaignArena.surrenderSent=submittedOrder=false;
            core.CampaignArena.match=packet;
            core.battle=session;
            core.CampaignTournament.replayRound = replay;
            core.current=replay == null ? CampaignGameScreen.ArenaOnline : CampaignGameScreen.TournamentReplay;
            core.message=core.CampaignArena.arenaNotice="";
            ApplyEvents(packet);
            // A returning client catches up without replaying old sounds or effects.
            if (replay == null) core.battle.ArenaBattle.AdvanceArenaTo(confirmedTick);
            core.battle.EventRaised+=core.OnBattleEvent;
            core.CampaignArena.DrawArenaBattle();
        }

        internal void ApplyEvents(NetworkArenaMatch packet)
        {
            int cursor=lastArenaEvent;
            var events=packet.events ?? Array.Empty<NetworkArenaEvent>();
            foreach(var e in events)
            {
                if(e.seq!=cursor+1 || e.turn!=(cursor/2+1) || e.seat!=cursor%2 ||
                    (e.action!="advance" && e.action!="ultimate"))
                    throw new InvalidDataException("Нарушен порядок команд матча.");
                cursor=e.seq;
            }
            if(cursor!=packet.completedTurn*2) throw new InvalidDataException("Журнал матча загружен не полностью.");
            foreach(var e in events)
                if(e.action=="ultimate") core.battle.ArenaBattle.QueueArenaUltimate((long)(e.turn-1)*BattleSession.ArenaTicksPerSecond+1,e.seat,e.unitId);
            if(cursor>lastArenaEvent) submittedOrder=false;
            lastArenaEvent=cursor;
            confirmedTick=(long)packet.completedTurn*BattleSession.ArenaTicksPerSecond;
            core.CampaignArena.match=packet;
        }

        internal void AnimateConfirmedBattle()
        {
            if(core.battle.ArenaBattle.CurrentTick>=confirmedTick || core.battle.ArenaBattle.ArenaResult!=ArenaBattleResult.Running)
            { arenaFrameTicks=0; return; }
            arenaFrameTicks+=Time.deltaTime*BattleSession.ArenaTicksPerSecond;
            long advance=(long)arenaFrameTicks;
            if(advance<1) return;
            arenaFrameTicks-=advance;
            core.battle.ArenaBattle.AdvanceArenaTo(Math.Min(confirmedTick,core.battle.ArenaBattle.CurrentTick+advance));
        }

        internal 
        async Task PollMatch()
        {
            int generation=core.CampaignArena.arenaGeneration;
            string id=core.CampaignArena.match.id;
            var packet=await core.CampaignArena.OnlineClient.ArenaServiceClient.ArenaMatch(id,lastArenaEvent,core.CampaignTournament.tournamentOpen);
            if(!InArena(generation)) return;
            ApplyEvents(packet);
            if(packet.Terminal) { ShowOnlineOutcome(packet); return; }
            core.CampaignArena.arenaNotice="";
            if(core.CampaignArena.surrenderSent) { await core.CampaignArena.OnlineClient.ArenaServiceClient.Forfeit(id,core.CampaignTournament.tournamentOpen); return; }
            if(core.battle.ArenaBattle.ArenaResult!=ArenaBattleResult.Running)
            {
                if(!packet.reported[core.CampaignArena.arenaSeat])
                    await core.CampaignArena.OnlineClient.ArenaServiceClient.Report(id,packet.completedTurn,LocalWinner(),core.battle.ArenaBattle.ArenaStateHash(),core.CampaignTournament.tournamentOpen);
                if(InArena(generation)) core.CampaignArena.arenaNotice="Ожидаем подтверждения результата соперником.";
                return;
            }
            if(core.battle.ArenaBattle.CurrentTick<confirmedTick) return;
            if(packet.submitted[core.CampaignArena.arenaSeat])
            {
                submittedOrder=true;
                core.CampaignArena.arenaNotice="Ожидаем ход соперника.";
                return;
            }
            // A successful request with a lost response is recovered by the next journal read.
            if(!submittedOrder)
            {
                int turn=packet.completedTurn+1;
                if(attemptedTurn!=turn)
                {
                    attemptedTurn=turn;
                    attemptedUnit=core.CampaignArena.queuedUltimate;
                    core.CampaignArena.queuedUltimate=0;
                    if(core.CampaignArena.arenaAutomatic && attemptedUnit==0)
                    {
                        var party=core.CampaignArena.arenaSeat==0?core.battle.Heroes:core.battle.Enemies;
                        attemptedUnit=party.FirstOrDefault(f=>!f.IsSummon && f.CanUseUltimate)?.UnitId??0;
                    }
                }
                await core.CampaignArena.OnlineClient.ArenaServiceClient.Order(id,turn,attemptedUnit,core.CampaignTournament.tournamentOpen);
                if(!InArena(generation)) return;
                submittedOrder=true;
            }
        }

        internal int LocalWinner() => core.battle.ArenaBattle.ArenaResult==ArenaBattleResult.LeftVictory?0:
            core.battle.ArenaBattle.ArenaResult==ArenaBattleResult.RightVictory?1:-1;

        internal void ShowOnlineOutcome(NetworkArenaMatch packet)
        {
            if (!core.CampaignTournament.tournamentOpen && core.CampaignTournament.replayRound == null) RecordArenaDailyOutcome(packet);
            core.battle.ArenaBattle.AdvanceArenaTo(confirmedTick);
            core.battle.EventRaised-=core.OnBattleEvent;
            bool disputed=packet.status=="disputed";
            string outcome=disputed?"Результат оспорен":packet.winnerSeat<0?"Ничья":packet.winnerSeat==core.CampaignArena.arenaSeat?"Победа":"Поражение";
            string details=disputed?"Участники прислали разные результаты.":packet.reason=="forfeit"?
                "Один из игроков сдался.":"Оба игрока подтвердили результат.";
            var receipt=packet.receipts?.FirstOrDefault(r=>r.guestId==core.CampaignArena.arenaGuest.id);
            if (!core.CampaignTournament.tournamentOpen && packet.mode=="unrated")
                details += "\nБой без рейтинга. Монеты Арены, опыт и сундуки за него не начисляются.";
            if (receipt!=null)
            {
                details += $"\nРейтинг {receipt.ratingBefore} → {receipt.ratingAfter}";
                if (receipt.arenaCoins+receipt.openingCoins>0) details += $"   ·   Монеты Арены +{receipt.arenaCoins+receipt.openingCoins}";
                if (receipt.teamExp>0) details += $"   ·   Опыт команды +{receipt.teamExp}";
            }
            if (packet.prizeChestAwarded && packet.winnerSeat==core.CampaignArena.arenaSeat) details += "\nНаграда за победу — сундук Арены";
            string hash=core.battle.ArenaBattle.ArenaStateHash();
            Debug.Log($"ARENA_MATCH_CONFIRMED {packet.id} {core.CampaignArena.arenaSeat} {packet.completedTurn} {packet.winnerSeat} {hash}");
            core.current=CampaignGameScreen.ArenaResult;
            var self=packet.players[core.CampaignArena.arenaSeat];
            var rival=packet.players[1-core.CampaignArena.arenaSeat];
            core.view.ArenaView.ShowArenaOutcome((core.CampaignTournament.tournamentOpen ? $"Турнир · этап {core.CampaignTournament.replayRound?.phase ?? core.CampaignTournament.cup.phase} · " : "Арена · ")+rival.displayName,
                outcome,details,core.CampaignTournament.tournamentOpen,self.heroes.Select(h=>core.CampaignArena.ArenaCard(h.unitId,h.level)).ToArray(),
                rival.heroes.Select(h=>core.CampaignArena.ArenaCard(h.unitId,h.level)).ToArray(),self.displayName);
        }

        internal void RecordArenaDailyOutcome(NetworkArenaMatch packet)
        {
            if (packet.receipts?.Length>0) core.progress.ArenaEconomyProgress.ApplyArenaEconomy(packet.receipts,core.CampaignArena.arenaGuest.id);
            core.progress.DailyQuestProgress.RecordConfirmedArenaMatch(packet.id,packet.mode,packet.status,packet.reason,packet.finishedAtUnixSeconds);
        }
    }
}
