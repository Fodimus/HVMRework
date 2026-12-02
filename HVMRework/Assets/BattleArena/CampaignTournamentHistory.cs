using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Online;
using Cysharp.Threading.Tasks;

namespace BattleArena
{
    internal sealed class CampaignTournamentHistory
    {

        readonly CampaignGame core;
        internal CampaignTournamentHistory(CampaignGame core) => this.core = core;
        internal string[] historyIds;
        internal int historyIndex;
        internal NetworkTournament historyCup;

        internal IEnumerable<string> HistoricalCupIds()
        {
            var entered = core.progress.Profile.enteredTournamentCups;
            if (entered == null || core.CampaignTournament.cup == null || core.CampaignArena.arenaGuest == null) return Enumerable.Empty<string>();
            bool closed = core.CampaignTournament.cup.status == "finished" || core.CampaignTournament.cup.status == "disputed";
            return entered.Where(id => closed || id != core.CampaignTournament.cup.cupId);
        }

        internal void BindTournamentHistory()
        {
            core.view.TournamentHistoryView.TournamentHistoryRequested += () =>
            {
                if (core.current != CampaignGameScreen.Arena || !core.CampaignTournament.tournamentOpen || core.CampaignArena.arenaBusy) return;
                var ids = HistoricalCupIds().ToArray();
                if (ids.Length == 0) return;
                historyIds = ids;
                core.current = CampaignGameScreen.TournamentHistory;
                ReadTournamentHistory(ids.Length - 1).Forget();
            };
            core.view.TournamentHistoryView.TournamentHistorySelected += index => ReadTournamentHistory(index).Forget();
            core.view.TournamentHistoryView.TournamentHistoryReplay += round => ReadTournamentHistory(historyIndex, round).Forget();
        }

        internal 
        async UniTaskVoid ReadTournamentHistory(int index, TournamentRound replay = null)
        {
            if (core.current != CampaignGameScreen.TournamentHistory || historyIds == null || index < 0 || index >= historyIds.Length) return;
            if (replay != null && (index != historyIndex || historyCup?.rounds?.Contains(replay) != true)) return;
            historyIndex = index;
            int generation = ++core.CampaignArena.arenaGeneration;
            string id = historyIds[index];
            if (replay == null) historyCup = null;
            DrawTournamentHistory(true, replay == null ? "Загружаем таблицу…" : "Загружаем запись боя…");
            try
            {
                if (replay != null)
                {
                    await core.CampaignTournament.ReplayTournamentRound(replay);
                    return;
                }
                // Reading an old table must never call ApplyTournament, which settles the current entry and prize.
                var archived = await core.CampaignArena.OnlineClient.TournamentClient.TournamentCup(id);
                if (!core.CampaignArenaNetwork.InArena(generation) || core.current != CampaignGameScreen.TournamentHistory) return;
                if (archived?.cupId != id || (archived.status != "finished" && archived.status != "disputed") ||
                    archived.standings?.Any(s => s.guestId == core.CampaignArena.arenaGuest.id) != true)
                    throw new InvalidDataException("Завершённая таблица этого кубка недоступна.");
                historyCup = archived;
                DrawTournamentHistory(false, "");
            }
            catch (Exception error)
            {
                if (core.CampaignArenaNetwork.InArena(generation) && core.current == CampaignGameScreen.TournamentHistory)
                    DrawTournamentHistory(false, "Не удалось открыть запись. " + error.Message);
            }
        }

        internal void DrawTournamentHistory(bool loading, string notice)
        {
            int number = core.progress.Profile.enteredTournamentCups.IndexOf(historyIds[historyIndex]) + 1;
            core.view.TournamentHistoryView.ShowTournamentHistory(core.ProfileText(), historyIndex, historyIds.Length, number, historyCup, core.CampaignArena.arenaGuest.id, loading, notice);
        }

        internal void ReturnToArenaTable()
        {
            if (historyIds != null && historyCup != null && (core.current == CampaignGameScreen.TournamentReplay || core.current == CampaignGameScreen.ArenaResult))
            {
                core.CampaignArena.arenaGeneration++;
                if (core.battle != null) core.battle.EventRaised -= core.OnBattleEvent;
                core.battle = null;
                core.CampaignArena.match = null;
                core.CampaignTournament.replayRound = null;
                core.current = CampaignGameScreen.TournamentHistory;
                DrawTournamentHistory(false, "");
                return;
            }
            core.CampaignArena.OpenArena();
        }
    }
}
