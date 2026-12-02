using System;
using BattleArena.Online;
using UnityEngine;

namespace BattleArena.Presentation
{
    internal sealed class TournamentHistoryView
    {

        readonly CampaignCanvas core;
        internal TournamentHistoryView(CampaignCanvas core) => this.core = core;
        public  Action TournamentHistoryRequested;
        public event Action<int> TournamentHistorySelected;
        public event Action<TournamentRound> TournamentHistoryReplay;

        public void ShowTournamentHistory(string profile, int index, int count, int number, NetworkTournament cup,
            string guestId, bool loading, string notice)
        {
            core.Open("TournamentArchive");
            UiWidgets.Picture(core.screen, "Hall", 0, 0, CampaignCanvas.Width, CampaignCanvas.Height, core.Art("Interface/TournamentHall"), true);
            UiWidgets.Box(core.screen, "Shade", 0, 0, CampaignCanvas.Width, CampaignCanvas.Height, new Color32(8, 15, 25, 170));
            core.UiWidgets.TopBar("История кубков", profile, true);
            var panel = UiWidgets.Box(core.screen, "TournamentArchiveTable", 181, 114, 1078, 646, CampaignCanvas.Navy).rectTransform;
            UiWidgets.Picture(panel, "Cup", 35, 23, 67, 67, core.Art("Interface/TournamentCup"));
            core.UiWidgets.Label(panel, "ArchiveCupNumber", $"Кубок №{number}", 123, 22, 400, 64, 36, CampaignCanvas.Gold, bold:true);
            core.UiWidgets.ActionButton(panel, "TournamentHistoryPrevious", "Предыдущий", 564, 28, 227, 52,
                () => TournamentHistorySelected?.Invoke(index - 1), index > 0);
            core.UiWidgets.ActionButton(panel, "TournamentHistoryNext", "Следующий", 804, 28, 234, 52,
                () => TournamentHistorySelected?.Invoke(index + 1), index + 1 < count);
            UiWidgets.Box(panel, "Divider", 34, 111, 1008, 2, CampaignCanvas.Brass);
            if (cup != null)
            {
                core.UiWidgets.Label(panel, "NameHeader", "Участник", 56, 132, 465, 42, 23, CampaignCanvas.Muted);
                core.UiWidgets.Label(panel, "PointsHeader", "Очки", 583, 132, 121, 42, 23, CampaignCanvas.Muted);
                core.UiWidgets.Label(panel, "PrizeHeader", "Монеты турнира", 765, 132, 245, 42, 23, CampaignCanvas.Muted);
                for (int i = 0; i < cup.standings.Length; i++)
                {
                    var player = cup.standings[i];
                    var line = UiWidgets.Box(panel, "ArchiveRow" + i, 35, 181 + i * 76, 1006, 67,
                        player.guestId == guestId ? CampaignCanvas.Teal : CampaignCanvas.PanelLight).rectTransform;
                    core.UiWidgets.Label(line, "ArchiveStanding" + i, $"{player.place}.   {player.displayName}", 22, 4, 505, 59, 26, CampaignCanvas.Paper);
                    core.UiWidgets.Label(line, "ArchivePoints" + i, player.points.ToString(), 548, 4, 135, 59, 26, CampaignCanvas.Gold);
                    core.UiWidgets.Label(line, "ArchivePrize" + i, player.coins.ToString(), 730, 4, 225, 59, 26, CampaignCanvas.Paper);
                }
                var rounds = cup.rounds ?? Array.Empty<TournamentRound>();
                if (rounds.Length > 0)
                {
                    core.UiWidgets.Label(panel, "ArchiveReplays", "Повторы боёв", 50, 358, 380, 51, 28, CampaignCanvas.Paper, bold:true);
                    foreach (var round in rounds)
                        core.UiWidgets.ActionButton(panel, "TournamentHistoryReplay" + round.phase, "Этап " + round.phase,
                            39 + (round.phase - 1) * 199, 424, 188, 60, () => TournamentHistoryReplay?.Invoke(round), !loading);
                }
                if (cup.status == "disputed")
                    core.UiWidgets.Label(panel, "ArchiveDisputed", "Результат оспорен. Призы не начислены.", 49, 510, 972, 45, 24, CampaignCanvas.Paper);
            }
            if (!string.IsNullOrEmpty(notice))
                core.UiWidgets.Label(panel, "ArchiveNotice", notice, 49, 550, 772, 68, 22, CampaignCanvas.Paper);
            if (cup == null && !loading)
                core.UiWidgets.ActionButton(panel, "TournamentHistoryRetry", "Повторить", 818, 563, 202, 50,
                    () => TournamentHistorySelected?.Invoke(index));
        }
    }
}
