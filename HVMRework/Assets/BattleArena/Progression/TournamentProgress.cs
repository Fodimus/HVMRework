using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Tournaments;

namespace BattleArena.Progression
{
    public sealed partial class PlayerJourney
    {
        public long tournamentTickets, tournamentCoins;
        public int[] tournamentTeam;
        public bool hasTournamentTeam;
        public List<string> enteredTournamentCups = new List<string>();
        public List<string> rewardedTournamentCups = new List<string>();
    }

    public sealed partial class CampaignProgress
    {
        public int[] GetTournamentTeam()
        {
            var p = Profile;
            return (p.hasTournamentTeam ? p.tournamentTeam ?? Array.Empty<int>() : p.team)
                .Where(id => p.Hero(id)?.level >= LocalCupRules.MinimumHeroLevel).Distinct().Take(5).ToArray();
        }

        public void SelectTournamentTeam(int[] heroes)
        {
            Profile = store.Change(p =>
            {
                if (heroes == null || heroes.Length > 5 || heroes.Distinct().Count() != heroes.Length ||
                    heroes.Any(id => p.Hero(id) == null || p.Hero(id).level < LocalCupRules.MinimumHeroLevel))
                    throw new InvalidOperationException($"Выберите до пяти разных героев от {LocalCupRules.MinimumHeroLevel} уровня.");
                p.tournamentTeam = (int[])heroes.Clone();
                p.hasTournamentTeam = true;
            });
        }

        public void EnterTournamentCup(string cupId, int fee)
        {
            if (!Guid.TryParseExact(cupId, "N", out _) || fee < 0) throw new ArgumentException("Некорректная заявка турнира.");
            Profile = store.Change(p =>
            {
                p.enteredTournamentCups ??= new List<string>();
                if (p.enteredTournamentCups.Contains(cupId)) return;
                if (!TournamentCatalog.Load().IsUnlocked(p.teamLevel))
                    throw new InvalidOperationException("Уровень команды слишком низок для турнира.");
                if (p.tournamentTickets < fee) throw new InvalidOperationException("Недостаточно турнирных билетов.");
                p.tournamentTickets -= fee;
                p.enteredTournamentCups.Add(cupId);
            });
        }

        public void ReceiveTournamentPrize(string cupId, int coins)
        {
            if (coins < 0 || !Guid.TryParseExact(cupId, "N", out _)) throw new ArgumentException("Некорректный итог турнира.");
            Profile = store.Change(p =>
            {
                if (p.enteredTournamentCups?.Contains(cupId) != true) throw new InvalidOperationException("Заявка на кубок отсутствует.");
                p.rewardedTournamentCups ??= new List<string>();
                if (p.rewardedTournamentCups.Contains(cupId)) return;
                p.tournamentCoins = checked(p.tournamentCoins + coins);
                p.rewardedTournamentCups.Add(cupId);
            });
        }
    }
}
