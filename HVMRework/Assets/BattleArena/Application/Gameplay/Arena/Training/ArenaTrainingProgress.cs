using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Arena.Training;
using BattleArena.Progression;
namespace BattleArena.Arena.Training
{
    public sealed class ArenaTrainingState
    {
        public int RequiredTeamLevel { get; }
        public int RequiredWins { get; }
        public int Wins { get; }
        public bool IsAccessible { get; }
        public bool Completed => Wins >= RequiredWins;
        public ArenaTrainingOpponent NextOpponent { get; }
        public ArenaTrainingOpponent PendingOpponent { get; }

        internal ArenaTrainingState(ArenaTrainingCatalog catalog, PlayerJourney player)
        {
            RequiredTeamLevel = catalog.RequiredTeamLevel;
            RequiredWins = catalog.RequiredWins;
            IsAccessible = player.teamLevel >= RequiredTeamLevel;
            var beaten = new HashSet<int>((player.arenaTrainingWins ?? Enumerable.Empty<ArenaTrainingReceipt>())
                .Select(receipt => receipt.opponentId));
            Wins = catalog.Opponents.Count(o => beaten.Contains(o.Id));
            NextOpponent = catalog.Opponents.FirstOrDefault(o => !beaten.Contains(o.Id));
            if (CampaignProgress.Pending(player) && player.attempt.stageId < 0 &&
                catalog.TryGetOpponent(-player.attempt.stageId, out var opponent))
                PendingOpponent = opponent;
        }
    }

    public sealed class ArenaTrainingResult
    {
        public int OpponentId { get; }
        public bool Victory { get; }
        public int Wins { get; }
        public bool Completed { get; }

        internal ArenaTrainingResult(ArenaTrainingReceipt receipt, ArenaTrainingState state)
        {
            OpponentId = receipt.opponentId;
            Victory = receipt.victory;
            Wins = state.Wins;
            Completed = state.Completed;
        }
    }
}

namespace BattleArena.Progression
{
    internal sealed class ArenaTrainingProgressComponent
    {

        readonly PlayerJourney core;
        internal ArenaTrainingProgressComponent(PlayerJourney core) => this.core = core;
    }

    internal sealed class ArenaTrainingProgress
    {

        readonly CampaignProgress core;
        internal ArenaTrainingProgress(CampaignProgress core) => this.core = core;
        public ArenaTrainingState GetArenaTraining() => new ArenaTrainingState(ArenaTrainingCatalog.Load(), core.Profile);

        public StageAttempt EnterArenaTraining(int opponentId)
        {
            var catalog = ArenaTrainingCatalog.Load();
            core.Profile = core.store.Change(player =>
            {
                var state = new ArenaTrainingState(catalog, player);
                if (CampaignProgress.Pending(player))
                {
                    if (state.PendingOpponent?.Id == opponentId) return;
                    throw new InvalidOperationException("Сначала завершите начатый бой.");
                }
                if (!state.IsAccessible)
                    throw new InvalidOperationException($"Арена откроется на уровне команды {state.RequiredTeamLevel}.");
                if (state.Completed) throw new InvalidOperationException("Все тренировочные отряды уже побеждены.");
                if (state.NextOpponent.Id != opponentId) throw new InvalidOperationException("Сейчас доступен другой тренировочный отряд.");
                if (player.team == null || player.team.Length == 0 || player.team.Length > 5 ||
                    player.team.Distinct().Count() != player.team.Length || player.team.Any(id => player.Hero(id) == null))
                    throw new InvalidOperationException("Выберите отряд из доступных героев.");
                // Published campaign stage IDs are positive. Both modes share the durable battle lock.
                player.attempt = new StageAttempt
                {
                    token = Guid.NewGuid().ToString("N"), stageId = -opponentId, team = (int[])player.team.Clone()
                };
            });
            return core.Profile.attempt;
        }

        public ArenaTrainingResult FinishArenaTraining(string token, bool victory)
        {
            if (string.IsNullOrEmpty(token)) throw new InvalidOperationException("Не указана попытка тренировки.");
            var catalog = ArenaTrainingCatalog.Load();
            ArenaTrainingReceipt receipt = null;
            core.Profile = core.store.Change(player =>
            {
                receipt = player.lastArenaTrainingResult?.token == token
                    ? player.lastArenaTrainingResult : player.arenaTrainingWins?.Find(r => r.token == token);
                if (receipt != null) return;
                var state = new ArenaTrainingState(catalog, player);
                if (state.PendingOpponent == null || player.attempt.token != token)
                    throw new InvalidOperationException("Эта тренировочная попытка уже закрыта или недоступна.");
                receipt = new ArenaTrainingReceipt { token = token, opponentId = state.PendingOpponent.Id, victory = victory };
                player.DailyQuestProgressComponent.RecordDailyQuestEvent(core.DailyQuestProgress.CurrentQuestDay, Quests.DailyQuestCatalog.ArenaBattles);
                if (victory)
                {
                    player.arenaTrainingWins ??= new List<ArenaTrainingReceipt>();
                    if (!player.arenaTrainingWins.Any(r => r.opponentId == receipt.opponentId))
                        player.arenaTrainingWins.Add(receipt);
                }
                player.lastArenaTrainingResult = receipt;
                player.attempt = null;
            });
            return new ArenaTrainingResult(receipt, GetArenaTraining());
        }
    }
}
