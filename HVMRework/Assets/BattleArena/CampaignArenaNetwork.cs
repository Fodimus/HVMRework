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

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        int lastArenaEvent;
        long confirmedTick;
        float arenaFrameTicks;
        bool submittedOrder;
        int attemptedTurn,attemptedUnit;
        string retryNotice;
        bool arenaSearchUnrated,arenaRevealingMatch,arenaCancelPending;

        ArenaPlayerCard arenaAllyCard,arenaOpponentCard;
        Texture2D ArenaGuestAvatar() => GameAssets.Load<Texture2D>("BattleArena/HeroEquippedLooks/HeroThunder_rare_1");

        ArenaPlayerCard ArenaSearchSelf() => ArenaPlayerCard.Waiting(arenaGuest,progress.Profile.teamLevel,
            arenaHistory?.self?.rating??0,ArenaGuestAvatar());

        ArenaPlayerCard ArenaMatchParticipant(NetworkArenaPlayer person) => ArenaPlayerCard.Confirmed(person,ArenaGuestAvatar());

        void RequestArenaQueueCancellation()
        {
            if(tournamentOpen) RunArenaRequest(CancelQueue);
            else if(arenaWaiting && !arenaRevealingMatch) arenaCancelPending=true;
        }

        async void RunArenaRequest(Func<Task> work,bool showBusy=true)
        {
            if(arenaBusy) return;
            int generation=arenaGeneration;
            arenaBusy=true;
            if(showBusy && current==Screen.Arena) { arenaNotice="Подключение…"; DrawArenaHub(); }
            bool failed=false;
            try { await work(); }
            catch(Exception e)
            {
                if(generation!=arenaGeneration || !this) return;
                failed=true;
                arenaNotice=e is HttpRequestException || e is TaskCanceledException ?
                    "Нет связи с тестовым сервером. Ожидаем подключения." : e.Message;
                if(arenaWaiting && !tournamentOpen) view.ArenaMatchSearchView.SetArenaSearchError(arenaNotice);
            }
            finally
            {
                if(this && generation==arenaGeneration)
                {
                    arenaBusy=false;
                    nextArenaPoll=Time.unscaledTime+(failed?2f:current==Screen.ArenaOnline?.15f:.6f);
                    if(current==Screen.Arena && (tournamentOpen || showBusy || retryNotice!=arenaNotice)) DrawArenaHub();
                    retryNotice=arenaNotice;
                }
            }
        }

        async Task RegisterArenaGuest(string name)
        {
            if(string.IsNullOrWhiteSpace(name)) throw new InvalidOperationException("Введите имя игрока.");
            int generation=arenaGeneration;
            var guest=await OnlineClient.Register(name.Trim());
            if(!InArena(generation)) return;
            arenaGuest=guest;
            if (!tournamentOpen) await SyncArenaHistory(generation);
            if(!InArena(generation)) return;
            await RefreshQueue();
        }

        bool InArena(int generation) => this && generation==arenaGeneration && IsArenaScreen();

        async Task RefreshArena()
        {
            int generation=arenaGeneration;
            var guest=await OnlineClient.Me();
            if(!InArena(generation)) return;
            arenaGuest=guest;
            if (!tournamentOpen) await SyncArenaHistory(generation);
            if(!InArena(generation)) return;
            await RefreshQueue();
        }

        async Task SyncArenaHistory(int generation)
        {
            long requestedAt=DateTime.UtcNow.Ticks;
            var history=await OnlineClient.ArenaHistory();
            if (!InArena(generation)) return;
            progress.ApplyArenaEconomy(history.receipts,arenaGuest.id);
            if (history.self != null) progress.RememberWorkshopLeague(history.self.league,requestedAt);
            arenaHistory=history;
            await SyncArenaChestClaims(generation);
        }

        async Task JoinQueue(bool rated)
        {
            if (tournamentOpen) { await JoinTournament(); return; }
            if(!progress.GetArenaTraining().Completed) throw new InvalidOperationException("Сначала завершите тренировки.");
            Application.runInBackground=true;
            int generation=arenaGeneration;
            await OnlineClient.PublishSquad(Snapshot(progress.Profile.team),progress.Profile.SelectedCampaignPet(),
                progress.PortSquadPower(progress.Profile.team),progress.Profile.teamLevel);
            if(!InArena(generation)) return;
            var queue=await OnlineClient.JoinArenaQueue(rated);
            if(InArena(generation)) await SyncArenaHistory(generation);
            if(InArena(generation)) await ApplyQueue(queue,generation,true,rated);
        }

        async Task CancelQueue()
        {
            int generation=arenaGeneration;
            if (tournamentOpen) { await ApplyTournament(await OnlineClient.CancelTournament(cup), generation); return; }
            var queue=await OnlineClient.CancelArenaQueue();
            if(InArena(generation)) await ApplyQueue(queue,generation);
        }

        async Task RefreshQueue()
        {
            int generation=arenaGeneration;
            if (tournamentOpen) { await ApplyTournament(await OnlineClient.TournamentState(), generation); return; }
            var queue=await OnlineClient.ArenaQueue();
            if(InArena(generation)) await ApplyQueue(queue,generation);
        }

        async Task ApplyQueue(ArenaQueueState queue,int generation,bool joining=false,bool rated=true)
        {
            bool wasWaiting=arenaWaiting;
            if(joining || queue.status=="queued") arenaSearchUnrated=joining?!rated:queue.mode=="unrated";
            arenaWaiting=queue.status=="queued";
            if(!arenaWaiting) arenaCancelPending=false;
            view.ArenaMatchSearchView.SetArenaSearchError("");
            arenaNotice=!arenaWaiting ? "" : queue.mode=="unrated" ?
                "Идёт поиск соперника для боя без рейтинга…" : "Идёт поиск соперника для рейтингового боя…";
            lastFinishedMatch=null;
            if(queue.status!="matched") return;
            var packet=await OnlineClient.ArenaMatch(queue.matchId,0);
            if(!InArena(generation)) return;
            if(packet.Terminal)
            {
                if (!tournamentOpen) RecordArenaDailyOutcome(packet);
                lastFinishedMatch=packet.id;
                return;
            }
            if(packet.completedTurn==0 && (joining || wasWaiting) && current==Screen.Arena && !tournamentOpen)
            {
                if(packet.players?.Length!=2) throw new InvalidDataException("Неполный состав матча.");
                int seat=Array.FindIndex(packet.players,p=>p.guestId==arenaGuest.id);
                if(seat<0) throw new InvalidDataException("Участник отсутствует в подтверждённом составе матча.");
                arenaRevealingMatch=true;
                try
                {
                    var self=packet.players[seat].badge==null?ArenaSearchSelf():ArenaMatchParticipant(packet.players[seat]);
                    view.ArenaMatchSearchView.ShowArenaMatchSearch(self,arenaSearchUnrated);
                    if(!wasWaiting) await Task.Delay(900);
                    if(!InArena(generation)) return;
                    view.ArenaMatchSearchView.ShowArenaOpponentFound(self,ArenaMatchParticipant(packet.players[1-seat]));
                    await Task.Delay(800);
                    if(!InArena(generation)) return;
                    view.ArenaMatchSearchView.ExitArenaMatchSearch();
                    await Task.Delay(500);
                    if(!InArena(generation)) return;
                }
                finally {if(generation==arenaGeneration) arenaRevealingMatch=false;}
            }
            RestoreMatch(packet);
        }

        async Task ReopenArenaResult()
        {
            if(lastFinishedMatch==null) return;
            int generation=arenaGeneration;
            var packet=await OnlineClient.ArenaMatch(lastFinishedMatch,0,tournamentOpen);
            if(!InArena(generation)) return;
            RestoreMatch(packet);
            ShowOnlineOutcome(packet);
        }

        void RestoreMatch(NetworkArenaMatch packet, TournamentRound replay = null)
        {
            Application.runInBackground=true;
            if(packet.players?.Length!=2 || arenaGuest==null) throw new InvalidDataException("Неполный состав матча.");
            int seat=Array.FindIndex(packet.players,p=>p.guestId==arenaGuest.id);
            if(seat<0) throw new InvalidDataException("Профиль не найден среди участников матча.");
            var session=BattleSession.CreateArena(fighters,packet.players[0].ToParty(),packet.players[1].ToParty(),
                (uint)packet.seed,tournamentOpen ? Tournaments.LocalCupRules.BattleSeconds : 90,
                rulesVersion: packet.RulesVersion);
            arenaSeat=seat;
            arenaAllyCard=!tournamentOpen && packet.players[seat].badge!=null?ArenaMatchParticipant(packet.players[seat]):null;
            arenaOpponentCard=!tournamentOpen && packet.players[1-seat].badge!=null?ArenaMatchParticipant(packet.players[1-seat]):null;
            queuedUltimate=lastArenaEvent=attemptedTurn=attemptedUnit=0;
            arenaFrameTicks=0;
            confirmedTick=0;
            arenaWaiting=surrenderAsked=surrenderSent=submittedOrder=false;
            match=packet;
            battle=session;
            replayRound = replay;
            current=replay == null ? Screen.ArenaOnline : Screen.TournamentReplay;
            message=arenaNotice="";
            ApplyEvents(packet);
            // A returning client catches up without replaying old sounds or effects.
            if (replay == null) battle.AdvanceArenaTo(confirmedTick);
            battle.EventRaised+=OnBattleEvent;
            DrawArenaBattle();
        }

        void ApplyEvents(NetworkArenaMatch packet)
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
                if(e.action=="ultimate") battle.QueueArenaUltimate((long)(e.turn-1)*BattleSession.ArenaTicksPerSecond+1,e.seat,e.unitId);
            if(cursor>lastArenaEvent) submittedOrder=false;
            lastArenaEvent=cursor;
            confirmedTick=(long)packet.completedTurn*BattleSession.ArenaTicksPerSecond;
            match=packet;
        }

        void AnimateConfirmedBattle()
        {
            if(battle.CurrentTick>=confirmedTick || battle.ArenaResult!=ArenaBattleResult.Running)
            { arenaFrameTicks=0; return; }
            arenaFrameTicks+=Time.deltaTime*BattleSession.ArenaTicksPerSecond;
            long advance=(long)arenaFrameTicks;
            if(advance<1) return;
            arenaFrameTicks-=advance;
            battle.AdvanceArenaTo(Math.Min(confirmedTick,battle.CurrentTick+advance));
        }

        async Task PollMatch()
        {
            int generation=arenaGeneration;
            string id=match.id;
            var packet=await OnlineClient.ArenaMatch(id,lastArenaEvent,tournamentOpen);
            if(!InArena(generation)) return;
            ApplyEvents(packet);
            if(packet.Terminal) { ShowOnlineOutcome(packet); return; }
            arenaNotice="";
            if(surrenderSent) { await OnlineClient.Forfeit(id,tournamentOpen); return; }
            if(battle.ArenaResult!=ArenaBattleResult.Running)
            {
                if(!packet.reported[arenaSeat])
                    await OnlineClient.Report(id,packet.completedTurn,LocalWinner(),battle.ArenaStateHash(),tournamentOpen);
                if(InArena(generation)) arenaNotice="Ожидаем подтверждения результата соперником.";
                return;
            }
            if(battle.CurrentTick<confirmedTick) return;
            if(packet.submitted[arenaSeat])
            {
                submittedOrder=true;
                arenaNotice="Ожидаем ход соперника.";
                return;
            }
            // A successful request with a lost response is recovered by the next journal read.
            if(!submittedOrder)
            {
                int turn=packet.completedTurn+1;
                if(attemptedTurn!=turn)
                {
                    attemptedTurn=turn;
                    attemptedUnit=queuedUltimate;
                    queuedUltimate=0;
                    if(arenaAutomatic && attemptedUnit==0)
                    {
                        var party=arenaSeat==0?battle.Heroes:battle.Enemies;
                        attemptedUnit=party.FirstOrDefault(f=>!f.IsSummon && f.CanUseUltimate)?.UnitId??0;
                    }
                }
                await OnlineClient.Order(id,turn,attemptedUnit,tournamentOpen);
                if(!InArena(generation)) return;
                submittedOrder=true;
            }
        }

        int LocalWinner() => battle.ArenaResult==ArenaBattleResult.LeftVictory?0:
            battle.ArenaResult==ArenaBattleResult.RightVictory?1:-1;

        void ShowOnlineOutcome(NetworkArenaMatch packet)
        {
            if (!tournamentOpen && replayRound == null) RecordArenaDailyOutcome(packet);
            battle.AdvanceArenaTo(confirmedTick);
            battle.EventRaised-=OnBattleEvent;
            bool disputed=packet.status=="disputed";
            string outcome=disputed?"Результат оспорен":packet.winnerSeat<0?"Ничья":packet.winnerSeat==arenaSeat?"Победа":"Поражение";
            string details=disputed?"Участники прислали разные результаты.":packet.reason=="forfeit"?
                "Один из игроков сдался.":"Оба игрока подтвердили результат.";
            var receipt=packet.receipts?.FirstOrDefault(r=>r.guestId==arenaGuest.id);
            if (!tournamentOpen && packet.mode=="unrated")
                details += "\nБой без рейтинга. Монеты Арены, опыт и сундуки за него не начисляются.";
            if (receipt!=null)
            {
                details += $"\nРейтинг {receipt.ratingBefore} → {receipt.ratingAfter}";
                if (receipt.arenaCoins+receipt.openingCoins>0) details += $"   ·   Монеты Арены +{receipt.arenaCoins+receipt.openingCoins}";
                if (receipt.teamExp>0) details += $"   ·   Опыт команды +{receipt.teamExp}";
            }
            if (packet.prizeChestAwarded && packet.winnerSeat==arenaSeat) details += "\nНаграда за победу — сундук Арены";
            string hash=battle.ArenaStateHash();
            Debug.Log($"ARENA_MATCH_CONFIRMED {packet.id} {arenaSeat} {packet.completedTurn} {packet.winnerSeat} {hash}");
            current=Screen.ArenaResult;
            var self=packet.players[arenaSeat];
            var rival=packet.players[1-arenaSeat];
            view.ArenaView.ShowArenaOutcome((tournamentOpen ? $"Турнир · этап {replayRound?.phase ?? cup.phase} · " : "Арена · ")+rival.displayName,
                outcome,details,tournamentOpen,self.heroes.Select(h=>ArenaCard(h.unitId,h.level)).ToArray(),
                rival.heroes.Select(h=>ArenaCard(h.unitId,h.level)).ToArray(),self.displayName);
        }

        void RecordArenaDailyOutcome(NetworkArenaMatch packet)
        {
            if (packet.receipts?.Length>0) progress.ApplyArenaEconomy(packet.receipts,arenaGuest.id);
            progress.RecordConfirmedArenaMatch(packet.id,packet.mode,packet.status,packet.reason,packet.finishedAtUnixSeconds);
        }
    }
}
