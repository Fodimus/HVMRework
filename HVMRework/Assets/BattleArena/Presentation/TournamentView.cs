using System;
using BattleArena.Online;
using BattleArena.Tournaments;
using UnityEngine;

namespace BattleArena.Presentation
{
    internal sealed class TournamentView
    {

        readonly CampaignView core;
        internal TournamentView(CampaignView core) => this.core = core;
        public  Action TournamentRequested, TournamentClaim;
        public event Action<TournamentRound> TournamentReplay;

        public void ShowTournament(string profile, TournamentCatalog rules, bool unlocked, FighterCard[] team,
            bool eligible, bool claimable, long tickets, long coins, GuestIdentity guest, bool hasIdentity,
            NetworkTournament cup, bool busy, string notice, bool hasHistory = false)
        {
            core.Open("TournamentHub");
            CampaignView.Picture(core.screen, "TournamentHall", 0, 0, CampaignView.Width, CampaignView.Height, core.Art("Interface/TournamentHall"), true);
            CampaignView.Box(core.screen, "Shade", 0, 0, CampaignView.Width, CampaignView.Height, new Color32(8, 15, 25, 162));
            core.TopBar("Турнир", profile, true);
            var entry = CampaignView.Box(core.screen, "TournamentEntry", 38, 112, 654, 657, CampaignView.Navy).rectTransform;
            CampaignView.Picture(entry, "Cup", 24, 22, 91, 91, core.Art("Interface/TournamentCup"));
            core.Label(entry, "Name", "Кубок дуэлянтов", 130, 22, 493, 50, 37, CampaignView.Paper, bold:true);
            core.Label(entry, "Format", "Два участника · пять боёв", 132, 76, 490, 37, 23, CampaignView.Muted);
            CampaignView.Box(entry, "Divider", 24, 128, 605, 2, CampaignView.Brass);
            core.Label(entry, "TournamentTickets", $"Билеты  {tickets:N0}", 25, 143, 263, 44, 26, CampaignView.Gold, bold:true);
            core.Label(entry, "TournamentCoins", $"Монеты турнира  {coins:N0}", 305, 143, 326, 44, 25, CampaignView.Paper);
            var table = CampaignView.Box(core.screen, "TournamentTable", 717, 112, 683, 657, CampaignView.Panel).rectTransform;
            core.Label(table, "TableHeading", "Турнирная таблица", 25, 24, 630, 62, 37, CampaignView.Paper, bold:true);
            core.Label(table, "Scoring", $"Победа — {LocalCupRules.WinPoints} очка   ·   Ничья — {LocalCupRules.DrawPoints}", 26, 94, 630, 43, 23, CampaignView.Muted);
            var rows = cup?.standings ?? Array.Empty<TournamentStanding>();
            for (int i = 0; i < rows.Length; i++)
            {
                var standing = rows[i];
                var line = CampaignView.Box(table, "Row" + i, 24, 164 + i * 81, 635, 70,
                    standing.guestId == guest?.id ? CampaignView.Teal : CampaignView.PanelLight).rectTransform;
                core.Label(line, "TournamentStanding" + i, $"{standing.place}.   {standing.displayName}", 15, 4, 445, 62, 25, CampaignView.Paper);
                core.Label(line, "Score" + i, standing.points + " очк.", 470, 4, 149, 62, 23, CampaignView.Gold, TextAnchor.MiddleRight, true);
            }
            if (rows.Length == 0)
                core.Label(table, "EmptyTable", "Участники появятся после подбора пары.", 26, 161, 623, 76, 24, CampaignView.Paper);
            core.Label(table, "PlaceRewards", $"Призы     1-е место — {LocalCupRules.FirstPlaceCoins} монет     ·     2-е — {LocalCupRules.SecondPlaceCoins}", 26, 316, 632, 37, 20, CampaignView.Muted);
            if (!unlocked)
            {
                core.Label(entry, "TournamentUnlock", $"Турнир откроется на уровне команды {rules.RequiredTeamLevel}.", 25, 244, 604, 99, 27, CampaignView.Paper);
                return;
            }
            bool between = cup?.status == "between", finished = cup?.status == "finished", disputed = cup?.status == "disputed";
            bool searching = cup?.status == "queued" || (between && cup.ready);
            bool newCup = cup == null || cup.status == "idle" || finished || disputed;
            if (claimable)
                core.ActionButton(entry, "TournamentClaim", $"«{rules.OpeningQuest.Title}» · получить {rules.OpeningQuest.RewardAmount} билетов",
                    25, 202, 605, 58, () => TournamentClaim?.Invoke(), true, true);
            core.Label(entry, "SquadTitle", "Ваш отряд", 25, 279, 380, 42, 28, CampaignView.Paper, bold:true);
            core.ArenaView.TeamStrip(entry, team, 20, 335, 121);
            core.ActionButton(entry, "ArenaEdit", "Выбрать героев", 25, 468, 605, 59, () => core.ArenaView.ArenaEdit?.Invoke(), newCup && !busy);
            core.Label(entry, "TeamMinimum", $"Для участия нужны герои уровня {LocalCupRules.MinimumHeroLevel} или выше.", 25, 542, 604, 59, 20, CampaignView.Muted);
            if (hasHistory)
                core.ActionButton(entry, "TournamentHistory", "История кубков", 25, 602, 605, 45, () => core.TournamentHistoryView.TournamentHistoryRequested?.Invoke(), !busy);
            if (cup?.phase > 0)
                core.Label(table, "TournamentPhase", $"Этап {cup.phase} из {LocalCupRules.Rounds}", 25, 347, 636, 47, 27, CampaignView.Gold, bold:true);
            if (finished)
            {
                var own = Array.Find(rows, standing => standing.guestId == guest?.id);
                if (own != null) core.Label(table, "TournamentFinal", $"Итог · место {own.place} · награда {own.coins} монет", 25, 398, 636, 65, 25, CampaignView.Paper);
            }
            else if (disputed)
                core.Label(table, "Dispute", "Результаты участников разошлись. Кубок закрыт без награды.", 25, 394, 624, 82, 23, CampaignView.Paper);
            var rounds = cup?.rounds ?? Array.Empty<TournamentRound>();
            if (rounds.Length > 0)
            {
                core.Label(table, "ReplayLabel", "Повторы", 25, 473, 119, 49, 21, CampaignView.Muted);
                foreach (var round in rounds)
                    core.ActionButton(table, "TournamentReplay" + round.phase, round.phase.ToString(),
                        155 + (round.phase - 1) * 81, 473, 67, 49, () => TournamentReplay?.Invoke(round), !busy && !searching);
            }
            if (!string.IsNullOrEmpty(notice))
                core.Label(table, "TournamentNotice", notice, 25, rounds.Length > 0 ? 126 : 475, 625, 39, 20, CampaignView.Muted);
            if (busy) return;
            if (guest == null || cup == null)
            {
                if (!hasIdentity && guest == null)
                {
                    var input = core.GuildView.TextInput(table, "ArenaName", 25, 360, 625, "Имя игрока");
                    core.ActionButton(table, "ArenaRegister", "Войти", 25, 553, 627, 69, () => core.ArenaView.ArenaRegister?.Invoke(input.text), true, true);
                }
                else core.ActionButton(table, "ArenaRefresh", "Подключиться", 25, 553, 627, 69, () => core.ArenaView.ArenaRefresh?.Invoke());
                return;
            }
            if (searching)
                core.ActionButton(table, "ArenaCancel", between ? "Снять готовность" : "Отменить поиск", 25, 553, 627, 69, () => core.ArenaView.ArenaCancel?.Invoke());
            else
            {
                string title = between ? $"Готов к этапу {cup.phase + 1}" : $"Вступить в кубок · {cup.ticketCost} бил.";
                core.ActionButton(table, "TournamentJoin", title, 25, 553, 627, 69, () => core.ArenaView.ArenaQueue?.Invoke(),
                    between || (eligible && tickets >= cup.ticketCost), true);
            }
        }
    }
}
