using System;
using BattleArena.Online;
using UnityEngine;

namespace BattleArena.Presentation
{
    internal sealed class TournamentHistoryView
    {

        readonly CampaignView core;
        internal TournamentHistoryView(CampaignView core) => this.core = core;
        public  Action TournamentHistoryRequested;
        public event Action<int> TournamentHistorySelected;
        public event Action<TournamentRound> TournamentHistoryReplay;

        public void ShowTournamentHistory(string profile, int index, int count, int number, NetworkTournament cup,
            string guestId, bool loading, string notice)
        {
            core.Open("TournamentArchive");
            CampaignView.Picture(core.screen, "Hall", 0, 0, CampaignView.Width, CampaignView.Height, core.Art("Interface/TournamentHall"), true);
            CampaignView.Box(core.screen, "Shade", 0, 0, CampaignView.Width, CampaignView.Height, new Color32(8, 15, 25, 170));
            core.TopBar("История кубков", profile, true);
            var panel = CampaignView.Box(core.screen, "TournamentArchiveTable", 181, 114, 1078, 646, CampaignView.Navy).rectTransform;
            CampaignView.Picture(panel, "Cup", 35, 23, 67, 67, core.Art("Interface/TournamentCup"));
            core.Label(panel, "ArchiveCupNumber", $"Кубок №{number}", 123, 22, 400, 64, 36, CampaignView.Gold, bold:true);
            core.ActionButton(panel, "TournamentHistoryPrevious", "Предыдущий", 564, 28, 227, 52,
                () => TournamentHistorySelected?.Invoke(index - 1), index > 0);
            core.ActionButton(panel, "TournamentHistoryNext", "Следующий", 804, 28, 234, 52,
                () => TournamentHistorySelected?.Invoke(index + 1), index + 1 < count);
            CampaignView.Box(panel, "Divider", 34, 111, 1008, 2, CampaignView.Brass);
            if (cup != null)
            {
                core.Label(panel, "NameHeader", "Участник", 56, 132, 465, 42, 23, CampaignView.Muted);
                core.Label(panel, "PointsHeader", "Очки", 583, 132, 121, 42, 23, CampaignView.Muted);
                core.Label(panel, "PrizeHeader", "Монеты турнира", 765, 132, 245, 42, 23, CampaignView.Muted);
                for (int i = 0; i < cup.standings.Length; i++)
                {
                    var player = cup.standings[i];
                    var line = CampaignView.Box(panel, "ArchiveRow" + i, 35, 181 + i * 76, 1006, 67,
                        player.guestId == guestId ? CampaignView.Teal : CampaignView.PanelLight).rectTransform;
                    core.Label(line, "ArchiveStanding" + i, $"{player.place}.   {player.displayName}", 22, 4, 505, 59, 26, CampaignView.Paper);
                    core.Label(line, "ArchivePoints" + i, player.points.ToString(), 548, 4, 135, 59, 26, CampaignView.Gold);
                    core.Label(line, "ArchivePrize" + i, player.coins.ToString(), 730, 4, 225, 59, 26, CampaignView.Paper);
                }
                var rounds = cup.rounds ?? Array.Empty<TournamentRound>();
                if (rounds.Length > 0)
                {
                    core.Label(panel, "ArchiveReplays", "Повторы боёв", 50, 358, 380, 51, 28, CampaignView.Paper, bold:true);
                    foreach (var round in rounds)
                        core.ActionButton(panel, "TournamentHistoryReplay" + round.phase, "Этап " + round.phase,
                            39 + (round.phase - 1) * 199, 424, 188, 60, () => TournamentHistoryReplay?.Invoke(round), !loading);
                }
                if (cup.status == "disputed")
                    core.Label(panel, "ArchiveDisputed", "Результат оспорен. Призы не начислены.", 49, 510, 972, 45, 24, CampaignView.Paper);
            }
            if (!string.IsNullOrEmpty(notice))
                core.Label(panel, "ArchiveNotice", notice, 49, 550, 772, 68, 22, CampaignView.Paper);
            if (cup == null && !loading)
                core.ActionButton(panel, "TournamentHistoryRetry", "Повторить", 818, 563, 202, 50,
                    () => TournamentHistorySelected?.Invoke(index));
        }
    }
}
