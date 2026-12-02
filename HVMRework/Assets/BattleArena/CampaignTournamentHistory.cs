using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Online;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        string[] historyIds;
        int historyIndex;
        NetworkTournament historyCup;

        IEnumerable<string> HistoricalCupIds()
        {
            var entered = progress.Profile.enteredTournamentCups;
            if (entered == null || cup == null || arenaGuest == null) return Enumerable.Empty<string>();
            bool closed = cup.status == "finished" || cup.status == "disputed";
            return entered.Where(id => closed || id != cup.cupId);
        }

        void BindTournamentHistory()
        {
            view.TournamentHistoryView.TournamentHistoryRequested += () =>
            {
                if (current != Screen.Arena || !tournamentOpen || arenaBusy) return;
                var ids = HistoricalCupIds().ToArray();
                if (ids.Length == 0) return;
                historyIds = ids;
                current = Screen.TournamentHistory;
                ReadTournamentHistory(ids.Length - 1);
            };
            view.TournamentHistoryView.TournamentHistorySelected += index => ReadTournamentHistory(index);
            view.TournamentHistoryView.TournamentHistoryReplay += round => ReadTournamentHistory(historyIndex, round);
        }

        async void ReadTournamentHistory(int index, TournamentRound replay = null)
        {
            if (current != Screen.TournamentHistory || historyIds == null || index < 0 || index >= historyIds.Length) return;
            if (replay != null && (index != historyIndex || historyCup?.rounds?.Contains(replay) != true)) return;
            historyIndex = index;
            int generation = ++arenaGeneration;
            string id = historyIds[index];
            if (replay == null) historyCup = null;
            DrawTournamentHistory(true, replay == null ? "Загружаем таблицу…" : "Загружаем запись боя…");
            try
            {
                if (replay != null)
                {
                    await ReplayTournamentRound(replay);
                    return;
                }
                // Reading an old table must never call ApplyTournament, which settles the current entry and prize.
                var archived = await OnlineClient.TournamentCup(id);
                if (!InArena(generation) || current != Screen.TournamentHistory) return;
                if (archived?.cupId != id || (archived.status != "finished" && archived.status != "disputed") ||
                    archived.standings?.Any(s => s.guestId == arenaGuest.id) != true)
                    throw new InvalidDataException("Завершённая таблица этого кубка недоступна.");
                historyCup = archived;
                DrawTournamentHistory(false, "");
            }
            catch (Exception error)
            {
                if (InArena(generation) && current == Screen.TournamentHistory)
                    DrawTournamentHistory(false, "Не удалось открыть запись. " + error.Message);
            }
        }

        void DrawTournamentHistory(bool loading, string notice)
        {
            int number = progress.Profile.enteredTournamentCups.IndexOf(historyIds[historyIndex]) + 1;
            view.TournamentHistoryView.ShowTournamentHistory(ProfileText(), historyIndex, historyIds.Length, number, historyCup, arenaGuest.id, loading, notice);
        }

        void ReturnToArenaTable()
        {
            if (historyIds != null && historyCup != null && (current == Screen.TournamentReplay || current == Screen.ArenaResult))
            {
                arenaGeneration++;
                if (battle != null) battle.EventRaised -= OnBattleEvent;
                battle = null;
                match = null;
                replayRound = null;
                current = Screen.TournamentHistory;
                DrawTournamentHistory(false, "");
                return;
            }
            OpenArena();
        }
    }
}
