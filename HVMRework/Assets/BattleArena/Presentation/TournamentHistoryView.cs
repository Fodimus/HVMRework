using System;
using BattleArena.Online;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        public event Action TournamentHistoryRequested;
        public event Action<int> TournamentHistorySelected;
        public event Action<TournamentRound> TournamentHistoryReplay;

        public void ShowTournamentHistory(string profile, int index, int count, int number, NetworkTournament cup,
            string guestId, bool loading, string notice)
        {
            Open("TournamentArchive");
            Picture(screen, "Hall", 0, 0, Width, Height, Art("Interface/TournamentHall"), true);
            Box(screen, "Shade", 0, 0, Width, Height, new Color32(8, 15, 25, 170));
            TopBar("История кубков", profile, true);
            var panel = Box(screen, "TournamentArchiveTable", 181, 114, 1078, 646, Navy).rectTransform;
            Picture(panel, "Cup", 35, 23, 67, 67, Art("Interface/TournamentCup"));
            Label(panel, "ArchiveCupNumber", $"Кубок №{number}", 123, 22, 400, 64, 36, Gold, bold:true);
            ActionButton(panel, "TournamentHistoryPrevious", "Предыдущий", 564, 28, 227, 52,
                () => TournamentHistorySelected?.Invoke(index - 1), index > 0);
            ActionButton(panel, "TournamentHistoryNext", "Следующий", 804, 28, 234, 52,
                () => TournamentHistorySelected?.Invoke(index + 1), index + 1 < count);
            Box(panel, "Divider", 34, 111, 1008, 2, Brass);
            if (cup != null)
            {
                Label(panel, "NameHeader", "Участник", 56, 132, 465, 42, 23, Muted);
                Label(panel, "PointsHeader", "Очки", 583, 132, 121, 42, 23, Muted);
                Label(panel, "PrizeHeader", "Монеты турнира", 765, 132, 245, 42, 23, Muted);
                for (int i = 0; i < cup.standings.Length; i++)
                {
                    var player = cup.standings[i];
                    var line = Box(panel, "ArchiveRow" + i, 35, 181 + i * 76, 1006, 67,
                        player.guestId == guestId ? Teal : PanelLight).rectTransform;
                    Label(line, "ArchiveStanding" + i, $"{player.place}.   {player.displayName}", 22, 4, 505, 59, 26, Paper);
                    Label(line, "ArchivePoints" + i, player.points.ToString(), 548, 4, 135, 59, 26, Gold);
                    Label(line, "ArchivePrize" + i, player.coins.ToString(), 730, 4, 225, 59, 26, Paper);
                }
                var rounds = cup.rounds ?? Array.Empty<TournamentRound>();
                if (rounds.Length > 0)
                {
                    Label(panel, "ArchiveReplays", "Повторы боёв", 50, 358, 380, 51, 28, Paper, bold:true);
                    foreach (var round in rounds)
                        ActionButton(panel, "TournamentHistoryReplay" + round.phase, "Этап " + round.phase,
                            39 + (round.phase - 1) * 199, 424, 188, 60, () => TournamentHistoryReplay?.Invoke(round), !loading);
                }
                if (cup.status == "disputed")
                    Label(panel, "ArchiveDisputed", "Результат оспорен. Призы не начислены.", 49, 510, 972, 45, 24, Paper);
            }
            if (!string.IsNullOrEmpty(notice))
                Label(panel, "ArchiveNotice", notice, 49, 550, 772, 68, 22, Paper);
            if (cup == null && !loading)
                ActionButton(panel, "TournamentHistoryRetry", "Повторить", 818, 563, 202, 50,
                    () => TournamentHistorySelected?.Invoke(index));
        }
    }
}
