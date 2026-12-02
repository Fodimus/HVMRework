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
    internal sealed class CampaignTournament
    {

        readonly CampaignScene core;
        internal CampaignTournament(CampaignScene core) => this.core = core;
        internal bool tournamentOpen;
        internal NetworkTournament cup;
        internal TournamentRound replayRound;
        internal bool TournamentUnlocked => TournamentCatalog.Load().IsUnlocked(core.progress.Profile.teamLevel);
        internal bool TournamentTeamEligible => core.progress.TournamentProgress.GetTournamentTeam().Length > 0;

        internal void DrawTournament()
        {
            var rules = TournamentCatalog.Load();
            var p = core.progress.Profile;
            var squad = core.progress.TournamentProgress.GetTournamentTeam().Select(id => core.CampaignArena.ArenaCard(id, p.Hero(id).level)).ToArray();
            bool claimable = TournamentUnlocked && p.claimedCampaignQuests?.Contains(rules.OpeningQuest.Id) != true;
            core.view.TournamentView.ShowTournament(core.CampaignFlow.ProfileText(), rules, TournamentUnlocked, squad, TournamentTeamEligible, claimable,
                p.tournamentTickets, p.tournamentCoins, core.CampaignArena.arenaGuest, core.CampaignArena.OnlineClient.HasIdentity, cup, core.CampaignArena.arenaBusy, core.CampaignArena.arenaNotice,
                core.CampaignTournamentHistory.HistoricalCupIds().Any());
        }

        internal void ClaimTournamentTickets()
        {
            try
            {
                core.progress.CampaignQuestProgress.ClaimCampaignQuest(TournamentCatalog.Load().OpeningQuest.Id);
                core.CampaignArena.arenaNotice = "";
            }
            catch (InvalidOperationException ex) { core.CampaignArena.arenaNotice = ex.Message; }
            DrawTournament();
        }

        internal 
        async Task JoinTournament()
        {
            if (!TournamentUnlocked || cup == null) throw new InvalidOperationException("Обновите турнирную таблицу.");
            var state = cup;
            int generation = core.CampaignArena.arenaGeneration;
            if (state.status != "between")
            {
                if (!TournamentTeamEligible) throw new InvalidOperationException("Выберите героев уровня 20 или выше.");
                if (core.progress.Profile.tournamentTickets < state.ticketCost) throw new InvalidOperationException("Недостаточно билетов.");
                await core.CampaignArena.OnlineClient.TournamentClient.PublishTournamentSquad(core.progress.Profile.teamLevel, core.CampaignArena.Snapshot(core.progress.TournamentProgress.GetTournamentTeam()),core.progress.Profile.PlayerJourneyPetProgress.SelectedCampaignPet());
                if (!core.CampaignArenaNetwork.InArena(generation)) return;
            }
            await ApplyTournament(await core.CampaignArena.OnlineClient.TournamentClient.EnterTournament(state), generation);
        }

        internal 
        async Task ApplyTournament(NetworkTournament state, int generation)
        {
            if (!core.CampaignArenaNetwork.InArena(generation)) return;
            if (state == null || string.IsNullOrEmpty(state.status)) throw new InvalidDataException("Неизвестное состояние турнира.");
            if (!string.IsNullOrEmpty(state.cupId) && core.progress.Profile.enteredTournamentCups?.Contains(state.cupId) != true)
                core.progress.TournamentProgress.EnterTournamentCup(state.cupId, state.ticketCost);
            if (state.status == "finished" && core.progress.Profile.rewardedTournamentCups?.Contains(state.cupId) != true)
            {
                var own = state.standings?.SingleOrDefault(s => s.guestId == core.CampaignArena.arenaGuest.id);
                if (own == null || own.place < 1) throw new InvalidDataException("В итоговой таблице нет результата участника.");
                core.progress.TournamentProgress.ReceiveTournamentPrize(state.cupId, own.coins);
            }
            cup = state;
            core.CampaignArena.arenaWaiting = state.status == "queued" || (state.status == "between" && state.ready);
            core.CampaignArena.arenaNotice = core.CampaignArena.arenaWaiting ? "Ожидаем соперника…" : "";
            core.CampaignArena.lastFinishedMatch = state.status == "between" || state.status == "finished" ? state.matchId : null;
            if (state.status != "matched") return;
            var packet = await core.CampaignArena.OnlineClient.ArenaServiceClient.ArenaMatch(state.matchId, 0, true);
            if (!core.CampaignArenaNetwork.InArena(generation)) return;
            core.CampaignArenaNetwork.RestoreMatch(packet);
            if (packet.Terminal) core.CampaignArenaNetwork.ShowOnlineOutcome(packet);
        }

        internal 
        async Task ReplayTournamentRound(TournamentRound round)
        {
            int generation = core.CampaignArena.arenaGeneration;
            var packet = await core.CampaignArena.OnlineClient.ArenaServiceClient.ArenaMatch(round.matchId, 0, true);
            if (!core.CampaignArenaNetwork.InArena(generation)) return;
            if (packet.status != "finished" || packet.id != round.matchId)
                throw new InvalidDataException("Сервер не подтвердил этот бой.");
            core.CampaignArenaNetwork.RestoreMatch(packet, round);
        }

        internal void UpdateTournamentReplay()
        {
            core.CampaignArenaNetwork.arenaFrameTicks += Time.deltaTime * 3 * BattleSession.ArenaTicksPerSecond;
            long steps = (long)core.CampaignArenaNetwork.arenaFrameTicks;
            core.CampaignArenaNetwork.arenaFrameTicks -= steps;
            core.battle.ArenaBattle.AdvanceArenaTo(Math.Min(core.CampaignArenaNetwork.confirmedTick, core.battle.ArenaBattle.CurrentTick + steps));
            if (core.battle.ArenaBattle.CurrentTick >= core.CampaignArenaNetwork.confirmedTick || core.battle.ArenaBattle.ArenaResult != ArenaBattleResult.Running)
            {
                string hash = core.battle.ArenaBattle.ArenaStateHash();
                if (!string.IsNullOrEmpty(replayRound.stateHash) && hash != replayRound.stateHash)
                {
                    core.battle.EventRaised -= core.BattleFlow.OnBattleEvent;
                    core.current = CampaignScreen.ArenaResult;
                    core.view.ArenaView.ShowArenaOutcome("Повтор", "Запись несовместима", "Состояние боя отличается от сохранённого результата.", true);
                    return;
                }
                Debug.Log($"TOURNAMENT_REPLAY_OK {core.CampaignArena.match.id} {hash}");
                core.CampaignArenaNetwork.ShowOnlineOutcome(core.CampaignArena.match);
            }
            else if (Time.unscaledTime >= core.nextPaint) core.CampaignArena.DrawArenaBattle();
        }
    }
}
