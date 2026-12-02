using System;
using BattleArena.Online;
using BattleArena.Tournaments;
using UnityEngine;

namespace BattleArena.Presentation
{
    internal sealed class TournamentView
    {

        readonly CampaignCanvas core;
        internal TournamentView(CampaignCanvas core) => this.core = core;
        public  Action TournamentRequested, TournamentClaim;
        public event Action<TournamentRound> TournamentReplay;

        public void ShowTournament(string profile, TournamentCatalog rules, bool unlocked, FighterCard[] team,
            bool eligible, bool claimable, long tickets, long coins, GuestIdentity guest, bool hasIdentity,
            NetworkTournament cup, bool busy, string notice, bool hasHistory = false)
        {
            core.Open("TournamentHub");
            UiWidgets.Picture(core.screen, "TournamentHall", 0, 0, CampaignCanvas.Width, CampaignCanvas.Height, core.Art("Interface/TournamentHall"), true);
            UiWidgets.Box(core.screen, "Shade", 0, 0, CampaignCanvas.Width, CampaignCanvas.Height, new Color32(8, 15, 25, 162));
            core.UiWidgets.TopBar("Турнир", profile, true);
            var entry = UiWidgets.Box(core.screen, "TournamentEntry", 38, 112, 654, 657, CampaignCanvas.Navy).rectTransform;
            UiWidgets.Picture(entry, "Cup", 24, 22, 91, 91, core.Art("Interface/TournamentCup"));
            core.UiWidgets.Label(entry, "Name", "Кубок дуэлянтов", 130, 22, 493, 50, 37, CampaignCanvas.Paper, bold:true);
            core.UiWidgets.Label(entry, "Format", "Два участника · пять боёв", 132, 76, 490, 37, 23, CampaignCanvas.Muted);
            UiWidgets.Box(entry, "Divider", 24, 128, 605, 2, CampaignCanvas.Brass);
            core.UiWidgets.Label(entry, "TournamentTickets", $"Билеты  {tickets:N0}", 25, 143, 263, 44, 26, CampaignCanvas.Gold, bold:true);
            core.UiWidgets.Label(entry, "TournamentCoins", $"Монеты турнира  {coins:N0}", 305, 143, 326, 44, 25, CampaignCanvas.Paper);
            var table = UiWidgets.Box(core.screen, "TournamentTable", 717, 112, 683, 657, CampaignCanvas.Panel).rectTransform;
            core.UiWidgets.Label(table, "TableHeading", "Турнирная таблица", 25, 24, 630, 62, 37, CampaignCanvas.Paper, bold:true);
            core.UiWidgets.Label(table, "Scoring", $"Победа — {LocalCupRules.WinPoints} очка   ·   Ничья — {LocalCupRules.DrawPoints}", 26, 94, 630, 43, 23, CampaignCanvas.Muted);
            var rows = cup?.standings ?? Array.Empty<TournamentStanding>();
            for (int i = 0; i < rows.Length; i++)
            {
                var standing = rows[i];
                var line = UiWidgets.Box(table, "Row" + i, 24, 164 + i * 81, 635, 70,
                    standing.guestId == guest?.id ? CampaignCanvas.Teal : CampaignCanvas.PanelLight).rectTransform;
                core.UiWidgets.Label(line, "TournamentStanding" + i, $"{standing.place}.   {standing.displayName}", 15, 4, 445, 62, 25, CampaignCanvas.Paper);
                core.UiWidgets.Label(line, "Score" + i, standing.points + " очк.", 470, 4, 149, 62, 23, CampaignCanvas.Gold, TextAnchor.MiddleRight, true);
            }
            if (rows.Length == 0)
                core.UiWidgets.Label(table, "EmptyTable", "Участники появятся после подбора пары.", 26, 161, 623, 76, 24, CampaignCanvas.Paper);
            core.UiWidgets.Label(table, "PlaceRewards", $"Призы     1-е место — {LocalCupRules.FirstPlaceCoins} монет     ·     2-е — {LocalCupRules.SecondPlaceCoins}", 26, 316, 632, 37, 20, CampaignCanvas.Muted);
            if (!unlocked)
            {
                core.UiWidgets.Label(entry, "TournamentUnlock", $"Турнир откроется на уровне команды {rules.RequiredTeamLevel}.", 25, 244, 604, 99, 27, CampaignCanvas.Paper);
                return;
            }
            bool between = cup?.status == "between", finished = cup?.status == "finished", disputed = cup?.status == "disputed";
            bool searching = cup?.status == "queued" || (between && cup.ready);
            bool newCup = cup == null || cup.status == "idle" || finished || disputed;
            if (claimable)
                core.UiWidgets.ActionButton(entry, "TournamentClaim", $"«{rules.OpeningQuest.Title}» · получить {rules.OpeningQuest.RewardAmount} билетов",
                    25, 202, 605, 58, () => TournamentClaim?.Invoke(), true, true);
            core.UiWidgets.Label(entry, "SquadTitle", "Ваш отряд", 25, 279, 380, 42, 28, CampaignCanvas.Paper, bold:true);
            core.ArenaView.TeamStrip(entry, team, 20, 335, 121);
            core.UiWidgets.ActionButton(entry, "ArenaEdit", "Выбрать героев", 25, 468, 605, 59, () => core.ArenaView.ArenaEdit?.Invoke(), newCup && !busy);
            core.UiWidgets.Label(entry, "TeamMinimum", $"Для участия нужны герои уровня {LocalCupRules.MinimumHeroLevel} или выше.", 25, 542, 604, 59, 20, CampaignCanvas.Muted);
            if (hasHistory)
                core.UiWidgets.ActionButton(entry, "TournamentHistory", "История кубков", 25, 602, 605, 45, () => core.TournamentHistoryView.TournamentHistoryRequested?.Invoke(), !busy);
            if (cup?.phase > 0)
                core.UiWidgets.Label(table, "TournamentPhase", $"Этап {cup.phase} из {LocalCupRules.Rounds}", 25, 347, 636, 47, 27, CampaignCanvas.Gold, bold:true);
            if (finished)
            {
                var own = Array.Find(rows, standing => standing.guestId == guest?.id);
                if (own != null) core.UiWidgets.Label(table, "TournamentFinal", $"Итог · место {own.place} · награда {own.coins} монет", 25, 398, 636, 65, 25, CampaignCanvas.Paper);
            }
            else if (disputed)
                core.UiWidgets.Label(table, "Dispute", "Результаты участников разошлись. Кубок закрыт без награды.", 25, 394, 624, 82, 23, CampaignCanvas.Paper);
            var rounds = cup?.rounds ?? Array.Empty<TournamentRound>();
            if (rounds.Length > 0)
            {
                core.UiWidgets.Label(table, "ReplayLabel", "Повторы", 25, 473, 119, 49, 21, CampaignCanvas.Muted);
                foreach (var round in rounds)
                    core.UiWidgets.ActionButton(table, "TournamentReplay" + round.phase, round.phase.ToString(),
                        155 + (round.phase - 1) * 81, 473, 67, 49, () => TournamentReplay?.Invoke(round), !busy && !searching);
            }
            if (!string.IsNullOrEmpty(notice))
                core.UiWidgets.Label(table, "TournamentNotice", notice, 25, rounds.Length > 0 ? 126 : 475, 625, 39, 20, CampaignCanvas.Muted);
            if (busy) return;
            if (guest == null || cup == null)
            {
                if (!hasIdentity && guest == null)
                {
                    var input = core.GuildView.TextInput(table, "ArenaName", 25, 360, 625, "Имя игрока");
                    core.UiWidgets.ActionButton(table, "ArenaRegister", "Войти", 25, 553, 627, 69, () => core.ArenaView.ArenaRegister?.Invoke(input.text), true, true);
                }
                else core.UiWidgets.ActionButton(table, "ArenaRefresh", "Подключиться", 25, 553, 627, 69, () => core.ArenaView.ArenaRefresh?.Invoke());
                return;
            }
            if (searching)
                core.UiWidgets.ActionButton(table, "ArenaCancel", between ? "Снять готовность" : "Отменить поиск", 25, 553, 627, 69, () => core.ArenaView.ArenaCancel?.Invoke());
            else
            {
                string title = between ? $"Готов к этапу {cup.phase + 1}" : $"Вступить в кубок · {cup.ticketCost} бил.";
                core.UiWidgets.ActionButton(table, "TournamentJoin", title, 25, 553, 627, 69, () => core.ArenaView.ArenaQueue?.Invoke(),
                    between || (eligible && tickets >= cup.ticketCost), true);
            }
        }
    }
}
