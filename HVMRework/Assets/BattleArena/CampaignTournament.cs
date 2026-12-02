using System;
using System.IO;
using System.Linq;
using System.Threading.Tasks;
using BattleArena.Online;
using BattleArena.Tournaments;
using BattleArena.Combat;
using UnityEngine;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        bool tournamentOpen;
        NetworkTournament cup;
        TournamentRound replayRound;
        bool TournamentUnlocked => TournamentCatalog.Load().IsUnlocked(progress.Profile.teamLevel);
        bool TournamentTeamEligible => progress.GetTournamentTeam().Length > 0;

        void DrawTournament()
        {
            var rules = TournamentCatalog.Load();
            var p = progress.Profile;
            var squad = progress.GetTournamentTeam().Select(id => ArenaCard(id, p.Hero(id).level)).ToArray();
            bool claimable = TournamentUnlocked && p.claimedCampaignQuests?.Contains(rules.OpeningQuest.Id) != true;
            view.TournamentView.ShowTournament(ProfileText(), rules, TournamentUnlocked, squad, TournamentTeamEligible, claimable,
                p.tournamentTickets, p.tournamentCoins, arenaGuest, OnlineClient.HasIdentity, cup, arenaBusy, arenaNotice,
                HistoricalCupIds().Any());
        }

        void ClaimTournamentTickets()
        {
            try
            {
                progress.ClaimCampaignQuest(TournamentCatalog.Load().OpeningQuest.Id);
                arenaNotice = "";
            }
            catch (InvalidOperationException ex) { arenaNotice = ex.Message; }
            DrawTournament();
        }

        async Task JoinTournament()
        {
            if (!TournamentUnlocked || cup == null) throw new InvalidOperationException("Обновите турнирную таблицу.");
            var state = cup;
            int generation = arenaGeneration;
            if (state.status != "between")
            {
                if (!TournamentTeamEligible) throw new InvalidOperationException("Выберите героев уровня 20 или выше.");
                if (progress.Profile.tournamentTickets < state.ticketCost) throw new InvalidOperationException("Недостаточно билетов.");
                await OnlineClient.PublishTournamentSquad(progress.Profile.teamLevel, Snapshot(progress.GetTournamentTeam()),progress.Profile.SelectedCampaignPet());
                if (!InArena(generation)) return;
            }
            await ApplyTournament(await OnlineClient.EnterTournament(state), generation);
        }

        async Task ApplyTournament(NetworkTournament state, int generation)
        {
            if (!InArena(generation)) return;
            if (state == null || string.IsNullOrEmpty(state.status)) throw new InvalidDataException("Неизвестное состояние турнира.");
            if (!string.IsNullOrEmpty(state.cupId) && progress.Profile.enteredTournamentCups?.Contains(state.cupId) != true)
                progress.EnterTournamentCup(state.cupId, state.ticketCost);
            if (state.status == "finished" && progress.Profile.rewardedTournamentCups?.Contains(state.cupId) != true)
            {
                var own = state.standings?.SingleOrDefault(s => s.guestId == arenaGuest.id);
                if (own == null || own.place < 1) throw new InvalidDataException("В итоговой таблице нет результата участника.");
                progress.ReceiveTournamentPrize(state.cupId, own.coins);
            }
            cup = state;
            arenaWaiting = state.status == "queued" || (state.status == "between" && state.ready);
            arenaNotice = arenaWaiting ? "Ожидаем соперника…" : "";
            lastFinishedMatch = state.status == "between" || state.status == "finished" ? state.matchId : null;
            if (state.status != "matched") return;
            var packet = await OnlineClient.ArenaMatch(state.matchId, 0, true);
            if (!InArena(generation)) return;
            RestoreMatch(packet);
            if (packet.Terminal) ShowOnlineOutcome(packet);
        }

        async Task ReplayTournamentRound(TournamentRound round)
        {
            int generation = arenaGeneration;
            var packet = await OnlineClient.ArenaMatch(round.matchId, 0, true);
            if (!InArena(generation)) return;
            if (packet.status != "finished" || packet.id != round.matchId)
                throw new InvalidDataException("Сервер не подтвердил этот бой.");
            RestoreMatch(packet, round);
        }

        void UpdateTournamentReplay()
        {
            arenaFrameTicks += Time.deltaTime * 3 * BattleSession.ArenaTicksPerSecond;
            long steps = (long)arenaFrameTicks;
            arenaFrameTicks -= steps;
            battle.AdvanceArenaTo(Math.Min(confirmedTick, battle.CurrentTick + steps));
            if (battle.CurrentTick >= confirmedTick || battle.ArenaResult != ArenaBattleResult.Running)
            {
                string hash = battle.ArenaStateHash();
                if (!string.IsNullOrEmpty(replayRound.stateHash) && hash != replayRound.stateHash)
                {
                    battle.EventRaised -= OnBattleEvent;
                    current = Screen.ArenaResult;
                    view.ArenaView.ShowArenaOutcome("Повтор", "Запись несовместима", "Состояние боя отличается от сохранённого результата.", true);
                    return;
                }
                Debug.Log($"TOURNAMENT_REPLAY_OK {match.id} {hash}");
                ShowOnlineOutcome(match);
            }
            else if (Time.unscaledTime >= nextPaint) DrawArenaBattle();
        }
    }
}
