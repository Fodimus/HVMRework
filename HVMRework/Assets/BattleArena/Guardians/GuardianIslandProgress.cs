using System;
using System.Collections.Generic;
using BattleArena.Guardians;

namespace BattleArena.Progression
{
    [Serializable] public sealed class GuardianWin { public int battleId, count; }

    public sealed partial class PlayerJourney
    {
        public List<GuardianWin> guardianWins;
        public int GuardianWinCount(int id) => guardianWins?.Find(x => x.battleId == id)?.count ?? 0;
    }

    public sealed partial class CampaignProgress
    {
        public static bool CanEnterGuardian(PlayerJourney p, int id)
        {
            var catalog = GuardianIslandCatalog.Load();
            return catalog.TryGetBattle(id,out var island,out _) && p.teamLevel >= catalog.RequiredTeamLevel &&
                (island.NodeId == id || p.GuardianWinCount(island.NodeId) > 0);
        }

        public StageAttempt EnterGuardian(int id)
        {
            Profile = store.Change(p =>
            {
                if (Pending(p))
                {
                    if (p.attempt.Kind == StageAttemptKind.GuardianIsland && p.attempt.stageId == id) return;
                    throw new InvalidOperationException("Сначала завершите начатый бой.");
                }
                if (!CanEnterGuardian(p,id) || p.team.Length == 0) throw new InvalidOperationException("Этот бой со стражем пока недоступен.");
                p.attempt = new StageAttempt {kind = StageAttemptKind.GuardianIsland, stageId = id, trialDay = CurrentQuestDay,
                    token = Guid.NewGuid().ToString("N"), team = (int[])p.team.Clone()};
            });
            return Profile.attempt;
        }

        public int FinishGuardian(int id, string token, bool won)
        {
            if (!GuardianIslandCatalog.Load().TryGetBattle(id,out var island,out _))
                throw new InvalidOperationException("Неизвестный страж.");
            int earned = 0;
            Profile = store.Change(p =>
            {
                if (!Pending(p) || p.attempt.Kind != StageAttemptKind.GuardianIsland ||
                    p.attempt.stageId != id || p.attempt.token != token)
                    throw new InvalidOperationException("Эта попытка боя со стражем уже закрыта.");
                if (won)
                {
                    p.guardianWins ??= new List<GuardianWin>();
                    var win = p.guardianWins.Find(x => x.battleId == id);
                    if (win == null) p.guardianWins.Add(win = new GuardianWin {battleId = id});
                    if (win.count == 0) earned = GuardianIslandCatalog.FirstClearGold(island,id);
                    p.coins = checked(p.coins + earned);
                    win.count = checked(win.count + 1);
                    p.RecordDailyQuestEvent(island.QuestId, expectedDay:p.attempt.trialDay);
                }
                p.attempt = null;
            });
            return earned;
        }
    }
}
