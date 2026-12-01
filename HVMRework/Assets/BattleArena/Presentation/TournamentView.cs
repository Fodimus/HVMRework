using System;
using BattleArena.Online;
using BattleArena.Tournaments;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        public event Action TournamentRequested, TournamentClaim;
        public event Action<TournamentRound> TournamentReplay;

        public void ShowTournament(string profile, TournamentCatalog rules, bool unlocked, FighterCard[] team,
            bool eligible, bool claimable, long tickets, long coins, GuestIdentity guest, bool hasIdentity,
            NetworkTournament cup, bool busy, string notice, bool hasHistory = false)
        {
            Open("TournamentHub");
            Picture(screen, "TournamentHall", 0, 0, Width, Height, Art("Interface/TournamentHall"), true);
            Box(screen, "Shade", 0, 0, Width, Height, new Color32(8, 15, 25, 162));
            TopBar("Турнир", profile, true);
            var entry = Box(screen, "TournamentEntry", 38, 112, 654, 657, Navy).rectTransform;
            Picture(entry, "Cup", 24, 22, 91, 91, Art("Interface/TournamentCup"));
            Label(entry, "Name", "Кубок дуэлянтов", 130, 22, 493, 50, 37, Paper, bold:true);
            Label(entry, "Format", "Два участника · пять боёв", 132, 76, 490, 37, 23, Muted);
            Box(entry, "Divider", 24, 128, 605, 2, Brass);
            Label(entry, "TournamentTickets", $"Билеты  {tickets:N0}", 25, 143, 263, 44, 26, Gold, bold:true);
            Label(entry, "TournamentCoins", $"Монеты турнира  {coins:N0}", 305, 143, 326, 44, 25, Paper);
            var table = Box(screen, "TournamentTable", 717, 112, 683, 657, Panel).rectTransform;
            Label(table, "TableHeading", "Турнирная таблица", 25, 24, 630, 62, 37, Paper, bold:true);
            Label(table, "Scoring", $"Победа — {LocalCupRules.WinPoints} очка   ·   Ничья — {LocalCupRules.DrawPoints}", 26, 94, 630, 43, 23, Muted);
            var rows = cup?.standings ?? Array.Empty<TournamentStanding>();
            for (int i = 0; i < rows.Length; i++)
            {
                var standing = rows[i];
                var line = Box(table, "Row" + i, 24, 164 + i * 81, 635, 70,
                    standing.guestId == guest?.id ? Teal : PanelLight).rectTransform;
                Label(line, "TournamentStanding" + i, $"{standing.place}.   {standing.displayName}", 15, 4, 445, 62, 25, Paper);
                Label(line, "Score" + i, standing.points + " очк.", 470, 4, 149, 62, 23, Gold, TextAnchor.MiddleRight, true);
            }
            if (rows.Length == 0)
                Label(table, "EmptyTable", "Участники появятся после подбора пары.", 26, 161, 623, 76, 24, Paper);
            Label(table, "PlaceRewards", $"Призы     1-е место — {LocalCupRules.FirstPlaceCoins} монет     ·     2-е — {LocalCupRules.SecondPlaceCoins}", 26, 316, 632, 37, 20, Muted);
            if (!unlocked)
            {
                Label(entry, "TournamentUnlock", $"Турнир откроется на уровне команды {rules.RequiredTeamLevel}.", 25, 244, 604, 99, 27, Paper);
                return;
            }
            bool between = cup?.status == "between", finished = cup?.status == "finished", disputed = cup?.status == "disputed";
            bool searching = cup?.status == "queued" || (between && cup.ready);
            bool newCup = cup == null || cup.status == "idle" || finished || disputed;
            if (claimable)
                ActionButton(entry, "TournamentClaim", $"«{rules.OpeningQuest.Title}» · получить {rules.OpeningQuest.RewardAmount} билетов",
                    25, 202, 605, 58, () => TournamentClaim?.Invoke(), true, true);
            Label(entry, "SquadTitle", "Ваш отряд", 25, 279, 380, 42, 28, Paper, bold:true);
            TeamStrip(entry, team, 20, 335, 121);
            ActionButton(entry, "ArenaEdit", "Выбрать героев", 25, 468, 605, 59, () => ArenaEdit?.Invoke(), newCup && !busy);
            Label(entry, "TeamMinimum", $"Для участия нужны герои уровня {LocalCupRules.MinimumHeroLevel} или выше.", 25, 542, 604, 59, 20, Muted);
            if (hasHistory)
                ActionButton(entry, "TournamentHistory", "История кубков", 25, 602, 605, 45, () => TournamentHistoryRequested?.Invoke(), !busy);
            if (cup?.phase > 0)
                Label(table, "TournamentPhase", $"Этап {cup.phase} из {LocalCupRules.Rounds}", 25, 347, 636, 47, 27, Gold, bold:true);
            if (finished)
            {
                var own = Array.Find(rows, standing => standing.guestId == guest?.id);
                if (own != null) Label(table, "TournamentFinal", $"Итог · место {own.place} · награда {own.coins} монет", 25, 398, 636, 65, 25, Paper);
            }
            else if (disputed)
                Label(table, "Dispute", "Результаты участников разошлись. Кубок закрыт без награды.", 25, 394, 624, 82, 23, Paper);
            var rounds = cup?.rounds ?? Array.Empty<TournamentRound>();
            if (rounds.Length > 0)
            {
                Label(table, "ReplayLabel", "Повторы", 25, 473, 119, 49, 21, Muted);
                foreach (var round in rounds)
                    ActionButton(table, "TournamentReplay" + round.phase, round.phase.ToString(),
                        155 + (round.phase - 1) * 81, 473, 67, 49, () => TournamentReplay?.Invoke(round), !busy && !searching);
            }
            if (!string.IsNullOrEmpty(notice))
                Label(table, "TournamentNotice", notice, 25, rounds.Length > 0 ? 126 : 475, 625, 39, 20, Muted);
            if (busy) return;
            if (guest == null || cup == null)
            {
                if (!hasIdentity && guest == null)
                {
                    var input = TextInput(table, "ArenaName", 25, 360, 625, "Имя игрока");
                    ActionButton(table, "ArenaRegister", "Войти", 25, 553, 627, 69, () => ArenaRegister?.Invoke(input.text), true, true);
                }
                else ActionButton(table, "ArenaRefresh", "Подключиться", 25, 553, 627, 69, () => ArenaRefresh?.Invoke());
                return;
            }
            if (searching)
                ActionButton(table, "ArenaCancel", between ? "Снять готовность" : "Отменить поиск", 25, 553, 627, 69, () => ArenaCancel?.Invoke());
            else
            {
                string title = between ? $"Готов к этапу {cup.phase + 1}" : $"Вступить в кубок · {cup.ticketCost} бил.";
                ActionButton(table, "TournamentJoin", title, 25, 553, 627, 69, () => ArenaQueue?.Invoke(),
                    between || (eligible && tickets >= cup.ticketCost), true);
            }
        }
    }
}
